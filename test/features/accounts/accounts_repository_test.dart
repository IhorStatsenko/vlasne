import 'package:decimal/decimal.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/features/accounts/data/accounts_repository.dart';
import 'package:vlasne/features/transactions/data/transactions_repository.dart';

void main() {
  late AppDatabase db;
  late AccountsRepository accountsRepo;
  late TransactionsRepository txRepo;
  var clockTick = 0;

  DateTime testClock() {
    clockTick += 1;
    return DateTime.utc(2026, 12, 20, 10, 0, clockTick);
  }

  setUp(() {
    clockTick = 0;
    db = AppDatabase.forTesting(NativeDatabase.memory());
    accountsRepo = AccountsRepository(db, clock: testClock);
    txRepo = TransactionsRepository(db, accountsRepo, clock: testClock);
  });

  tearDown(() async {
    await db.close();
  });

  group('AccountsRepository', () {
    test('creates, lists, and watches accounts ordered by sortOrder', () async {
      final second = await accountsRepo.createAccount(
        name: 'Wise USD',
        accountType: AccountType.bankAccount,
        currencyCode: 'usd',
        balance: DecimalUtils.parse('1200.555'),
        sortOrder: 2,
      );
      final first = await accountsRepo.createAccount(
        name: 'Monobank Black',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('50000.00'),
        sortOrder: 0,
      );
      final autoNext = await accountsRepo.createAccount(
        name: 'Cash EUR',
        accountType: AccountType.cash,
        currencyCode: 'eur',
        balance: DecimalUtils.parse('300.00'),
      );

      expect(second.currencyCode, equals('USD'));
      expect(second.balance, equals(DecimalUtils.parse('1200.56')));
      expect(autoNext.sortOrder, equals(3));

      final listed = await accountsRepo.listAccounts();
      expect(
        listed.map((a) => a.id).toList(),
        equals([first.id, second.id, autoNext.id]),
      );

      final watched = await accountsRepo.watchAccounts().first;
      expect(
        watched.map((a) => a.name).toList(),
        equals(['Monobank Black', 'Wise USD', 'Cash EUR']),
      );
    });

    test('updates metadata without modifying current balance', () async {
      final created = await accountsRepo.createAccount(
        name: 'Old Name',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('1500.25'),
        includeInNetWorth: true,
      );

      final updated = await accountsRepo.updateAccount(
        accountId: created.id,
        name: '  Updated Name  ',
        accountType: AccountType.bankAccount,
        currencyCode: 'eur',
        includeInNetWorth: false,
      );

      expect(updated.name, equals('Updated Name'));
      expect(updated.accountType, equals(AccountType.bankAccount));
      expect(updated.currencyCode, equals('EUR'));
      expect(updated.includeInNetWorth, isFalse);
      expect(updated.balance, equals(DecimalUtils.parse('1500.25')));

      final reloaded = await accountsRepo.getAccountById(created.id);
      expect(reloaded?.name, equals('Updated Name'));
      expect(reloaded?.balance, equals(DecimalUtils.parse('1500.25')));
    });

    test('toggles includeInNetWorth and archives/unarchives account', () async {
      final created = await accountsRepo.createAccount(
        name: 'Tax Envelope',
        accountType: AccountType.other,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('10000.00'),
        includeInNetWorth: true,
      );

      final excluded = await accountsRepo.toggleIncludeInNetWorth(created.id);
      expect(excluded.includeInNetWorth, isFalse);

      final included = await accountsRepo.toggleIncludeInNetWorth(created.id);
      expect(included.includeInNetWorth, isTrue);

      final archived = await accountsRepo.archiveAccount(created.id);
      expect(archived.isArchived, isTrue);
      expect(archived.includeInNetWorth, isFalse);

      final activeOnly = await accountsRepo.listAccounts(
        includeArchived: false,
      );
      expect(activeOnly, isEmpty);

      final all = await accountsRepo.listAccounts(includeArchived: true);
      expect(all.length, equals(1));

      final unarchived = await accountsRepo.unarchiveAccount(created.id);
      expect(unarchived.isArchived, isFalse);
      expect(unarchived.includeInNetWorth, isFalse);

      final activeAfter = await accountsRepo.listAccounts(
        includeArchived: false,
      );
      expect(activeAfter.length, equals(1));
    });

    test('performs exact Decimal balance updates and recalculation', () async {
      final account = await accountsRepo.createAccount(
        name: 'Exact Cash',
        accountType: AccountType.cash,
        currencyCode: 'USD',
        balance: DecimalUtils.parse('0.10'),
      );

      await db.transaction(() async {
        await accountsRepo.applyBalanceDelta(
          account.id,
          DecimalUtils.parse('0.20'),
        );
      });

      var loaded = await accountsRepo.getAccountById(account.id);
      expect(loaded?.balance, equals(Decimal.parse('0.30')));

      await txRepo.createTransaction(
        accountId: account.id,
        type: TransactionType.income,
        amount: DecimalUtils.parse('100.10'),
        fxRateSnapshot: DecimalUtils.parse('41.50'),
        baseCurrencyCode: 'UAH',
      );
      await txRepo.createTransaction(
        accountId: account.id,
        type: TransactionType.expense,
        amount: DecimalUtils.parse('0.30'),
        fxRateSnapshot: DecimalUtils.parse('41.50'),
        baseCurrencyCode: 'UAH',
      );

      // Drift balance updated incrementally from opening 0.30 -> 100.10.
      loaded = await accountsRepo.getAccountById(account.id);
      expect(loaded?.balance, equals(Decimal.parse('100.10')));

      // Recalculate from transactions with known opening balance 0.30.
      final recalculated = await db.transaction(
        () => accountsRepo.recalculateBalanceFromTransactions(
          account.id,
          openingBalance: DecimalUtils.parse('0.30'),
        ),
      );
      expect(recalculated, equals(Decimal.parse('100.10')));
    });

    test('throws on empty account name or missing account id', () async {
      expect(
        () => accountsRepo.createAccount(
          name: '   ',
          accountType: AccountType.cash,
          currencyCode: 'UAH',
          balance: Decimal.zero,
        ),
        throwsArgumentError,
      );
      expect(
        () => accountsRepo.archiveAccount('missing-id'),
        throwsStateError,
      );
    });
  });
}
