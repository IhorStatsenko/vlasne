import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/models/enums.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/uuid_utils.dart';
import '../domain/account_models.dart';
import '../domain/account_rules.dart';

/// Drift-backed repository for liquid accounts using exact [Decimal] arithmetic.
class AccountsRepository {
  /// Creates an [AccountsRepository] backed by [database].
  AccountsRepository(this._db, {DateTime Function()? clock})
    : _clock = clock ?? (() => DateTime.now().toUtc());

  final AppDatabase _db;
  final DateTime Function() _clock;

  /// Watches accounts ordered by `sortOrder` ascending (then `createdAt`).
  Stream<List<AccountModel>> watchAccounts({bool includeArchived = true}) {
    final query = _db.select(_db.accounts);
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm.asc(t.sortOrder),
      (t) => OrderingTerm.asc(t.createdAt),
    ]);
    return query.watch().map(
      (rows) => rows.map(_fromRow).toList(growable: false),
    );
  }

  /// Lists accounts ordered by `sortOrder` ascending (then `createdAt`).
  Future<List<AccountModel>> listAccounts({
    bool includeArchived = true,
  }) async {
    final query = _db.select(_db.accounts);
    if (!includeArchived) {
      query.where((t) => t.isArchived.equals(false));
    }
    query.orderBy([
      (t) => OrderingTerm.asc(t.sortOrder),
      (t) => OrderingTerm.asc(t.createdAt),
    ]);
    final rows = await query.get();
    return rows.map(_fromRow).toList(growable: false);
  }

  /// Watches a single account by [id].
  Stream<AccountModel?> watchAccountById(String id) {
    final query = _db.select(_db.accounts)..where((t) => t.id.equals(id));
    return query.watchSingleOrNull().map((row) => row == null ? null : _fromRow(row));
  }

  /// Fetches a single account by [id], returning `null` if absent.
  Future<AccountModel?> getAccountById(String id) async {
    final row = await (_db.select(
      _db.accounts,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  /// Inserts and returns a new liquid account.
  Future<AccountModel> createAccount({
    String? id,
    required String name,
    required AccountType accountType,
    required String currencyCode,
    required Decimal balance,
    bool includeInNetWorth = true,
    int? sortOrder,
    String? cardLast4,
    Decimal? creditLimit,
    int? gracePeriodDays,
    int? reminderDaysBefore,
    Decimal? targetAmount,
    String? bankName,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Account name cannot be empty.');
    }

    final normalizedCurrency = currencyCode.trim().toUpperCase();
    final now = _clock();
    final roundedBalance = DecimalUtils.round(balance);
    final normalizedCardLast4 = AccountRules.supportsCardNumber(accountType)
        ? AccountRules.extractCardLast4(cardLast4)
        : null;
    final normalizedCreditLimit =
        accountType == AccountType.creditCard && creditLimit != null
        ? DecimalUtils.round(creditLimit)
        : null;
    final normalizedGraceDays = accountType == AccountType.creditCard
        ? gracePeriodDays
        : null;
    final normalizedReminderDays = accountType == AccountType.creditCard
        ? reminderDaysBefore
        : null;
    final normalizedTargetAmount =
        accountType == AccountType.other && targetAmount != null
        ? DecimalUtils.round(targetAmount)
        : null;
    final normalizedBankName = AccountRules.supportsBankName(accountType)
        ? AccountRules.normalizeBankName(bankName)
        : null;

    AccountRules.assertBalanceValid(
      accountType: accountType,
      balance: roundedBalance,
      creditLimit: normalizedCreditLimit,
      currencyCode: normalizedCurrency,
    );

    final accountId = id ?? UuidUtils.generateV4();

    return _db.transaction(() async {
      final resolvedSortOrder = sortOrder ?? await _nextSortOrder();
      await _db
          .into(_db.accounts)
          .insert(
            AccountsCompanion.insert(
              id: accountId,
              name: trimmedName,
              accountType: accountType,
              currencyCode: normalizedCurrency,
              balance: Value(roundedBalance),
              includeInNetWorth: Value(includeInNetWorth),
              isArchived: const Value(false),
              sortOrder: Value(resolvedSortOrder),
              cardLast4: Value(normalizedCardLast4),
              creditLimit: Value(normalizedCreditLimit),
              gracePeriodDays: Value(normalizedGraceDays),
              reminderDaysBefore: Value(normalizedReminderDays),
              targetAmount: Value(normalizedTargetAmount),
              bankName: Value(normalizedBankName),
              createdAt: now,
              updatedAt: now,
            ),
          );

      return AccountModel(
        id: accountId,
        name: trimmedName,
        accountType: accountType,
        currencyCode: normalizedCurrency,
        balance: roundedBalance,
        includeInNetWorth: includeInNetWorth,
        isArchived: false,
        sortOrder: resolvedSortOrder,
        cardLast4: normalizedCardLast4,
        creditLimit: normalizedCreditLimit,
        gracePeriodDays: normalizedGraceDays,
        reminderDaysBefore: normalizedReminderDays,
        targetAmount: normalizedTargetAmount,
        bankName: normalizedBankName,
        createdAt: now,
        updatedAt: now,
      );
    });
  }

  /// Updates editable metadata for [accountId] without altering its balance.
  Future<AccountModel> updateAccount({
    required String accountId,
    required String name,
    required AccountType accountType,
    required String currencyCode,
    required bool includeInNetWorth,
    int? sortOrder,
    String? cardLast4,
    Decimal? creditLimit,
    int? gracePeriodDays,
    int? reminderDaysBefore,
    Decimal? targetAmount,
    String? bankName,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Account name cannot be empty.');
    }

    final normalizedCurrency = currencyCode.trim().toUpperCase();
    final now = _clock();

    final normalizedCardLast4 = AccountRules.supportsCardNumber(accountType)
        ? AccountRules.extractCardLast4(cardLast4)
        : null;
    final normalizedCreditLimit =
        accountType == AccountType.creditCard && creditLimit != null
        ? DecimalUtils.round(creditLimit)
        : null;
    final normalizedGraceDays = accountType == AccountType.creditCard
        ? gracePeriodDays
        : null;
    final normalizedReminderDays = accountType == AccountType.creditCard
        ? reminderDaysBefore
        : null;
    final normalizedTargetAmount =
        accountType == AccountType.other && targetAmount != null
        ? DecimalUtils.round(targetAmount)
        : null;
    final normalizedBankName = AccountRules.supportsBankName(accountType)
        ? AccountRules.normalizeBankName(bankName)
        : null;

    return _db.transaction(() async {
      final existing = await _requireRow(accountId);
      AccountRules.assertBalanceValid(
        accountType: accountType,
        balance: existing.balance,
        creditLimit: normalizedCreditLimit,
        currencyCode: normalizedCurrency,
      );

      final nextSortOrder = sortOrder ?? existing.sortOrder;

      await (_db.update(
        _db.accounts,
      )..where((t) => t.id.equals(accountId))).write(
        AccountsCompanion(
          name: Value(trimmedName),
          accountType: Value(accountType),
          currencyCode: Value(normalizedCurrency),
          includeInNetWorth: Value(includeInNetWorth),
          sortOrder: Value(nextSortOrder),
          cardLast4: Value(normalizedCardLast4),
          creditLimit: Value(normalizedCreditLimit),
          gracePeriodDays: Value(normalizedGraceDays),
          reminderDaysBefore: Value(normalizedReminderDays),
          targetAmount: Value(normalizedTargetAmount),
          bankName: Value(normalizedBankName),
          updatedAt: Value(now),
        ),
      );

      return _fromRow(existing).copyWith(
        name: trimmedName,
        accountType: accountType,
        currencyCode: normalizedCurrency,
        includeInNetWorth: includeInNetWorth,
        sortOrder: nextSortOrder,
        cardLast4: normalizedCardLast4,
        creditLimit: normalizedCreditLimit,
        gracePeriodDays: normalizedGraceDays,
        reminderDaysBefore: normalizedReminderDays,
        targetAmount: normalizedTargetAmount,
        bankName: normalizedBankName,
        updatedAt: now,
      );
    });
  }

  /// Toggles whether [accountId] is included in Net Worth calculations.
  Future<AccountModel> toggleIncludeInNetWorth(String accountId) async {
    final now = _clock();
    return _db.transaction(() async {
      final existing = await _requireRow(accountId);
      final nextValue = !existing.includeInNetWorth;

      await (_db.update(
        _db.accounts,
      )..where((t) => t.id.equals(accountId))).write(
        AccountsCompanion(
          includeInNetWorth: Value(nextValue),
          updatedAt: Value(now),
        ),
      );

      return _fromRow(existing).copyWith(
        includeInNetWorth: nextValue,
        updatedAt: now,
      );
    });
  }

  /// Archives [accountId] and excludes it from Net Worth.
  Future<AccountModel> archiveAccount(String accountId) async {
    final now = _clock();
    return _db.transaction(() async {
      final existing = await _requireRow(accountId);
      await (_db.update(
        _db.accounts,
      )..where((t) => t.id.equals(accountId))).write(
        AccountsCompanion(
          isArchived: const Value(true),
          includeInNetWorth: const Value(false),
          updatedAt: Value(now),
        ),
      );

      return _fromRow(existing).copyWith(
        isArchived: true,
        includeInNetWorth: false,
        updatedAt: now,
      );
    });
  }

  /// Restores an archived account back to the active accounts list.
  Future<AccountModel> unarchiveAccount(String accountId) async {
    final now = _clock();
    return _db.transaction(() async {
      final existing = await _requireRow(accountId);
      await (_db.update(
        _db.accounts,
      )..where((t) => t.id.equals(accountId))).write(
        AccountsCompanion(
          isArchived: const Value(false),
          updatedAt: Value(now),
        ),
      );

      return _fromRow(existing).copyWith(
        isArchived: false,
        updatedAt: now,
      );
    });
  }

  /// Atomically applies [signedDelta] to [accountId]'s balance.
  ///
  /// Designed to be called directly inside an enclosing `db.transaction(...)`
  /// (e.g. from `TransactionsRepository`).
  Future<Decimal> applyBalanceDelta(
    String accountId,
    Decimal signedDelta, {
    DateTime? updatedAt,
    bool validateConstraint = true,
  }) async {
    final existing = await _requireRow(accountId);
    final nextBalance = DecimalUtils.round(
      DecimalUtils.add(existing.balance, signedDelta),
    );
    if (validateConstraint) {
      AccountRules.assertBalanceValid(
        accountType: existing.accountType,
        balance: nextBalance,
        creditLimit: existing.creditLimit,
        currencyCode: existing.currencyCode,
      );
    }
    await (_db.update(
      _db.accounts,
    )..where((t) => t.id.equals(accountId))).write(
      AccountsCompanion(
        balance: Value(nextBalance),
        updatedAt: Value((updatedAt ?? _clock()).toUtc()),
      ),
    );
    return nextBalance;
  }

  /// Atomically sets [accountId]'s balance to exact rounded [newBalance].
  ///
  /// Designed to be called directly inside an enclosing `db.transaction(...)`.
  Future<Decimal> setBalance(
    String accountId,
    Decimal newBalance, {
    DateTime? updatedAt,
    bool validateConstraint = true,
  }) async {
    final existing = await _requireRow(accountId);
    final rounded = DecimalUtils.round(newBalance);
    if (validateConstraint) {
      AccountRules.assertBalanceValid(
        accountType: existing.accountType,
        balance: rounded,
        creditLimit: existing.creditLimit,
        currencyCode: existing.currencyCode,
      );
    }
    await (_db.update(
      _db.accounts,
    )..where((t) => t.id.equals(accountId))).write(
      AccountsCompanion(
        balance: Value(rounded),
        updatedAt: Value((updatedAt ?? _clock()).toUtc()),
      ),
    );
    return rounded;
  }

  /// Persists sequential `sortOrder` values for [orderedAccountIds] inside a
  /// single transaction so drag-and-drop reordering survives restarts.
  Future<void> reorderAccounts(List<String> orderedAccountIds) async {
    if (orderedAccountIds.isEmpty) return;
    final now = _clock();
    await _db.transaction(() async {
      for (var i = 0; i < orderedAccountIds.length; i++) {
        await (_db.update(
          _db.accounts,
        )..where((t) => t.id.equals(orderedAccountIds[i]))).write(
          AccountsCompanion(
            sortOrder: Value(i),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  /// Recalculates and persists [accountId]'s balance by summing all recorded
  /// transaction `signedDelta` values onto [openingBalance].
  ///
  /// Safe to call inside an enclosing `db.transaction(...)`.
  Future<Decimal> recalculateBalanceFromTransactions(
    String accountId, {
    Decimal? openingBalance,
    DateTime? updatedAt,
  }) async {
    await _requireRow(accountId);
    final txRows = await (_db.select(
      _db.transactions,
    )..where((t) => t.accountId.equals(accountId))).get();

    var total = openingBalance ?? Decimal.zero;
    for (final tx in txRows) {
      total = DecimalUtils.add(total, tx.signedDelta);
    }
    return setBalance(accountId, total, updatedAt: updatedAt);
  }

  Future<int> _nextSortOrder() async {
    final maxExpr = _db.accounts.sortOrder.max();
    final query = _db.selectOnly(_db.accounts)..addColumns([maxExpr]);
    final row = await query.getSingle();
    final currentMax = row.read(maxExpr);
    return currentMax == null ? 0 : currentMax + 1;
  }

  Future<Account> _requireRow(String accountId) async {
    final row = await (_db.select(
      _db.accounts,
    )..where((t) => t.id.equals(accountId))).getSingleOrNull();
    if (row == null) {
      throw StateError('Account $accountId not found.');
    }
    return row;
  }

  static AccountModel _fromRow(Account row) => AccountModel(
    id: row.id,
    name: row.name,
    accountType: row.accountType,
    currencyCode: row.currencyCode,
    balance: row.balance,
    includeInNetWorth: row.includeInNetWorth,
    isArchived: row.isArchived,
    sortOrder: row.sortOrder,
    cardLast4: row.cardLast4,
    creditLimit: row.creditLimit,
    gracePeriodDays: row.gracePeriodDays,
    reminderDaysBefore: row.reminderDaysBefore,
    targetAmount: row.targetAmount,
    bankName: row.bankName,
    createdAt: row.createdAt.toUtc(),
    updatedAt: row.updatedAt.toUtc(),
  );
}
