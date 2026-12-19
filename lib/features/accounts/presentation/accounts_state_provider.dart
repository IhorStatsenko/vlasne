import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/enums.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/uuid_utils.dart';
import '../domain/account_models.dart';

/// Immutable UI/session state for liquid accounts and their transactions.
class AccountsState {
  /// Creates an [AccountsState].
  const AccountsState({
    required this.accounts,
    required this.transactions,
  });

  /// All liquid accounts (active and archived).
  final List<AccountModel> accounts;

  /// All recorded account transactions sorted newest-first.
  final List<TransactionModel> transactions;

  /// Active (non-archived) liquid accounts ordered by [AccountModel.sortOrder].
  List<AccountModel> get activeAccounts =>
      accounts.where((a) => !a.isArchived).toList(growable: false);

  /// Archived liquid accounts ordered by [AccountModel.sortOrder].
  List<AccountModel> get archivedAccounts =>
      accounts.where((a) => a.isArchived).toList(growable: false);

  /// Looks up an account by [id], returning `null` if not found.
  AccountModel? findAccountById(String? id) {
    if (id == null) return null;
    for (final account in accounts) {
      if (account.id == id) return account;
    }
    return null;
  }

  /// Returns all transactions belonging to [accountId], newest-first.
  List<TransactionModel> transactionsForAccount(String accountId) {
    final items = transactions
        .where((tx) => tx.accountId == accountId)
        .toList(growable: false);
    items.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return items;
  }

  /// Returns a copy with updated fields.
  AccountsState copyWith({
    List<AccountModel>? accounts,
    List<TransactionModel>? transactions,
  }) {
    return AccountsState(
      accounts: accounts ?? this.accounts,
      transactions: transactions ?? this.transactions,
    );
  }
}

/// Manages liquid accounts, operations, balance adjustments, and paired
/// multicurrency transfers using exact [Decimal] arithmetic.
class AccountsStateNotifier extends Notifier<AccountsState> {
  static const String _monoId = '11111111-1111-4111-8111-111111111101';
  static const String _wiseId = '11111111-1111-4111-8111-111111111102';
  static const String _privatId = '11111111-1111-4111-8111-111111111103';
  static const String _revolutId = '11111111-1111-4111-8111-111111111104';
  static const String _cashUsdId = '11111111-1111-4111-8111-111111111105';
  static const String _taxEnvelopeId = '11111111-1111-4111-8111-111111111106';
  static const String _archivedCardId = '11111111-1111-4111-8111-111111111107';

  @override
  AccountsState build() {
    final now = DateTime.utc(2026, 12, 14, 11, 30);

    final sampleAccounts = <AccountModel>[
      AccountModel(
        id: _monoId,
        name: 'Monobank Black',
        accountType: AccountType.card,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('142500.00'),
        includeInNetWorth: true,
        sortOrder: 0,
        createdAt: now.subtract(const Duration(days: 120)),
        updatedAt: now,
      ),
      AccountModel(
        id: _wiseId,
        name: 'Wise USD',
        accountType: AccountType.bankAccount,
        currencyCode: 'USD',
        balance: DecimalUtils.parse('12450.00'),
        includeInNetWorth: true,
        sortOrder: 1,
        createdAt: now.subtract(const Duration(days: 110)),
        updatedAt: now,
      ),
      AccountModel(
        id: _privatId,
        name: 'PrivatBank Platinum',
        accountType: AccountType.card,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('68200.00'),
        includeInNetWorth: true,
        sortOrder: 2,
        createdAt: now.subtract(const Duration(days: 90)),
        updatedAt: now,
      ),
      AccountModel(
        id: _revolutId,
        name: 'Revolut EUR',
        accountType: AccountType.bankAccount,
        currencyCode: 'EUR',
        balance: DecimalUtils.parse('2180.00'),
        includeInNetWorth: true,
        sortOrder: 3,
        createdAt: now.subtract(const Duration(days: 80)),
        updatedAt: now,
      ),
      AccountModel(
        id: _cashUsdId,
        name: 'Cash Safe (USD)',
        accountType: AccountType.cash,
        currencyCode: 'USD',
        balance: DecimalUtils.parse('3000.00'),
        includeInNetWorth: true,
        sortOrder: 4,
        createdAt: now.subtract(const Duration(days: 60)),
        updatedAt: now,
      ),
      AccountModel(
        id: _taxEnvelopeId,
        name: 'Tax Reserve (ФОП)',
        accountType: AccountType.envelope,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('38400.00'),
        includeInNetWorth: false,
        sortOrder: 5,
        createdAt: now.subtract(const Duration(days: 45)),
        updatedAt: now,
      ),
      AccountModel(
        id: _archivedCardId,
        name: 'Old Salary Card',
        accountType: AccountType.card,
        currencyCode: 'UAH',
        balance: Decimal.zero,
        includeInNetWorth: false,
        isArchived: true,
        sortOrder: 6,
        createdAt: now.subtract(const Duration(days: 300)),
        updatedAt: now.subtract(const Duration(days: 20)),
      ),
    ];

    const transferGroupId = '22222222-2222-4222-8222-222222222201';
    const transferOutId = '33333333-3333-4333-8333-333333333303';
    const transferInId = '33333333-3333-4333-8333-333333333304';

    final sampleTransactions = <TransactionModel>[
      TransactionModel(
        id: '33333333-3333-4333-8333-333333333301',
        accountId: _wiseId,
        type: TransactionType.income,
        amount: DecimalUtils.parse('3400.00'),
        signedDelta: DecimalUtils.parse('3400.00'),
        currencyCode: 'USD',
        fxRateSnapshot: DecimalUtils.parse('41.50'),
        baseCurrencyCode: 'UAH',
        categoryKey: 'income_consulting',
        note: 'Advisory Retainer',
        occurredAt: DateTime.utc(2026, 12, 14, 9, 15),
        createdAt: now,
        updatedAt: now,
      ),
      TransactionModel(
        id: '33333333-3333-4333-8333-333333333302',
        accountId: _privatId,
        type: TransactionType.expense,
        amount: DecimalUtils.parse('2490.00'),
        signedDelta: DecimalUtils.parse('-2490.00'),
        currencyCode: 'UAH',
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        categoryKey: 'groceries',
        note: 'Silpo Groceries',
        occurredAt: DateTime.utc(2026, 12, 13, 18, 40),
        createdAt: now,
        updatedAt: now,
      ),
      TransactionModel(
        id: transferOutId,
        accountId: _wiseId,
        type: TransactionType.transferOut,
        amount: DecimalUtils.parse('500.00'),
        signedDelta: DecimalUtils.parse('-500.00'),
        currencyCode: 'USD',
        fxRateSnapshot: DecimalUtils.parse('41.50'),
        baseCurrencyCode: 'UAH',
        transferGroupId: transferGroupId,
        linkedTransactionId: transferInId,
        counterpartyAccountId: _monoId,
        note: 'Monthly UAH top-up',
        occurredAt: DateTime.utc(2026, 12, 12, 14, 20),
        createdAt: now,
        updatedAt: now,
      ),
      TransactionModel(
        id: transferInId,
        accountId: _monoId,
        type: TransactionType.transferIn,
        amount: DecimalUtils.parse('20750.00'),
        signedDelta: DecimalUtils.parse('20750.00'),
        currencyCode: 'UAH',
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        transferGroupId: transferGroupId,
        linkedTransactionId: transferOutId,
        counterpartyAccountId: _wiseId,
        note: 'Monthly UAH top-up',
        occurredAt: DateTime.utc(2026, 12, 12, 14, 20),
        createdAt: now,
        updatedAt: now,
      ),
      TransactionModel(
        id: '33333333-3333-4333-8333-333333333305',
        accountId: _monoId,
        type: TransactionType.expense,
        amount: DecimalUtils.parse('650.00'),
        signedDelta: DecimalUtils.parse('-650.00'),
        currencyCode: 'UAH',
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        categoryKey: 'utilities',
        note: 'Kyivstar Fiber & Mobile',
        occurredAt: DateTime.utc(2026, 12, 10, 10, 0),
        createdAt: now,
        updatedAt: now,
      ),
      TransactionModel(
        id: '33333333-3333-4333-8333-333333333306',
        accountId: _monoId,
        type: TransactionType.income,
        amount: DecimalUtils.parse('412.50'),
        signedDelta: DecimalUtils.parse('412.50'),
        currencyCode: 'UAH',
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        categoryKey: 'cashback',
        note: 'Cashback Payout',
        occurredAt: DateTime.utc(2026, 12, 5, 16, 0),
        createdAt: now,
        updatedAt: now,
      ),
      TransactionModel(
        id: '33333333-3333-4333-8333-333333333307',
        accountId: _monoId,
        type: TransactionType.balanceAdjustment,
        amount: DecimalUtils.parse('120.00'),
        signedDelta: DecimalUtils.parse('120.00'),
        currencyCode: 'UAH',
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        note: 'Reconciliation',
        occurredAt: DateTime.utc(2026, 12, 1, 9, 0),
        createdAt: now,
        updatedAt: now,
      ),
    ];

    return AccountsState(
      accounts: sampleAccounts,
      transactions: sampleTransactions,
    );
  }

  /// Creates and appends a new liquid account.
  AccountModel createAccount({
    required String name,
    required AccountType accountType,
    required String currencyCode,
    required Decimal balance,
    required bool includeInNetWorth,
  }) {
    final now = DateTime.now().toUtc();
    final account = AccountModel(
      id: UuidUtils.generateV4(),
      name: name.trim(),
      accountType: accountType,
      currencyCode: currencyCode,
      balance: DecimalUtils.round(balance),
      includeInNetWorth: includeInNetWorth,
      sortOrder: state.accounts.length,
      createdAt: now,
      updatedAt: now,
    );

    state = state.copyWith(
      accounts: <AccountModel>[...state.accounts, account],
    );
    return account;
  }

  /// Updates an existing account's editable metadata.
  void updateAccount({
    required String accountId,
    required String name,
    required AccountType accountType,
    required String currencyCode,
    required bool includeInNetWorth,
  }) {
    final now = DateTime.now().toUtc();
    state = state.copyWith(
      accounts: state.accounts
          .map(
            (account) => account.id == accountId
                ? account.copyWith(
                    name: name.trim(),
                    accountType: accountType,
                    currencyCode: currencyCode,
                    includeInNetWorth: includeInNetWorth,
                    updatedAt: now,
                  )
                : account,
          )
          .toList(growable: false),
    );
  }

  /// Toggles whether [accountId] is included in Net Worth calculations.
  void toggleIncludeInNetWorth(String accountId) {
    final now = DateTime.now().toUtc();
    state = state.copyWith(
      accounts: state.accounts
          .map(
            (account) => account.id == accountId
                ? account.copyWith(
                    includeInNetWorth: !account.includeInNetWorth,
                    updatedAt: now,
                  )
                : account,
          )
          .toList(growable: false),
    );
  }

  /// Archives [accountId] and excludes it from Net Worth.
  void archiveAccount(String accountId) {
    final now = DateTime.now().toUtc();
    state = state.copyWith(
      accounts: state.accounts
          .map(
            (account) => account.id == accountId
                ? account.copyWith(
                    isArchived: true,
                    includeInNetWorth: false,
                    updatedAt: now,
                  )
                : account,
          )
          .toList(growable: false),
    );
  }

  /// Restores an archived account back to the active accounts list.
  void unarchiveAccount(String accountId) {
    final now = DateTime.now().toUtc();
    state = state.copyWith(
      accounts: state.accounts
          .map(
            (account) => account.id == accountId
                ? account.copyWith(
                    isArchived: false,
                    updatedAt: now,
                  )
                : account,
          )
          .toList(growable: false),
    );
  }

  /// Records an [TransactionType.income] or [TransactionType.expense]
  /// transaction and updates the target account balance via [Decimal].
  void addOperation({
    required String accountId,
    required TransactionType type,
    required Decimal amount,
    required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    String? categoryKey,
    String? note,
  }) {
    if (type != TransactionType.income && type != TransactionType.expense) {
      throw ArgumentError.value(
        type,
        'type',
        'Use adjustBalance or createTransfer for non-cashflow operations',
      );
    }
    if (amount <= Decimal.zero) {
      throw ArgumentError.value(amount, 'amount', 'Must be strictly positive');
    }

    final account = state.findAccountById(accountId);
    if (account == null) {
      throw StateError('Account $accountId not found');
    }

    final roundedAmount = DecimalUtils.round(amount);
    final signedDelta = type == TransactionType.income
        ? roundedAmount
        : -roundedAmount;
    final now = DateTime.now().toUtc();

    final tx = TransactionModel(
      id: UuidUtils.generateV4(),
      accountId: accountId,
      type: type,
      amount: roundedAmount,
      signedDelta: signedDelta,
      currencyCode: account.currencyCode,
      fxRateSnapshot: fxRateSnapshot,
      baseCurrencyCode: baseCurrencyCode,
      categoryKey: _normalizeOptional(categoryKey),
      note: _normalizeOptional(note),
      occurredAt: now,
      createdAt: now,
      updatedAt: now,
    );

    final updatedAccounts = state.accounts
        .map(
          (item) => item.id == accountId
              ? item.copyWith(
                  balance: DecimalUtils.add(item.balance, signedDelta),
                  updatedAt: now,
                )
              : item,
        )
        .toList(growable: false);

    state = state.copyWith(
      accounts: updatedAccounts,
      transactions: <TransactionModel>[tx, ...state.transactions],
    );
  }

  /// Creates a [TransactionType.balanceAdjustment] record for the delta
  /// between [targetBalance] and the account's current balance.
  void adjustBalance({
    required String accountId,
    required Decimal targetBalance,
    required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    String? note,
  }) {
    final account = state.findAccountById(accountId);
    if (account == null) {
      throw StateError('Account $accountId not found');
    }

    final roundedTarget = DecimalUtils.round(targetBalance);
    final signedDelta = DecimalUtils.subtract(roundedTarget, account.balance);
    if (signedDelta == Decimal.zero) {
      return;
    }

    final now = DateTime.now().toUtc();
    final tx = TransactionModel(
      id: UuidUtils.generateV4(),
      accountId: accountId,
      type: TransactionType.balanceAdjustment,
      amount: signedDelta.abs(),
      signedDelta: signedDelta,
      currencyCode: account.currencyCode,
      fxRateSnapshot: fxRateSnapshot,
      baseCurrencyCode: baseCurrencyCode,
      note: _normalizeOptional(note),
      occurredAt: now,
      createdAt: now,
      updatedAt: now,
    );

    final updatedAccounts = state.accounts
        .map(
          (item) => item.id == accountId
              ? item.copyWith(balance: roundedTarget, updatedAt: now)
              : item,
        )
        .toList(growable: false);

    state = state.copyWith(
      accounts: updatedAccounts,
      transactions: <TransactionModel>[tx, ...state.transactions],
    );
  }

  /// Creates a linked pair of transfer transactions (`transferOut` +
  /// `transferIn`) sharing [transferGroupId] and updates both account balances
  /// atomically using [Decimal].
  void createTransfer({
    required String sourceAccountId,
    required String destinationAccountId,
    required Decimal debitAmount,
    required Decimal creditAmount,
    Decimal? feeAmount,
    required Decimal sourceFxRateSnapshot,
    required Decimal destinationFxRateSnapshot,
    required String baseCurrencyCode,
    String? note,
  }) {
    if (sourceAccountId == destinationAccountId) {
      throw ArgumentError('Source and destination accounts must differ');
    }
    if (debitAmount <= Decimal.zero || creditAmount <= Decimal.zero) {
      throw ArgumentError('Transfer amounts must be positive');
    }
    if (feeAmount != null && feeAmount < Decimal.zero) {
      throw ArgumentError.value(feeAmount, 'feeAmount', 'Cannot be negative');
    }

    final source = state.findAccountById(sourceAccountId);
    final destination = state.findAccountById(destinationAccountId);
    if (source == null || destination == null) {
      throw StateError('Both transfer accounts must exist');
    }

    final roundedDebit = DecimalUtils.round(debitAmount);
    final roundedCredit = DecimalUtils.round(creditAmount);
    final normalizedFee = feeAmount != null && feeAmount > Decimal.zero
        ? DecimalUtils.round(feeAmount)
        : null;
    final totalDebit = normalizedFee == null
        ? roundedDebit
        : DecimalUtils.add(roundedDebit, normalizedFee);

    final now = DateTime.now().toUtc();
    final groupId = UuidUtils.generateV4();
    final outId = UuidUtils.generateV4();
    final inId = UuidUtils.generateV4();
    final trimmedNote = _normalizeOptional(note);

    final outTx = TransactionModel(
      id: outId,
      accountId: sourceAccountId,
      type: TransactionType.transferOut,
      amount: roundedDebit,
      signedDelta: -totalDebit,
      currencyCode: source.currencyCode,
      fxRateSnapshot: sourceFxRateSnapshot,
      baseCurrencyCode: baseCurrencyCode,
      transferGroupId: groupId,
      linkedTransactionId: inId,
      counterpartyAccountId: destinationAccountId,
      feeAmount: normalizedFee,
      note: trimmedNote,
      occurredAt: now,
      createdAt: now,
      updatedAt: now,
    );

    final inTx = TransactionModel(
      id: inId,
      accountId: destinationAccountId,
      type: TransactionType.transferIn,
      amount: roundedCredit,
      signedDelta: roundedCredit,
      currencyCode: destination.currencyCode,
      fxRateSnapshot: destinationFxRateSnapshot,
      baseCurrencyCode: baseCurrencyCode,
      transferGroupId: groupId,
      linkedTransactionId: outId,
      counterpartyAccountId: sourceAccountId,
      note: trimmedNote,
      occurredAt: now,
      createdAt: now,
      updatedAt: now,
    );

    final updatedAccounts = state.accounts
        .map((item) {
          if (item.id == sourceAccountId) {
            return item.copyWith(
              balance: DecimalUtils.subtract(item.balance, totalDebit),
              updatedAt: now,
            );
          }
          if (item.id == destinationAccountId) {
            return item.copyWith(
              balance: DecimalUtils.add(item.balance, roundedCredit),
              updatedAt: now,
            );
          }
          return item;
        })
        .toList(growable: false);

    state = state.copyWith(
      accounts: updatedAccounts,
      transactions: <TransactionModel>[outTx, inTx, ...state.transactions],
    );
  }

  static String? _normalizeOptional(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}

/// Provides reactive state and mutations for liquid accounts and operations.
final accountsStateProvider =
    NotifierProvider<AccountsStateNotifier, AccountsState>(
      AccountsStateNotifier.new,
    );
