import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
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
  var tick = 0;

  DateTime testClock() {
    tick += 1;
    return DateTime.utc(2026, 12, 20, 12, 0, tick);
  }

  setUp(() {
    tick = 0;
    db = AppDatabase.forTesting(NativeDatabase.memory());
    accountsRepo = AccountsRepository(db, clock: testClock);
    txRepo = TransactionsRepository(db, accountsRepo, clock: testClock);
  });

  tearDown(() async {
    await db.close();
  });

  group('TransactionsRepository FX snapshot resolution', () {
    test('resolves NBU official and Monobank mid buy/sell rates from cache', () async {
      await db.into(db.fxRatesCache).insert(
        FxRatesCacheCompanion.insert(
          id: 'nbu_USD_UAH',
          source: FxRateSource.nbu,
          baseCurrency: 'USD',
          quoteCurrency: 'UAH',
          officialRate: Value(DecimalUtils.parse('41.50')),
          lastUpdatedAt: DateTime.utc(2026, 12, 20, 8),
        ),
      );
      await db.into(db.fxRatesCache).insert(
        FxRatesCacheCompanion.insert(
          id: 'monobank_USD_UAH',
          source: FxRateSource.monobank,
          baseCurrency: 'USD',
          quoteCurrency: 'UAH',
          buyRate: Value(DecimalUtils.parse('41.40')),
          sellRate: Value(DecimalUtils.parse('41.90')),
          lastUpdatedAt: DateTime.utc(2026, 12, 20, 9),
        ),
      );

      expect(
        await txRepo.resolveFxRateToUah('UAH'),
        equals(Decimal.one),
      );
      expect(
        await txRepo.resolveFxRateToUah(
          'USD',
          preferredSource: FxRateSource.nbu,
        ),
        equals(DecimalUtils.parse('41.50')),
      );
      expect(
        await txRepo.resolveFxRateToUah(
          'USD',
          preferredSource: FxRateSource.monobank,
        ),
        equals(DecimalUtils.parse('41.65')),
      );
      expect(
        await txRepo.resolveFxRateToUah('EUR'),
        equals(Decimal.one),
      );
    });
  });

  group('TransactionsRepository standard operations & adjustments', () {
    test('create/edit/delete income and expense update balances atomically', () async {
      final mono = await accountsRepo.createAccount(
        name: 'Monobank Black',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('1000.00'),
      );
      final wise = await accountsRepo.createAccount(
        name: 'Wise USD',
        accountType: AccountType.bankAccount,
        currencyCode: 'USD',
        balance: DecimalUtils.parse('500.00'),
      );

      final income = await txRepo.createTransaction(
        accountId: wise.id,
        type: TransactionType.income,
        amount: DecimalUtils.parse('250.25'),
        fxRateSnapshot: DecimalUtils.parse('41.50'),
        baseCurrencyCode: 'UAH',
        categoryKey: 'salary',
        note: 'Client payout',
      );
      expect(income.signedDelta, equals(DecimalUtils.parse('250.25')));
      expect(income.fxRateSnapshot, equals(DecimalUtils.parse('41.50')));
      expect(
        (await accountsRepo.getAccountById(wise.id))?.balance,
        equals(DecimalUtils.parse('750.25')),
      );

      // Edit income -> expense and move it to Monobank account.
      final updated = await txRepo.updateTransaction(
        transactionId: income.id,
        accountId: mono.id,
        type: TransactionType.expense,
        amount: DecimalUtils.parse('120.10'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        categoryKey: 'groceries',
        note: 'Edited expense',
      );
      expect(updated.accountId, equals(mono.id));
      expect(updated.type, equals(TransactionType.expense));
      expect(updated.signedDelta, equals(DecimalUtils.parse('-120.10')));

      // Wise reversed back to 500.00; Monobank debited to 879.90.
      expect(
        (await accountsRepo.getAccountById(wise.id))?.balance,
        equals(DecimalUtils.parse('500.00')),
      );
      expect(
        (await accountsRepo.getAccountById(mono.id))?.balance,
        equals(DecimalUtils.parse('879.90')),
      );

      // Delete expense -> Monobank restored to 1000.00.
      await txRepo.deleteTransaction(updated.id);
      expect(
        (await accountsRepo.getAccountById(mono.id))?.balance,
        equals(DecimalUtils.parse('1000.00')),
      );
      expect(await txRepo.findById(updated.id), isNull);
    });

    test('createBalanceAdjustment computes exact delta and skips no-op', () async {
      final account = await accountsRepo.createAccount(
        name: 'Cash UAH',
        accountType: AccountType.cash,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('1200.00'),
      );

      final noop = await txRepo.createBalanceAdjustment(
        accountId: account.id,
        targetBalance: DecimalUtils.parse('1200.00'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
      );
      expect(noop, isNull);

      final negativeAdj = await txRepo.createBalanceAdjustment(
        accountId: account.id,
        targetBalance: DecimalUtils.parse('1150.45'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        note: 'Wallet recount',
      );
      expect(negativeAdj, isNotNull);
      expect(negativeAdj!.type, equals(TransactionType.balanceAdjustment));
      expect(negativeAdj.amount, equals(DecimalUtils.parse('49.55')));
      expect(negativeAdj.signedDelta, equals(DecimalUtils.parse('-49.55')));
      expect(
        (await accountsRepo.getAccountById(account.id))?.balance,
        equals(DecimalUtils.parse('1150.45')),
      );
    });
  });

  group('TransactionsRepository paired multi-currency transfers', () {
    test('create, edit (with account swap), and delete transfer atomically', () async {
      final wiseUsd = await accountsRepo.createAccount(
        name: 'Wise USD',
        accountType: AccountType.bankAccount,
        currencyCode: 'USD',
        balance: DecimalUtils.parse('1000.00'),
      );
      final monoUah = await accountsRepo.createAccount(
        name: 'Monobank UAH',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('5000.00'),
      );
      final revolutEur = await accountsRepo.createAccount(
        name: 'Revolut EUR',
        accountType: AccountType.bankAccount,
        currencyCode: 'EUR',
        balance: DecimalUtils.parse('200.00'),
      );

      // Create USD -> UAH transfer with 2.50 USD fee.
      final created = await txRepo.createTransfer(
        sourceAccountId: wiseUsd.id,
        destinationAccountId: monoUah.id,
        debitAmount: DecimalUtils.parse('100.00'),
        creditAmount: DecimalUtils.parse('4200.00'),
        feeAmount: DecimalUtils.parse('2.50'),
        sourceFxRateSnapshot: DecimalUtils.parse('41.50'),
        destinationFxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        note: 'Top-up',
      );

      final groupId = created.outLeg.transferGroupId!;
      expect(created.inLeg.transferGroupId, equals(groupId));
      expect(created.outLeg.linkedTransactionId, equals(created.inLeg.id));
      expect(created.inLeg.linkedTransactionId, equals(created.outLeg.id));
      expect(created.outLeg.signedDelta, equals(DecimalUtils.parse('-102.50')));
      expect(created.inLeg.signedDelta, equals(DecimalUtils.parse('4200.00')));

      expect(
        (await accountsRepo.getAccountById(wiseUsd.id))?.balance,
        equals(DecimalUtils.parse('897.50')),
      );
      expect(
        (await accountsRepo.getAccountById(monoUah.id))?.balance,
        equals(DecimalUtils.parse('9200.00')),
      );

      // Edit transfer: move source to Revolut EUR and destination to Wise USD.
      final updated = await txRepo.updateTransfer(
        transferGroupId: groupId,
        sourceAccountId: revolutEur.id,
        destinationAccountId: wiseUsd.id,
        debitAmount: DecimalUtils.parse('50.00'),
        creditAmount: DecimalUtils.parse('54.10'),
        feeAmount: DecimalUtils.parse('1.00'),
        sourceFxRateSnapshot: DecimalUtils.parse('44.85'),
        destinationFxRateSnapshot: DecimalUtils.parse('41.50'),
        baseCurrencyCode: 'UAH',
        note: 'Updated EUR->USD',
      );

      expect(updated.outLeg.accountId, equals(revolutEur.id));
      expect(updated.inLeg.accountId, equals(wiseUsd.id));
      // Old monoUah restored to 5000.00; old wiseUsd restored to 1000.00 then
      // credited +54.10 = 1054.10; revolutEur debited 51.00 = 149.00.
      expect(
        (await accountsRepo.getAccountById(monoUah.id))?.balance,
        equals(DecimalUtils.parse('5000.00')),
      );
      expect(
        (await accountsRepo.getAccountById(wiseUsd.id))?.balance,
        equals(DecimalUtils.parse('1054.10')),
      );
      expect(
        (await accountsRepo.getAccountById(revolutEur.id))?.balance,
        equals(DecimalUtils.parse('149.00')),
      );

      // Delete transfer via groupId -> all accounts return to original balances.
      await txRepo.deleteTransfer(groupId);
      expect(
        (await accountsRepo.getAccountById(wiseUsd.id))?.balance,
        equals(DecimalUtils.parse('1000.00')),
      );
      expect(
        (await accountsRepo.getAccountById(monoUah.id))?.balance,
        equals(DecimalUtils.parse('5000.00')),
      );
      expect(
        (await accountsRepo.getAccountById(revolutEur.id))?.balance,
        equals(DecimalUtils.parse('200.00')),
      );
      expect(await txRepo.findTransferPair(groupId), isNull);
    });

    test('deleteTransaction on one transfer leg removes both legs atomically', () async {
      final a = await accountsRepo.createAccount(
        name: 'A',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('1000.00'),
      );
      final b = await accountsRepo.createAccount(
        name: 'B',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('200.00'),
      );

      final pair = await txRepo.createTransfer(
        sourceAccountId: a.id,
        destinationAccountId: b.id,
        debitAmount: DecimalUtils.parse('300.00'),
        creditAmount: DecimalUtils.parse('300.00'),
        sourceFxRateSnapshot: Decimal.one,
        destinationFxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
      );

      await txRepo.deleteTransaction(pair.inLeg.id);

      expect(
        (await accountsRepo.getAccountById(a.id))?.balance,
        equals(DecimalUtils.parse('1000.00')),
      );
      expect(
        (await accountsRepo.getAccountById(b.id))?.balance,
        equals(DecimalUtils.parse('200.00')),
      );
      expect(await txRepo.findById(pair.outLeg.id), isNull);
      expect(await txRepo.findById(pair.inLeg.id), isNull);
    });
  });

  group('TransactionsRepository period filtering', () {
    test('filters transactions inclusively by UTC date period', () async {
      final account = await accountsRepo.createAccount(
        name: 'Main',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: Decimal.zero,
      );

      final oct = await txRepo.createTransaction(
        accountId: account.id,
        type: TransactionType.income,
        amount: DecimalUtils.parse('100.00'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        occurredAt: DateTime.utc(2026, 10, 15, 10),
      );
      final novStart = await txRepo.createTransaction(
        accountId: account.id,
        type: TransactionType.income,
        amount: DecimalUtils.parse('200.00'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        occurredAt: DateTime.utc(2026, 11, 1, 0),
      );
      final novEnd = await txRepo.createTransaction(
        accountId: account.id,
        type: TransactionType.expense,
        amount: DecimalUtils.parse('50.00'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        occurredAt: DateTime.utc(2026, 11, 30, 23, 59, 59),
      );
      final dec = await txRepo.createTransaction(
        accountId: account.id,
        type: TransactionType.income,
        amount: DecimalUtils.parse('300.00'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
        occurredAt: DateTime.utc(2026, 12, 1, 0),
      );

      final november = await txRepo.listTransactionsByPeriod(
        start: DateTime.utc(2026, 11, 1, 0),
        end: DateTime.utc(2026, 11, 30, 23, 59, 59),
      );

      expect(
        november.map((t) => t.id).toList(),
        equals([novEnd.id, novStart.id]),
      );
      expect(november.any((t) => t.id == oct.id || t.id == dec.id), isFalse);
    });
  });
}
