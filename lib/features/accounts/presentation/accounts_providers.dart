import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/database_provider.dart';
import '../../sync/providers/sync_providers.dart';
import '../data/accounts_repository.dart';
import '../domain/account_models.dart';

/// Provides [AccountsRepository] bound to the singleton [appDatabaseProvider].
final accountsRepositoryProvider = Provider<AccountsRepository>((Ref ref) {
  return AccountsRepository(ref.watch(appDatabaseProvider));
});

/// Watches all liquid accounts (active and archived) ordered by `sortOrder`.
final watchAccountsProvider = StreamProvider<List<AccountModel>>((Ref ref) {
  return ref.watch(accountsRepositoryProvider).watchAccounts();
});

/// Derived list of active (non-archived) liquid accounts ordered by `sortOrder`.
final activeAccountsProvider = Provider<List<AccountModel>>((Ref ref) {
  final accounts = ref.watch(watchAccountsProvider).value ?? const [];
  return accounts.where((a) => !a.isArchived).toList(growable: false);
});

/// Derived list of archived liquid accounts ordered by `sortOrder`.
final archivedAccountsProvider = Provider<List<AccountModel>>((Ref ref) {
  final accounts = ref.watch(watchAccountsProvider).value ?? const [];
  return accounts.where((a) => a.isArchived).toList(growable: false);
});

/// Looks up an account by [accountId] from the live Drift stream.
final accountByIdProvider = Provider.family<AccountModel?, String>((
  Ref ref,
  String accountId,
) {
  final accounts = ref.watch(watchAccountsProvider).value ?? const [];
  for (final account in accounts) {
    if (account.id == accountId) {
      return account;
    }
  }
  return null;
});

/// Riverpod mutation controller for liquid accounts enforcing the Sync Engine
/// write guard (`offline_readonly` / `hijacked` / `needsAppUpdate`) and
/// scheduling a debounced Google Drive push after every successful mutation.
class AccountsController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData<void>(null);

  AccountsRepository get _repository => ref.read(accountsRepositoryProvider);

  /// Creates a new liquid account in Drift and schedules a debounced upload.
  Future<AccountModel> createAccount({
    required String name,
    required AccountType accountType,
    required String currencyCode,
    required Decimal balance,
    required bool includeInNetWorth,
    String? cardLast4,
    Decimal? creditLimit,
    int? gracePeriodDays,
    int? reminderDaysBefore,
    Decimal? targetAmount,
    String? bankName,
  }) {
    return _guardAndPush(
      () => _repository.createAccount(
        name: name,
        accountType: accountType,
        currencyCode: currencyCode,
        balance: balance,
        includeInNetWorth: includeInNetWorth,
        cardLast4: cardLast4,
        creditLimit: creditLimit,
        gracePeriodDays: gracePeriodDays,
        reminderDaysBefore: reminderDaysBefore,
        targetAmount: targetAmount,
        bankName: bankName,
      ),
    );
  }

  /// Updates an existing account's metadata and schedules a debounced upload.
  Future<AccountModel> updateAccount({
    required String accountId,
    required String name,
    required AccountType accountType,
    required String currencyCode,
    required bool includeInNetWorth,
    String? cardLast4,
    Decimal? creditLimit,
    int? gracePeriodDays,
    int? reminderDaysBefore,
    Decimal? targetAmount,
    String? bankName,
  }) {
    return _guardAndPush(
      () => _repository.updateAccount(
        accountId: accountId,
        name: name,
        accountType: accountType,
        currencyCode: currencyCode,
        includeInNetWorth: includeInNetWorth,
        cardLast4: cardLast4,
        creditLimit: creditLimit,
        gracePeriodDays: gracePeriodDays,
        reminderDaysBefore: reminderDaysBefore,
        targetAmount: targetAmount,
        bankName: bankName,
      ),
    );
  }

  /// Toggles `includeInNetWorth` for [accountId] and schedules a push.
  Future<AccountModel> toggleIncludeInNetWorth(String accountId) {
    return _guardAndPush(
      () => _repository.toggleIncludeInNetWorth(accountId),
    );
  }

  /// Archives [accountId] (and excludes it from Net Worth), then schedules a push.
  Future<AccountModel> archiveAccount(String accountId) {
    return _guardAndPush(() => _repository.archiveAccount(accountId));
  }

  /// Unarchives [accountId] and schedules a push.
  Future<AccountModel> unarchiveAccount(String accountId) {
    return _guardAndPush(() => _repository.unarchiveAccount(accountId));
  }

  /// Persists new `sortOrder` values for [orderedAccountIds] and schedules a
  /// debounced upload.
  Future<void> reorderAccounts(List<String> orderedAccountIds) {
    return _guardAndPush(() => _repository.reorderAccounts(orderedAccountIds));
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

/// Provides [AccountsController] actions and latest mutation status/error.
final accountsControllerProvider =
    NotifierProvider<AccountsController, AsyncValue<void>>(
      AccountsController.new,
    );
