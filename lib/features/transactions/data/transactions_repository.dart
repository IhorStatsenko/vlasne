import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/models/enums.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/uuid_utils.dart';
import '../../accounts/data/accounts_repository.dart';
import '../../accounts/domain/account_models.dart';

/// Represents a paired transfer consisting of linked outgoing and incoming legs.
typedef TransferPair = ({TransactionModel outLeg, TransactionModel inLeg});

/// Drift-backed repository for standard transactions, balance adjustments, and
/// atomic paired multi-currency transfers using exact [Decimal] arithmetic.
class TransactionsRepository {
  /// Creates a [TransactionsRepository] backed by [database] and
  /// [accountsRepository].
  TransactionsRepository(
    this._db,
    this._accountsRepository, {
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  final AppDatabase _db;
  final AccountsRepository _accountsRepository;
  final DateTime Function() _clock;

  /// Resolves the `currency -> UAH` FX rate snapshot from `fx_rates_cache`.
  ///
  /// Returns `Decimal.one` for `UAH`. Prefers [preferredSource] when present,
  /// then falls back to any cached quote for [currencyCode], and finally
  /// returns `Decimal.one` if no cached rate exists.
  Future<Decimal> resolveFxRateToUah(
    String currencyCode, {
    FxRateSource? preferredSource,
  }) async {
    final normalized = currencyCode.trim().toUpperCase();
    if (normalized == 'UAH') {
      return Decimal.one;
    }

    if (preferredSource != null) {
      final preferred = await (_db.select(_db.fxRatesCache)
            ..where(
              (t) =>
                  t.source.equalsValue(preferredSource) &
                  t.baseCurrency.equals(normalized) &
                  t.quoteCurrency.equals('UAH'),
            )
            ..limit(1))
          .getSingleOrNull();
      final rate = _effectiveCacheRate(preferred);
      if (rate != null && rate > Decimal.zero) {
        return rate;
      }
    }

    final fallback = await (_db.select(_db.fxRatesCache)
          ..where(
            (t) =>
                t.baseCurrency.equals(normalized) &
                t.quoteCurrency.equals('UAH'),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.lastUpdatedAt)])
          ..limit(1))
        .getSingleOrNull();
    final fallbackRate = _effectiveCacheRate(fallback);
    if (fallbackRate != null && fallbackRate > Decimal.zero) {
      return fallbackRate;
    }

    return Decimal.one;
  }

  /// Watches all transactions sorted newest-first (`occurredAt DESC, createdAt DESC`).
  Stream<List<TransactionModel>> watchAllTransactions() {
    final query = _db.select(_db.transactions)
      ..orderBy([
        (t) => OrderingTerm.desc(t.occurredAt),
        (t) => OrderingTerm.desc(t.createdAt),
      ]);
    return query.watch().map(
      (rows) => rows.map(_fromRow).toList(growable: false),
    );
  }

  /// Watches transactions for [accountId] sorted newest-first.
  Stream<List<TransactionModel>> watchTransactionsByAccount(String accountId) {
    final query = _db.select(_db.transactions)
      ..where((t) => t.accountId.equals(accountId))
      ..orderBy([
        (t) => OrderingTerm.desc(t.occurredAt),
        (t) => OrderingTerm.desc(t.createdAt),
      ]);
    return query.watch().map(
      (rows) => rows.map(_fromRow).toList(growable: false),
    );
  }

  /// Lists transactions for [accountId] sorted newest-first.
  Future<List<TransactionModel>> listTransactionsByAccount(
    String accountId,
  ) async {
    final rows = await (_db.select(_db.transactions)
          ..where((t) => t.accountId.equals(accountId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.occurredAt),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .get();
    return rows.map(_fromRow).toList(growable: false);
  }

  /// Watches transactions whose `occurredAt` falls within `[start, end]`
  /// (inclusive), sorted newest-first.
  Stream<List<TransactionModel>> watchTransactionsByPeriod({
    required DateTime start,
    required DateTime end,
  }) {
    final startUtc = start.toUtc();
    final endUtc = end.toUtc();
    final query = _db.select(_db.transactions)
      ..where(
        (t) =>
            t.occurredAt.isBiggerOrEqualValue(startUtc.toIso8601String()) &
            t.occurredAt.isSmallerOrEqualValue(endUtc.toIso8601String()),
      )
      ..orderBy([
        (t) => OrderingTerm.desc(t.occurredAt),
        (t) => OrderingTerm.desc(t.createdAt),
      ]);
    return query.watch().map(
      (rows) => rows.map(_fromRow).toList(growable: false),
    );
  }

  /// Lists transactions whose `occurredAt` falls within `[start, end]`
  /// (inclusive), sorted newest-first.
  Future<List<TransactionModel>> listTransactionsByPeriod({
    required DateTime start,
    required DateTime end,
  }) async {
    final startUtc = start.toUtc();
    final endUtc = end.toUtc();
    final rows = await (_db.select(_db.transactions)
          ..where(
            (t) =>
                t.occurredAt.isBiggerOrEqualValue(startUtc.toIso8601String()) &
                t.occurredAt.isSmallerOrEqualValue(endUtc.toIso8601String()),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.occurredAt),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .get();
    return rows.map(_fromRow).toList(growable: false);
  }

  /// Watches the latest [limit] transaction rows sorted newest-first.
  Stream<List<TransactionModel>> watchRecentTransactions({int limit = 20}) {
    final query = _db.select(_db.transactions)
      ..orderBy([
        (t) => OrderingTerm.desc(t.occurredAt),
        (t) => OrderingTerm.desc(t.createdAt),
      ])
      ..limit(limit);
    return query.watch().map(
      (rows) => rows.map(_fromRow).toList(growable: false),
    );
  }

  /// Returns a single transaction by [id], or `null` if not found.
  Future<TransactionModel?> findById(String id) async {
    final row = await (_db.select(
      _db.transactions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  /// Finds both legs of a paired transfer by [transferGroupId].
  Future<TransferPair?> findTransferPair(String transferGroupId) async {
    final rows = await (_db.select(
      _db.transactions,
    )..where((t) => t.transferGroupId.equals(transferGroupId))).get();
    if (rows.length < 2) {
      return null;
    }
    Transaction? outRow;
    Transaction? inRow;
    for (final row in rows) {
      if (row.type == TransactionType.transferOut) {
        outRow = row;
      } else if (row.type == TransactionType.transferIn) {
        inRow = row;
      }
    }
    if (outRow == null || inRow == null) {
      return null;
    }
    return (outLeg: _fromRow(outRow), inLeg: _fromRow(inRow));
  }

  /// Creates an [TransactionType.income] or [TransactionType.expense]
  /// transaction and atomically updates the account balance.
  Future<TransactionModel> createTransaction({
    String? id,
    required String accountId,
    required TransactionType type,
    required Decimal amount,
    required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    String? categoryKey,
    String? note,
    DateTime? occurredAt,
  }) async {
    if (type != TransactionType.income && type != TransactionType.expense) {
      throw ArgumentError.value(
        type,
        'type',
        'Use createBalanceAdjustment or createTransfer for this type.',
      );
    }
    if (amount <= Decimal.zero) {
      throw ArgumentError.value(
        amount,
        'amount',
        'Amount must be strictly positive.',
      );
    }

    final now = _clock();
    final txOccurredAt = (occurredAt ?? now).toUtc();
    final txId = id ?? UuidUtils.generateV4();
    final roundedAmount = DecimalUtils.round(amount);
    final signedDelta = type == TransactionType.income
        ? roundedAmount
        : -roundedAmount;
    final normalizedBase = baseCurrencyCode.trim().toUpperCase();
    final normalizedCategory = _normalizeOptional(categoryKey);
    final normalizedNote = _normalizeOptional(note);

    return _db.transaction(() async {
      final account = await _requireAccount(accountId);
      await _db
          .into(_db.transactions)
          .insert(
            TransactionsCompanion.insert(
              id: txId,
              accountId: accountId,
              type: type,
              amount: roundedAmount,
              signedDelta: signedDelta,
              currencyCode: account.currencyCode,
              fxRateSnapshot: fxRateSnapshot,
              baseCurrencyCode: normalizedBase,
              categoryKey: Value(normalizedCategory),
              note: Value(normalizedNote),
              occurredAt: txOccurredAt,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await _accountsRepository.applyBalanceDelta(
        accountId,
        signedDelta,
        updatedAt: now,
      );

      return TransactionModel(
        id: txId,
        accountId: accountId,
        type: type,
        amount: roundedAmount,
        signedDelta: signedDelta,
        currencyCode: account.currencyCode,
        fxRateSnapshot: fxRateSnapshot,
        baseCurrencyCode: normalizedBase,
        categoryKey: normalizedCategory,
        note: normalizedNote,
        occurredAt: txOccurredAt,
        createdAt: now,
        updatedAt: now,
      );
    });
  }

  /// Creates a [TransactionType.balanceAdjustment] record for the delta between
  /// [targetBalance] and the account's current balance, setting the account
  /// balance atomically.
  ///
  /// Returns `null` when [targetBalance] equals the current balance.
  Future<TransactionModel?> createBalanceAdjustment({
    String? id,
    required String accountId,
    required Decimal targetBalance,
    required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    String? note,
    DateTime? occurredAt,
  }) async {
    final now = _clock();
    final txOccurredAt = (occurredAt ?? now).toUtc();
    final roundedTarget = DecimalUtils.round(targetBalance);
    final normalizedBase = baseCurrencyCode.trim().toUpperCase();
    final normalizedNote = _normalizeOptional(note);

    return _db.transaction(() async {
      final account = await _requireAccount(accountId);
      final signedDelta = DecimalUtils.subtract(roundedTarget, account.balance);
      if (signedDelta == Decimal.zero) {
        return null;
      }

      final txId = id ?? UuidUtils.generateV4();
      final absAmount = signedDelta.abs();

      await _db
          .into(_db.transactions)
          .insert(
            TransactionsCompanion.insert(
              id: txId,
              accountId: accountId,
              type: TransactionType.balanceAdjustment,
              amount: absAmount,
              signedDelta: signedDelta,
              currencyCode: account.currencyCode,
              fxRateSnapshot: fxRateSnapshot,
              baseCurrencyCode: normalizedBase,
              note: Value(normalizedNote),
              occurredAt: txOccurredAt,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await _accountsRepository.setBalance(
        accountId,
        roundedTarget,
        updatedAt: now,
      );

      return TransactionModel(
        id: txId,
        accountId: accountId,
        type: TransactionType.balanceAdjustment,
        amount: absAmount,
        signedDelta: signedDelta,
        currencyCode: account.currencyCode,
        fxRateSnapshot: fxRateSnapshot,
        baseCurrencyCode: normalizedBase,
        note: normalizedNote,
        occurredAt: txOccurredAt,
        createdAt: now,
        updatedAt: now,
      );
    });
  }

  /// Updates an existing non-transfer transaction (`income`, `expense`, or
  /// `balanceAdjustment`), reversing its prior balance impact and applying the
  /// new balance impact atomically.
  Future<TransactionModel> updateTransaction({
    required String transactionId,
    String? accountId,
    required TransactionType type,
    required Decimal amount,
    required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    String? categoryKey,
    String? note,
    DateTime? occurredAt,
    bool isNegativeAdjustment = false,
  }) async {
    if (type == TransactionType.transferOut ||
        type == TransactionType.transferIn) {
      throw ArgumentError.value(
        type,
        'type',
        'Use updateTransfer for paired transfer transactions.',
      );
    }
    if (type != TransactionType.balanceAdjustment && amount <= Decimal.zero) {
      throw ArgumentError.value(
        amount,
        'amount',
        'Amount must be strictly positive.',
      );
    }

    final now = _clock();
    final normalizedBase = baseCurrencyCode.trim().toUpperCase();
    final normalizedCategory = type == TransactionType.balanceAdjustment
        ? null
        : _normalizeOptional(categoryKey);
    final normalizedNote = _normalizeOptional(note);

    return _db.transaction(() async {
      final existing = await _requireTransaction(transactionId);
      if (existing.transferGroupId != null) {
        throw StateError(
          'Transaction $transactionId belongs to a transfer; use updateTransfer.',
        );
      }

      final targetAccountId = accountId ?? existing.accountId;
      final targetAccount = await _requireAccount(targetAccountId);

      // Reverse old balance impact (skip constraint until new delta is applied).
      await _accountsRepository.applyBalanceDelta(
        existing.accountId,
        -existing.signedDelta,
        updatedAt: now,
        validateConstraint: existing.accountId != targetAccountId,
      );

      final roundedAmount = DecimalUtils.round(amount.abs());
      final Decimal newSignedDelta = switch (type) {
        TransactionType.income => roundedAmount,
        TransactionType.expense => -roundedAmount,
        TransactionType.balanceAdjustment =>
          isNegativeAdjustment ? -roundedAmount : roundedAmount,
        TransactionType.transferOut || TransactionType.transferIn =>
          throw StateError('Unreachable'),
      };
      final nextOccurredAt = (occurredAt ?? existing.occurredAt).toUtc();

      await (_db.update(
        _db.transactions,
      )..where((t) => t.id.equals(transactionId))).write(
        TransactionsCompanion(
          accountId: Value(targetAccountId),
          type: Value(type),
          amount: Value(roundedAmount),
          signedDelta: Value(newSignedDelta),
          currencyCode: Value(targetAccount.currencyCode),
          fxRateSnapshot: Value(fxRateSnapshot),
          baseCurrencyCode: Value(normalizedBase),
          categoryKey: Value(normalizedCategory),
          note: Value(normalizedNote),
          occurredAt: Value(nextOccurredAt),
          updatedAt: Value(now),
        ),
      );

      // Apply new balance impact.
      await _accountsRepository.applyBalanceDelta(
        targetAccountId,
        newSignedDelta,
        updatedAt: now,
      );

      return _fromRow(existing).copyWith(
        accountId: targetAccountId,
        type: type,
        amount: roundedAmount,
        signedDelta: newSignedDelta,
        currencyCode: targetAccount.currencyCode,
        fxRateSnapshot: fxRateSnapshot,
        baseCurrencyCode: normalizedBase,
        categoryKey: normalizedCategory,
        note: normalizedNote,
        occurredAt: nextOccurredAt,
        updatedAt: now,
      );
    });
  }

  /// Deletes [transactionId] and reverses its balance impact atomically.
  ///
  /// If [transactionId] belongs to a paired transfer, both linked legs are
  /// reversed and deleted together.
  Future<void> deleteTransaction(String transactionId) async {
    final now = _clock();
    await _db.transaction(() async {
      final existing = await _requireTransaction(transactionId);
      if (existing.transferGroupId != null) {
        await _deleteTransferInsideTx(existing.transferGroupId!, now: now);
        return;
      }

      await _accountsRepository.applyBalanceDelta(
        existing.accountId,
        -existing.signedDelta,
        updatedAt: now,
      );
      await (_db.delete(
        _db.transactions,
      )..where((t) => t.id.equals(transactionId))).go();
    });
  }

  /// Atomically creates a linked pair of transfer transactions (`transferOut` +
  /// `transferIn`) sharing `transferGroupId` and cross-referencing each other
  /// via `linkedTransactionId`, updating both account balances.
  Future<TransferPair> createTransfer({
    required String sourceAccountId,
    required String destinationAccountId,
    required Decimal debitAmount,
    required Decimal creditAmount,
    Decimal? feeAmount,
    required Decimal sourceFxRateSnapshot,
    required Decimal destinationFxRateSnapshot,
    required String baseCurrencyCode,
    String? note,
    DateTime? occurredAt,
  }) async {
    _validateTransferInput(
      sourceAccountId: sourceAccountId,
      destinationAccountId: destinationAccountId,
      debitAmount: debitAmount,
      creditAmount: creditAmount,
      feeAmount: feeAmount,
    );

    final roundedDebit = DecimalUtils.round(debitAmount);
    final roundedCredit = DecimalUtils.round(creditAmount);
    final normalizedFee = feeAmount != null && feeAmount > Decimal.zero
        ? DecimalUtils.round(feeAmount)
        : null;
    final totalDebit = normalizedFee == null
        ? roundedDebit
        : DecimalUtils.add(roundedDebit, normalizedFee);

    final now = _clock();
    final txOccurredAt = (occurredAt ?? now).toUtc();
    final groupId = UuidUtils.generateV4();
    final outId = UuidUtils.generateV4();
    final inId = UuidUtils.generateV4();
    final normalizedBase = baseCurrencyCode.trim().toUpperCase();
    final trimmedNote = _normalizeOptional(note);

    return _db.transaction(() async {
      final source = await _requireAccount(sourceAccountId);
      final destination = await _requireAccount(destinationAccountId);

      await _db.into(_db.transactions).insert(
        TransactionsCompanion.insert(
          id: outId,
          accountId: sourceAccountId,
          type: TransactionType.transferOut,
          amount: roundedDebit,
          signedDelta: -totalDebit,
          currencyCode: source.currencyCode,
          fxRateSnapshot: sourceFxRateSnapshot,
          baseCurrencyCode: normalizedBase,
          transferGroupId: Value(groupId),
          linkedTransactionId: Value(inId),
          counterpartyAccountId: Value(destinationAccountId),
          feeAmount: Value(normalizedFee),
          note: Value(trimmedNote),
          occurredAt: txOccurredAt,
          createdAt: now,
          updatedAt: now,
        ),
      );

      await _db.into(_db.transactions).insert(
        TransactionsCompanion.insert(
          id: inId,
          accountId: destinationAccountId,
          type: TransactionType.transferIn,
          amount: roundedCredit,
          signedDelta: roundedCredit,
          currencyCode: destination.currencyCode,
          fxRateSnapshot: destinationFxRateSnapshot,
          baseCurrencyCode: normalizedBase,
          transferGroupId: Value(groupId),
          linkedTransactionId: Value(outId),
          counterpartyAccountId: Value(sourceAccountId),
          note: Value(trimmedNote),
          occurredAt: txOccurredAt,
          createdAt: now,
          updatedAt: now,
        ),
      );

      await _accountsRepository.applyBalanceDelta(
        sourceAccountId,
        -totalDebit,
        updatedAt: now,
      );
      await _accountsRepository.applyBalanceDelta(
        destinationAccountId,
        roundedCredit,
        updatedAt: now,
      );

      return (
        outLeg: TransactionModel(
          id: outId,
          accountId: sourceAccountId,
          type: TransactionType.transferOut,
          amount: roundedDebit,
          signedDelta: -totalDebit,
          currencyCode: source.currencyCode,
          fxRateSnapshot: sourceFxRateSnapshot,
          baseCurrencyCode: normalizedBase,
          transferGroupId: groupId,
          linkedTransactionId: inId,
          counterpartyAccountId: destinationAccountId,
          feeAmount: normalizedFee,
          note: trimmedNote,
          occurredAt: txOccurredAt,
          createdAt: now,
          updatedAt: now,
        ),
        inLeg: TransactionModel(
          id: inId,
          accountId: destinationAccountId,
          type: TransactionType.transferIn,
          amount: roundedCredit,
          signedDelta: roundedCredit,
          currencyCode: destination.currencyCode,
          fxRateSnapshot: destinationFxRateSnapshot,
          baseCurrencyCode: normalizedBase,
          transferGroupId: groupId,
          linkedTransactionId: outId,
          counterpartyAccountId: sourceAccountId,
          note: trimmedNote,
          occurredAt: txOccurredAt,
          createdAt: now,
          updatedAt: now,
        ),
      );
    });
  }

  /// Atomically edits a paired transfer: reverses the previous balance impact
  /// on both old accounts, updates both legs in place, and applies the new
  /// balance impact on both new accounts.
  Future<TransferPair> updateTransfer({
    required String transferGroupId,
    required String sourceAccountId,
    required String destinationAccountId,
    required Decimal debitAmount,
    required Decimal creditAmount,
    Decimal? feeAmount,
    required Decimal sourceFxRateSnapshot,
    required Decimal destinationFxRateSnapshot,
    required String baseCurrencyCode,
    String? note,
    DateTime? occurredAt,
  }) async {
    _validateTransferInput(
      sourceAccountId: sourceAccountId,
      destinationAccountId: destinationAccountId,
      debitAmount: debitAmount,
      creditAmount: creditAmount,
      feeAmount: feeAmount,
    );

    final roundedDebit = DecimalUtils.round(debitAmount);
    final roundedCredit = DecimalUtils.round(creditAmount);
    final normalizedFee = feeAmount != null && feeAmount > Decimal.zero
        ? DecimalUtils.round(feeAmount)
        : null;
    final totalDebit = normalizedFee == null
        ? roundedDebit
        : DecimalUtils.add(roundedDebit, normalizedFee);

    final now = _clock();
    final normalizedBase = baseCurrencyCode.trim().toUpperCase();
    final trimmedNote = _normalizeOptional(note);

    return _db.transaction(() async {
      final rows = await (_db.select(
        _db.transactions,
      )..where((t) => t.transferGroupId.equals(transferGroupId))).get();

      Transaction? oldOut;
      Transaction? oldIn;
      for (final row in rows) {
        if (row.type == TransactionType.transferOut) {
          oldOut = row;
        } else if (row.type == TransactionType.transferIn) {
          oldIn = row;
        }
      }
      if (oldOut == null || oldIn == null) {
        throw StateError('Transfer group $transferGroupId not found.');
      }

      final newSource = await _requireAccount(sourceAccountId);
      final newDestination = await _requireAccount(destinationAccountId);
      final nextOccurredAt = (occurredAt ?? oldOut.occurredAt).toUtc();

      // Reverse previous balance impact on both old accounts.
      await _accountsRepository.applyBalanceDelta(
        oldOut.accountId,
        -oldOut.signedDelta,
        updatedAt: now,
        validateConstraint: false,
      );
      await _accountsRepository.applyBalanceDelta(
        oldIn.accountId,
        -oldIn.signedDelta,
        updatedAt: now,
        validateConstraint: false,
      );

      // Update both linked legs.
      await (_db.update(
        _db.transactions,
      )..where((t) => t.id.equals(oldOut!.id))).write(
        TransactionsCompanion(
          accountId: Value(sourceAccountId),
          amount: Value(roundedDebit),
          signedDelta: Value(-totalDebit),
          currencyCode: Value(newSource.currencyCode),
          fxRateSnapshot: Value(sourceFxRateSnapshot),
          baseCurrencyCode: Value(normalizedBase),
          counterpartyAccountId: Value(destinationAccountId),
          feeAmount: Value(normalizedFee),
          note: Value(trimmedNote),
          occurredAt: Value(nextOccurredAt),
          updatedAt: Value(now),
        ),
      );

      await (_db.update(
        _db.transactions,
      )..where((t) => t.id.equals(oldIn!.id))).write(
        TransactionsCompanion(
          accountId: Value(destinationAccountId),
          amount: Value(roundedCredit),
          signedDelta: Value(roundedCredit),
          currencyCode: Value(newDestination.currencyCode),
          fxRateSnapshot: Value(destinationFxRateSnapshot),
          baseCurrencyCode: Value(normalizedBase),
          counterpartyAccountId: Value(sourceAccountId),
          note: Value(trimmedNote),
          occurredAt: Value(nextOccurredAt),
          updatedAt: Value(now),
        ),
      );

      // Apply new balance impact on both new accounts.
      await _accountsRepository.applyBalanceDelta(
        sourceAccountId,
        -totalDebit,
        updatedAt: now,
      );
      await _accountsRepository.applyBalanceDelta(
        destinationAccountId,
        roundedCredit,
        updatedAt: now,
      );

      return (
        outLeg: _fromRow(oldOut).copyWith(
          accountId: sourceAccountId,
          amount: roundedDebit,
          signedDelta: -totalDebit,
          currencyCode: newSource.currencyCode,
          fxRateSnapshot: sourceFxRateSnapshot,
          baseCurrencyCode: normalizedBase,
          counterpartyAccountId: destinationAccountId,
          feeAmount: normalizedFee,
          note: trimmedNote,
          occurredAt: nextOccurredAt,
          updatedAt: now,
        ),
        inLeg: _fromRow(oldIn).copyWith(
          accountId: destinationAccountId,
          amount: roundedCredit,
          signedDelta: roundedCredit,
          currencyCode: newDestination.currencyCode,
          fxRateSnapshot: destinationFxRateSnapshot,
          baseCurrencyCode: normalizedBase,
          counterpartyAccountId: sourceAccountId,
          note: trimmedNote,
          occurredAt: nextOccurredAt,
          updatedAt: now,
        ),
      );
    });
  }

  /// Atomically reverses balance impact on both accounts and deletes both
  /// linked transfer legs sharing [transferGroupId].
  Future<void> deleteTransfer(String transferGroupId) async {
    final now = _clock();
    await _db.transaction(() async {
      await _deleteTransferInsideTx(transferGroupId, now: now);
    });
  }

  Future<void> _deleteTransferInsideTx(
    String transferGroupId, {
    required DateTime now,
  }) async {
    final rows = await (_db.select(
      _db.transactions,
    )..where((t) => t.transferGroupId.equals(transferGroupId))).get();
    if (rows.isEmpty) {
      throw StateError('Transfer group $transferGroupId not found.');
    }

    for (final leg in rows) {
      await _accountsRepository.applyBalanceDelta(
        leg.accountId,
        -leg.signedDelta,
        updatedAt: now,
      );
    }

    await (_db.delete(
      _db.transactions,
    )..where((t) => t.transferGroupId.equals(transferGroupId))).go();
  }

  static void _validateTransferInput({
    required String sourceAccountId,
    required String destinationAccountId,
    required Decimal debitAmount,
    required Decimal creditAmount,
    Decimal? feeAmount,
  }) {
    if (sourceAccountId == destinationAccountId) {
      throw ArgumentError('Source and destination accounts must differ.');
    }
    if (debitAmount <= Decimal.zero || creditAmount <= Decimal.zero) {
      throw ArgumentError('Transfer amounts must be strictly positive.');
    }
    if (feeAmount != null && feeAmount < Decimal.zero) {
      throw ArgumentError.value(
        feeAmount,
        'feeAmount',
        'Fee cannot be negative.',
      );
    }
  }

  Future<Account> _requireAccount(String accountId) async {
    final row = await (_db.select(
      _db.accounts,
    )..where((t) => t.id.equals(accountId))).getSingleOrNull();
    if (row == null) {
      throw StateError('Account $accountId not found.');
    }
    return row;
  }

  Future<Transaction> _requireTransaction(String transactionId) async {
    final row = await (_db.select(
      _db.transactions,
    )..where((t) => t.id.equals(transactionId))).getSingleOrNull();
    if (row == null) {
      throw StateError('Transaction $transactionId not found.');
    }
    return row;
  }

  static Decimal? _effectiveCacheRate(FxRatesCacheData? row) {
    if (row == null) return null;
    if (row.officialRate != null && row.officialRate! > Decimal.zero) {
      return row.officialRate;
    }
    if (row.buyRate != null &&
        row.sellRate != null &&
        row.buyRate! > Decimal.zero &&
        row.sellRate! > Decimal.zero) {
      return DecimalUtils.divide(
        DecimalUtils.add(row.buyRate!, row.sellRate!),
        Decimal.fromInt(2),
        scale: DecimalUtils.fxRateScale,
      );
    }
    return row.sellRate ?? row.buyRate;
  }

  static String? _normalizeOptional(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  static TransactionModel _fromRow(Transaction row) => TransactionModel(
    id: row.id,
    accountId: row.accountId,
    type: row.type,
    amount: row.amount,
    signedDelta: row.signedDelta,
    currencyCode: row.currencyCode,
    fxRateSnapshot: row.fxRateSnapshot,
    baseCurrencyCode: row.baseCurrencyCode,
    categoryKey: row.categoryKey,
    transferGroupId: row.transferGroupId,
    linkedTransactionId: row.linkedTransactionId,
    counterpartyAccountId: row.counterpartyAccountId,
    feeAmount: row.feeAmount,
    cashFlowEventId: row.cashFlowEventId,
    note: row.note,
    occurredAt: row.occurredAt.toUtc(),
    createdAt: row.createdAt.toUtc(),
    updatedAt: row.updatedAt.toUtc(),
  );
}
