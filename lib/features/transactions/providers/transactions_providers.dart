import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../accounts/domain/account_models.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../fx_rates/providers/fx_rates_providers.dart';
import '../../sync/providers/sync_providers.dart';
import '../data/transactions_repository.dart';

/// Immutable inclusive date interval used as a Riverpod family key.
@immutable
class DatePeriod {
  /// Creates a [DatePeriod] spanning from [start] to [end] (inclusive).
  const DatePeriod({required this.start, required this.end});

  /// Inclusive start timestamp.
  final DateTime start;

  /// Inclusive end timestamp.
  final DateTime end;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DatePeriod &&
          other.start.toUtc() == start.toUtc() &&
          other.end.toUtc() == end.toUtc();

  @override
  int get hashCode => Object.hash(start.toUtc(), end.toUtc());
}

/// Provides [TransactionsRepository] bound to [appDatabaseProvider] and
/// [accountsRepositoryProvider].
final transactionsRepositoryProvider = Provider<TransactionsRepository>(
  (Ref ref) {
    return TransactionsRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(accountsRepositoryProvider),
    );
  },
);

/// Watches all transactions sorted newest-first.
final allTransactionsProvider = StreamProvider<List<TransactionModel>>(
  (Ref ref) {
    return ref.watch(transactionsRepositoryProvider).watchAllTransactions();
  },
);

/// Watches transactions for a single account sorted newest-first.
final transactionsByAccountProvider =
    StreamProvider.family<List<TransactionModel>, String>(
      (Ref ref, String accountId) {
        return ref
            .watch(transactionsRepositoryProvider)
            .watchTransactionsByAccount(accountId);
      },
    );

/// Watches transactions inside [period] (inclusive), sorted newest-first.
final transactionsByPeriodProvider =
    StreamProvider.family<List<TransactionModel>, DatePeriod>(
      (Ref ref, DatePeriod period) {
        return ref
            .watch(transactionsRepositoryProvider)
            .watchTransactionsByPeriod(start: period.start, end: period.end);
      },
    );

/// Watches the most recent transactions (used by Dashboard `AC-6.1.5`).
final recentTransactionsProvider = StreamProvider<List<TransactionModel>>(
  (Ref ref) {
    return ref
        .watch(transactionsRepositoryProvider)
        .watchRecentTransactions(limit: 20);
  },
);

/// Riverpod controller for transactions, balance adjustments, and paired
/// multi-currency transfers enforcing the Sync Engine write guard and
/// triggering debounced Google Drive uploads after every successful mutation.
class TransactionsController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData<void>(null);

  TransactionsRepository get _repository =>
      ref.read(transactionsRepositoryProvider);

  /// Records an income or expense transaction in Drift, automatically capturing
  /// `fxRateSnapshot` from `fxConverterProvider` or `fx_rates_cache`.
  Future<TransactionModel> createTransaction({
    required String accountId,
    required TransactionType type,
    required Decimal amount,
    Decimal? fxRateSnapshot,
    String? baseCurrencyCode,
    String? categoryKey,
    String? note,
    DateTime? occurredAt,
  }) {
    return _guardAndPush(() async {
      final account = await ref
          .read(accountsRepositoryProvider)
          .getAccountById(accountId);
      if (account == null) {
        throw StateError('Account $accountId not found.');
      }
      final resolvedFx =
          fxRateSnapshot ?? await _resolveFxRate(account.currencyCode);
      final resolvedBase =
          baseCurrencyCode ?? ref.read(baseCurrencyProvider).code;

      return _repository.createTransaction(
        accountId: accountId,
        type: type,
        amount: amount,
        fxRateSnapshot: resolvedFx,
        baseCurrencyCode: resolvedBase,
        categoryKey: categoryKey,
        note: note,
        occurredAt: occurredAt,
      );
    });
  }

  /// Creates a balance adjustment record and updates the account balance.
  Future<TransactionModel?> createBalanceAdjustment({
    required String accountId,
    required Decimal targetBalance,
    Decimal? fxRateSnapshot,
    String? baseCurrencyCode,
    String? note,
    DateTime? occurredAt,
  }) {
    return _guardAndPush(() async {
      final account = await ref
          .read(accountsRepositoryProvider)
          .getAccountById(accountId);
      if (account == null) {
        throw StateError('Account $accountId not found.');
      }
      final resolvedFx =
          fxRateSnapshot ?? await _resolveFxRate(account.currencyCode);
      final resolvedBase =
          baseCurrencyCode ?? ref.read(baseCurrencyProvider).code;

      return _repository.createBalanceAdjustment(
        accountId: accountId,
        targetBalance: targetBalance,
        fxRateSnapshot: resolvedFx,
        baseCurrencyCode: resolvedBase,
        note: note,
        occurredAt: occurredAt,
      );
    });
  }

  /// Updates an existing non-transfer transaction and recalculates balances.
  Future<TransactionModel> updateTransaction({
    required String transactionId,
    String? accountId,
    required TransactionType type,
    required Decimal amount,
    Decimal? fxRateSnapshot,
    String? baseCurrencyCode,
    String? categoryKey,
    String? note,
    DateTime? occurredAt,
    bool isNegativeAdjustment = false,
  }) {
    return _guardAndPush(() async {
      final existing = await _repository.findById(transactionId);
      final targetAccountId = accountId ?? existing?.accountId;
      if (targetAccountId == null) {
        throw StateError('Transaction $transactionId not found.');
      }
      final account = await ref
          .read(accountsRepositoryProvider)
          .getAccountById(targetAccountId);
      if (account == null) {
        throw StateError('Account $targetAccountId not found.');
      }
      final resolvedFx =
          fxRateSnapshot ?? await _resolveFxRate(account.currencyCode);
      final resolvedBase =
          baseCurrencyCode ?? ref.read(baseCurrencyProvider).code;

      return _repository.updateTransaction(
        transactionId: transactionId,
        accountId: accountId,
        type: type,
        amount: amount,
        fxRateSnapshot: resolvedFx,
        baseCurrencyCode: resolvedBase,
        categoryKey: categoryKey,
        note: note,
        occurredAt: occurredAt,
        isNegativeAdjustment: isNegativeAdjustment,
      );
    });
  }

  /// Deletes a transaction (or both legs if it is part of a paired transfer).
  Future<void> deleteTransaction(String transactionId) {
    return _guardAndPush(() => _repository.deleteTransaction(transactionId));
  }

  /// Atomically creates a paired multi-currency transfer.
  Future<TransferPair> createTransfer({
    required String sourceAccountId,
    required String destinationAccountId,
    required Decimal debitAmount,
    required Decimal creditAmount,
    Decimal? feeAmount,
    Decimal? sourceFxRateSnapshot,
    Decimal? destinationFxRateSnapshot,
    String? baseCurrencyCode,
    String? note,
    DateTime? occurredAt,
  }) {
    return _guardAndPush(() async {
      final accountsRepo = ref.read(accountsRepositoryProvider);
      final source = await accountsRepo.getAccountById(sourceAccountId);
      final destination = await accountsRepo.getAccountById(
        destinationAccountId,
      );
      if (source == null || destination == null) {
        throw StateError('Both transfer accounts must exist.');
      }

      final resolvedSourceFx =
          sourceFxRateSnapshot ?? await _resolveFxRate(source.currencyCode);
      final resolvedDestFx =
          destinationFxRateSnapshot ??
          await _resolveFxRate(destination.currencyCode);
      final resolvedBase =
          baseCurrencyCode ?? ref.read(baseCurrencyProvider).code;

      return _repository.createTransfer(
        sourceAccountId: sourceAccountId,
        destinationAccountId: destinationAccountId,
        debitAmount: debitAmount,
        creditAmount: creditAmount,
        feeAmount: feeAmount,
        sourceFxRateSnapshot: resolvedSourceFx,
        destinationFxRateSnapshot: resolvedDestFx,
        baseCurrencyCode: resolvedBase,
        note: note,
        occurredAt: occurredAt,
      );
    });
  }

  /// Atomically updates an existing paired multi-currency transfer.
  Future<TransferPair> updateTransfer({
    required String transferGroupId,
    required String sourceAccountId,
    required String destinationAccountId,
    required Decimal debitAmount,
    required Decimal creditAmount,
    Decimal? feeAmount,
    Decimal? sourceFxRateSnapshot,
    Decimal? destinationFxRateSnapshot,
    String? baseCurrencyCode,
    String? note,
    DateTime? occurredAt,
  }) {
    return _guardAndPush(() async {
      final accountsRepo = ref.read(accountsRepositoryProvider);
      final source = await accountsRepo.getAccountById(sourceAccountId);
      final destination = await accountsRepo.getAccountById(
        destinationAccountId,
      );
      if (source == null || destination == null) {
        throw StateError('Both transfer accounts must exist.');
      }

      final resolvedSourceFx =
          sourceFxRateSnapshot ?? await _resolveFxRate(source.currencyCode);
      final resolvedDestFx =
          destinationFxRateSnapshot ??
          await _resolveFxRate(destination.currencyCode);
      final resolvedBase =
          baseCurrencyCode ?? ref.read(baseCurrencyProvider).code;

      return _repository.updateTransfer(
        transferGroupId: transferGroupId,
        sourceAccountId: sourceAccountId,
        destinationAccountId: destinationAccountId,
        debitAmount: debitAmount,
        creditAmount: creditAmount,
        feeAmount: feeAmount,
        sourceFxRateSnapshot: resolvedSourceFx,
        destinationFxRateSnapshot: resolvedDestFx,
        baseCurrencyCode: resolvedBase,
        note: note,
        occurredAt: occurredAt,
      );
    });
  }

  /// Atomically deletes a paired transfer and reverses both account balances.
  Future<void> deleteTransfer(String transferGroupId) {
    return _guardAndPush(() => _repository.deleteTransfer(transferGroupId));
  }

  Future<Decimal> _resolveFxRate(String currencyCode) async {
    final normalized = currencyCode.trim().toUpperCase();
    if (normalized == 'UAH') {
      return Decimal.one;
    }

    final converter = ref.read(fxConverterProvider);
    if (converter != null) {
      if (normalized == 'USD') return converter.usdToUah;
      if (normalized == 'EUR') return converter.eurToUah;
    }

    final activeSource = ref.read(fxRateSourceProvider);
    return _repository.resolveFxRateToUah(
      normalized,
      preferredSource: activeSource,
    );
  }

  Future<T> _guardAndPush<T>(Future<T> Function() action) async {
    try {
      await ref.read(syncControllerProvider.notifier).ensureWritableAsync();
      final result = await action();
      if (ref.mounted) {
        state = const AsyncData<void>(null);
        ref.read(syncControllerProvider.notifier).schedulePush();
      }
      return result;
    } catch (error, stackTrace) {
      if (ref.mounted) {
        state = AsyncError<void>(error, stackTrace);
      }
      rethrow;
    }
  }
}

/// Provides [TransactionsController] actions and latest mutation status/error.
final transactionsControllerProvider =
    NotifierProvider<TransactionsController, AsyncValue<void>>(
      TransactionsController.new,
    );
