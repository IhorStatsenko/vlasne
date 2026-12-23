import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/core/providers/database_provider.dart';
import 'package:vlasne/core/providers/user_settings_provider.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/utils/uuid_utils.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('AppDatabase schema and constraints', () {
    test('creates all 12 tables and critical indexes', () async {
      final tableRows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%'",
          )
          .get();
      final tableNames = tableRows
          .map((row) => row.read<String>('name'))
          .toSet();

      expect(
        tableNames,
        containsAll(<String>{
          'accounts',
          'transactions',
          'deposits',
          'loans',
          'ovdp_positions',
          'investment_positions',
          'cash_flow_events',
          'user_settings',
          'fx_rates_cache',
          'depo_securities_cache',
          'market_quotes_cache',
          'sync_metadata',
        }),
      );
      expect(tableNames, hasLength(12));

      final indexRows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'index' AND name NOT LIKE 'sqlite_%'",
          )
          .get();
      final indexNames = indexRows
          .map((row) => row.read<String>('name'))
          .toSet();

      expect(
        indexNames,
        containsAll(<String>{
          'idx_accounts_active_sort',
          'idx_transactions_recent',
          'idx_transactions_account_date',
          'idx_transactions_transfer_group',
          'idx_deposits_status',
          'idx_loans_status',
          'idx_ovdp_isin',
          'idx_ovdp_maturity',
          'idx_investments_type_ticker',
          'idx_cash_flow_upcoming',
          'idx_cash_flow_source',
          'idx_fx_rates_source',
          'idx_depo_suffix_6',
          'idx_depo_suffix_4',
        }),
      );

      final depoColumns = await db
          .customSelect('PRAGMA table_info(depo_securities_cache)')
          .get();
      final depoColumnNames = depoColumns
          .map((row) => row.read<String>('name'))
          .toSet();
      expect(
        depoColumnNames,
        containsAll(<String>{'isin_suffix_6', 'isin_suffix_4'}),
      );
    });

    test('enforces PRAGMA foreign_keys = ON', () async {
      // Trigger database initialization first.
      final pragmaRows = await db
          .customSelect('PRAGMA foreign_keys')
          .get();
      expect(pragmaRows.single.data.values.single, equals(1));

      final now = DateTime.now().toUtc();
      await expectLater(
        () => db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            id: UuidUtils.generateV4(),
            accountId: UuidUtils.generateV4(),
            type: TransactionType.expense,
            amount: DecimalUtils.parse('100.00'),
            signedDelta: DecimalUtils.parse('-100.00'),
            currencyCode: 'UAH',
            fxRateSnapshot: DecimalUtils.parse('1.0000'),
            baseCurrencyCode: 'UAH',
            occurredAt: now,
            createdAt: now,
            updatedAt: now,
          ),
        ),
        throwsA(isA<SqliteException>()),
      );
    });

    test('initializes default user_settings row on open', () async {
      final settings = await (db.select(db.userSettings)
            ..where((t) => t.id.equals(AppDatabase.defaultSettingsId)))
          .getSingle();

      expect(settings.id, equals('default'));
      expect(settings.baseCurrency, equals(BaseCurrency.uah));
      expect(settings.locale, equals(AppLocale.uk));
      expect(settings.fxRateSource, equals(FxRateSource.nbu));
      expect(settings.showWelcomeModal, isTrue);
    });

    test('persists and reads Account with exact Decimal and snake_case enum', () async {
      final accountId = UuidUtils.generateV4();
      final now = DateTime.utc(2026, 12, 10, 14, 30);

      await db.into(db.accounts).insert(
        AccountsCompanion.insert(
          id: accountId,
          name: 'Monobank Чорна',
          accountType: AccountType.bankAccount,
          currencyCode: 'UAH',
          balance: Value(DecimalUtils.parse('45200.50')),
          includeInNetWorth: const Value(true),
          isArchived: const Value(false),
          sortOrder: const Value(1),
          createdAt: now,
          updatedAt: now,
        ),
      );

      final fetched = await (db.select(
        db.accounts,
      )..where((t) => t.id.equals(accountId))).getSingle();

      expect(fetched.name, equals('Monobank Чорна'));
      expect(fetched.accountType, equals(AccountType.bankAccount));
      expect(fetched.balance, equals(DecimalUtils.parse('45200.5')));
      expect(fetched.createdAt, equals(now));

      // Verify raw SQLite storage format (snake_case enum, TEXT Decimal, UTC Z).
      final rawRow = await db
          .customSelect(
            'SELECT account_type, balance, created_at FROM accounts WHERE id = ?',
            variables: [Variable.withString(accountId)],
          )
          .getSingle();
      expect(rawRow.read<String>('account_type'), equals('bank_account'));
      expect(rawRow.read<String>('balance'), equals('45200.5'));
      expect(rawRow.read<String>('created_at'), endsWith('Z'));
    });

    test('restricts deleting an Account that still has Transactions', () async {
      final accountId = UuidUtils.generateV4();
      final txId = UuidUtils.generateV4();
      final now = DateTime.now().toUtc();

      await db.into(db.accounts).insert(
        AccountsCompanion.insert(
          id: accountId,
          name: 'Cash UAH',
          accountType: AccountType.cash,
          currencyCode: 'UAH',
          createdAt: now,
          updatedAt: now,
        ),
      );

      await db.into(db.transactions).insert(
        TransactionsCompanion.insert(
          id: txId,
          accountId: accountId,
          type: TransactionType.income,
          amount: DecimalUtils.parse('500.00'),
          signedDelta: DecimalUtils.parse('500.00'),
          currencyCode: 'UAH',
          fxRateSnapshot: DecimalUtils.parse('1'),
          baseCurrencyCode: 'UAH',
          occurredAt: now,
          createdAt: now,
          updatedAt: now,
        ),
      );

      await expectLater(
        () => (db.delete(
          db.accounts,
        )..where((t) => t.id.equals(accountId))).go(),
        throwsA(isA<SqliteException>()),
      );
    });
  });

  group('UserSettings Riverpod providers', () {
    test('reads default settings and updates baseCurrency, locale, fxRateSource', () async {
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      // Keep the stream provider active in Riverpod 3 while reading `.future`.
      final subscription = container.listen(userSettingsProvider, (_, _) {});
      addTearDown(subscription.close);

      final initial = await container.read(userSettingsProvider.future);
      expect(initial.baseCurrency, equals(BaseCurrency.uah));
      expect(initial.locale, equals(AppLocale.uk));
      expect(initial.fxRateSource, equals(FxRateSource.nbu));
      expect(initial.showWelcomeModal, isTrue);

      final notifier = container.read(userSettingsProvider.notifier);
      await notifier.updateSettings(
        baseCurrency: BaseCurrency.usd,
        locale: AppLocale.en,
        fxRateSource: FxRateSource.monobank,
        showWelcomeModal: false,
      );

      // Wait until the Drift stream emits the updated settings.
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(container.read(baseCurrencyProvider), equals(BaseCurrency.usd));
      expect(container.read(appLocaleProvider), equals(AppLocale.en));
      expect(container.read(fxRateSourceProvider), equals(FxRateSource.monobank));
      expect(container.read(showWelcomeModalProvider), isFalse);
    });
  });
}
