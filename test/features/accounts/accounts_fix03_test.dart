import 'package:decimal/decimal.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/core/providers/database_provider.dart';
import 'package:vlasne/core/theme/app_theme.dart';
import 'package:vlasne/core/theme/vlasne_colors.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/widgets/vlasne_scaffold.dart';
import 'package:vlasne/core/widgets/vlasne_sticky_header.dart';
import 'package:vlasne/features/accounts/data/accounts_repository.dart';
import 'package:vlasne/features/accounts/domain/account_rules.dart';
import 'package:vlasne/features/accounts/presentation/account_details_screen.dart';
import 'package:vlasne/features/accounts/presentation/account_form_modal.dart';
import 'package:vlasne/features/accounts/presentation/account_widgets.dart';
import 'package:vlasne/features/accounts/presentation/accounts_screen.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/providers/sync_providers.dart';
import 'package:vlasne/features/sync/services/drift_backup_service.dart';
import 'package:vlasne/features/transactions/data/transactions_repository.dart';
import 'package:vlasne/l10n/app_localizations.dart';

class _WritableSyncController extends SyncController {
  @override
  SyncState build() => const SyncState(status: SyncStatus.synced);

  @override
  Future<void> ensureWritableAsync() async {}

  @override
  bool schedulePush() => true;
}

Widget _wrapTestApp({
  required ProviderContainer container,
  required Widget child,
  Locale locale = const Locale('uk'),
}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: AppTheme.light(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  group('AccountType serialization & Drift storage', () {
    late AppDatabase db;
    late AccountsRepository accountsRepo;
    late DriftBackupService backupService;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      accountsRepo = AccountsRepository(db);
      backupService = DriftBackupService(db);
    });

    tearDown(() async {
      await db.close();
    });

    test('round-trips all 5 AccountType snake_case wire values', () {
      expect(AccountType.cash.wireValue, equals('cash'));
      expect(AccountType.debitCard.wireValue, equals('debit_card'));
      expect(AccountType.creditCard.wireValue, equals('credit_card'));
      expect(AccountType.bankAccount.wireValue, equals('bank_account'));
      expect(AccountType.other.wireValue, equals('other'));

      for (final type in AccountType.values) {
        expect(AccountType.fromWireValue(type.wireValue), equals(type));
      }
      expect(
        () => AccountType.fromWireValue('card'),
        throwsArgumentError,
      );
      expect(
        () => AccountType.fromWireValue('envelope'),
        throwsArgumentError,
      );
    });

    test('persists optional card/credit/target/bankName fields in Drift and backup JSON',
        () async {
      final creditCard = await accountsRepo.createAccount(
        name: 'Monobank Credit',
        accountType: AccountType.creditCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('-5000.00'),
        cardLast4: '4441 1144 1234 9876',
        creditLimit: DecimalUtils.parse('50000.00'),
        gracePeriodDays: 60,
        reminderDaysBefore: 7,
        bankName: '  Monobank  ',
      );
      final savings = await accountsRepo.createAccount(
        name: 'Drone Jar',
        accountType: AccountType.other,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('12000.00'),
        targetAmount: DecimalUtils.parse('50000.00'),
        bankName: 'ShouldBeClearedForOther',
      );

      expect(creditCard.cardLast4, equals('9876'));
      expect(creditCard.bankName, equals('Monobank'));
      expect(creditCard.creditLimit, equals(DecimalUtils.parse('50000.00')));
      expect(creditCard.gracePeriodDays, equals(60));
      expect(creditCard.reminderDaysBefore, equals(7));
      expect(savings.targetAmount, equals(DecimalUtils.parse('50000.00')));
      expect(savings.bankName, isNull);

      final envelope = await backupService.exportEnvelope(
        activeDeviceId: 'device-1',
      );
      final rawJson = envelope.toJson();
      final reparsed = VlasneBackupEnvelope.fromJson(rawJson);

      final exportedCredit = reparsed.data.accounts.firstWhere(
        (a) => a.id == creditCard.id,
      );
      expect(exportedCredit.accountType, equals(AccountType.creditCard));
      expect(exportedCredit.cardLast4, equals('9876'));
      expect(exportedCredit.bankName, equals('Monobank'));
      expect(
        exportedCredit.creditLimit,
        equals(DecimalUtils.parse('50000.00')),
      );
      expect(exportedCredit.gracePeriodDays, equals(60));
      expect(exportedCredit.reminderDaysBefore, equals(7));

      final exportedSavings = reparsed.data.accounts.firstWhere(
        (a) => a.id == savings.id,
      );
      expect(exportedSavings.accountType, equals(AccountType.other));
      expect(exportedSavings.bankName, isNull);
      expect(
        exportedSavings.targetAmount,
        equals(DecimalUtils.parse('50000.00')),
      );

      // Import into a clean DB and verify bankName round-trips cleanly.
      final targetDb = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(targetDb.close);
      final targetBackup = DriftBackupService(targetDb);
      await targetBackup.importEnvelopeAtomic(reparsed);
      final importedCredit = await AccountsRepository(
        targetDb,
      ).getAccountById(creditCard.id);
      expect(importedCredit?.bankName, equals('Monobank'));
    });

    test('deduplicates Bank / Service and name suggestions case-insensitively',
        () {
      final merged = AccountRules.mergeUniqueSuggestions(
        AccountRules.bankServicePresets,
        const <String>[
          'monobank',
          '  WISE  ',
          'Interactive Brokers',
          'interactive brokers',
          '   ',
        ],
      );
      expect(merged.where((e) => e.toLowerCase() == 'monobank'), hasLength(1));
      expect(merged.where((e) => e.toLowerCase() == 'wise'), hasLength(1));
      expect(
        merged.where((e) => e.toLowerCase() == 'interactive brokers'),
        hasLength(1),
      );
      expect(merged.first, equals('Monobank'));
      expect(merged.last, equals('Interactive Brokers'));
    });

    test('computes exact Decimal progress and credit utilization thresholds',
        () {
      final normalBoundary = AccountRules.computeProgress(
        current: DecimalUtils.parse('7500.00'),
        target: DecimalUtils.parse('10000.00'),
      );
      expect(normalBoundary.displayPercentage, equals(Decimal.fromInt(75)));
      expect(
        AccountRules.creditUtilizationLevel(normalBoundary.rawPercentage),
        equals(CreditUtilizationLevel.normal),
      );

      final warningLower = AccountRules.computeProgress(
        current: DecimalUtils.parse('7501.00'),
        target: DecimalUtils.parse('10000.00'),
      );
      expect(
        AccountRules.creditUtilizationLevel(warningLower.rawPercentage),
        equals(CreditUtilizationLevel.warning),
      );

      final warningUpper = AccountRules.computeProgress(
        current: DecimalUtils.parse('9000.00'),
        target: DecimalUtils.parse('10000.00'),
      );
      expect(
        AccountRules.creditUtilizationLevel(warningUpper.rawPercentage),
        equals(CreditUtilizationLevel.warning),
      );

      final critical = AccountRules.computeProgress(
        current: DecimalUtils.parse('9001.00'),
        target: DecimalUtils.parse('10000.00'),
      );
      expect(
        AccountRules.creditUtilizationLevel(critical.rawPercentage),
        equals(CreditUtilizationLevel.critical),
      );

      final overflowGoal = AccountRules.computeProgress(
        current: DecimalUtils.parse('60000.00'),
        target: DecimalUtils.parse('50000.00'),
      );
      expect(overflowGoal.displayPercentage, equals(Decimal.fromInt(120)));
      expect(overflowGoal.fillFraction, equals(1.0));
    });
  });

  group('Balance constraints & card masking', () {
    late AppDatabase db;
    late AccountsRepository accountsRepo;
    late TransactionsRepository txRepo;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      accountsRepo = AccountsRepository(db);
      txRepo = TransactionsRepository(db, accountsRepo);
    });

    tearDown(() async {
      await db.close();
    });

    test('rejects negative balance for non-credit accounts', () async {
      for (final type in const [
        AccountType.cash,
        AccountType.debitCard,
        AccountType.bankAccount,
        AccountType.other,
      ]) {
        expect(
          () => accountsRepo.createAccount(
            name: 'Test ${type.wireValue}',
            accountType: type,
            currencyCode: 'UAH',
            balance: DecimalUtils.parse('-1.00'),
          ),
          throwsA(isA<AccountBalanceConstraintException>()),
        );
      }

      final debit = await accountsRepo.createAccount(
        name: 'Debit',
        accountType: AccountType.debitCard,
        currencyCode: 'UAH',
        balance: DecimalUtils.parse('100.00'),
      );

      expect(
        () => txRepo.createTransaction(
          accountId: debit.id,
          type: TransactionType.expense,
          amount: DecimalUtils.parse('150.00'),
          fxRateSnapshot: Decimal.one,
          baseCurrencyCode: 'UAH',
        ),
        throwsA(isA<AccountBalanceConstraintException>()),
      );

      final reloaded = await accountsRepo.getAccountById(debit.id);
      expect(reloaded?.balance, equals(DecimalUtils.parse('100.00')));
    });

    test('allows credit card debt down to -creditLimit and rejects beyond',
        () async {
      final credit = await accountsRepo.createAccount(
        name: 'Credit',
        accountType: AccountType.creditCard,
        currencyCode: 'UAH',
        balance: Decimal.zero,
        creditLimit: DecimalUtils.parse('10000.00'),
      );

      await txRepo.createTransaction(
        accountId: credit.id,
        type: TransactionType.expense,
        amount: DecimalUtils.parse('10000.00'),
        fxRateSnapshot: Decimal.one,
        baseCurrencyCode: 'UAH',
      );
      final atLimit = await accountsRepo.getAccountById(credit.id);
      expect(atLimit?.balance, equals(DecimalUtils.parse('-10000.00')));

      expect(
        () => txRepo.createTransaction(
          accountId: credit.id,
          type: TransactionType.expense,
          amount: DecimalUtils.parse('0.01'),
          fxRateSnapshot: Decimal.one,
          baseCurrencyCode: 'UAH',
        ),
        throwsA(isA<AccountBalanceConstraintException>()),
      );
    });

    test('extracts last 4 digits and masks card number', () {
      expect(
        AccountRules.extractCardLast4('4441 1144 5555 1234'),
        equals('1234'),
      );
      expect(AccountRules.extractCardLast4('1234'), equals('1234'));
      expect(AccountRules.extractCardLast4('   '), isNull);
      expect(
        () => AccountRules.extractCardLast4('123'),
        throwsArgumentError,
      );
      expect(
        AccountRules.formatMaskedCardNumber('1234'),
        equals('**** **** **** 1234'),
      );
    });
  });

  group('Accounts UI & AccountFormModal widgets', () {
    testWidgets(
      'displays masked card number, credit card info line for positive vs negative balance, and reminder bell',
      (WidgetTester tester) async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final accountsRepo = AccountsRepository(db);
        final txRepo = TransactionsRepository(db, accountsRepo);

        await accountsRepo.createAccount(
          id: 'cc-pos',
          name: 'Картка Плюс',
          accountType: AccountType.creditCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('5000.00'),
          cardLast4: '1111',
          creditLimit: DecimalUtils.parse('30000.00'),
          gracePeriodDays: 60,
          reminderDaysBefore: 7,
        );

        await accountsRepo.createAccount(
          id: 'cc-neg',
          name: 'Картка Борг',
          accountType: AccountType.creditCard,
          currencyCode: 'UAH',
          balance: Decimal.zero,
          cardLast4: '2222',
          creditLimit: DecimalUtils.parse('40000.00'),
          gracePeriodDays: 30,
          reminderDaysBefore: 7,
        );
        await txRepo.createTransaction(
          accountId: 'cc-neg',
          type: TransactionType.expense,
          amount: DecimalUtils.parse('2500.00'),
          fxRateSnapshot: Decimal.one,
          baseCurrencyCode: 'UAH',
          occurredAt: DateTime.utc(2026, 12, 1, 10),
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: AccountsScreen(
              destinations: const <VlasneNavDestination>[
                VlasneNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Overview',
                ),
                VlasneNavDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet),
                  label: 'Accounts',
                ),
              ],
              selectedIndex: 1,
              onDestinationSelected: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('**** **** **** 1111'), findsOneWidget);
        expect(find.textContaining('**** **** **** 2222'), findsOneWidget);
        expect(
          find.textContaining('Кредитний ліміт 30000.00 UAH · Пільговий період 60 дн.'),
          findsOneWidget,
        );
        expect(
          find.text('Кредитний ліміт 2500.00 / 40000.00 · 6%'),
          findsNWidgets(2),
        );
        expect(
          find.text('Пільговий період до 31.12'),
          findsOneWidget,
        );
        final progressRect = tester.getRect(
          find.byKey(const ValueKey<String>('account_credit_progress_cc-neg')),
        );
        final graceRect = tester.getRect(
          find.text('Пільговий період до 31.12'),
        );
        expect(graceRect.top, greaterThanOrEqualTo(progressRect.bottom));
        final bellIcon = find.byIcon(Icons.notifications_active_outlined);
        expect(bellIcon, findsOneWidget);
        final bellTooltip = tester.widget<Tooltip>(
          find.ancestor(of: bellIcon, matching: find.byType(Tooltip)).first,
        );
        expect(
          bellTooltip.message,
          equals('Нагадати за 7 дн. до кінця пільгового'),
        );
        final cardTooltip = tester.widget<Tooltip>(
          find
              .ancestor(
                of: find.byKey(const ValueKey<String>('account_card_cc-pos')),
                matching: find.byType(Tooltip),
              )
              .first,
        );
        expect(
          cardTooltip.message,
          equals('Натисніть, щоб відкрити'),
        );
        final dragTooltip = tester.widget<Tooltip>(
          find
              .ancestor(
                of: find.byKey(
                  const ValueKey<String>('account_drag_handle_cc-pos'),
                ),
                matching: find.byType(Tooltip),
              )
              .first,
        );
        expect(
          dragTooltip.message,
          equals('Перетягніть, щоб змінити порядок'),
        );
      },
    );

    testWidgets(
      'keeps "У капіталі" badge text in both states with proper style and Tooltip',
      (WidgetTester tester) async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final accountsRepo = AccountsRepository(db);

        await accountsRepo.createAccount(
          id: 'acc-in',
          name: 'Included Cash',
          accountType: AccountType.cash,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('1000.00'),
          includeInNetWorth: true,
        );
        await accountsRepo.createAccount(
          id: 'acc-out',
          name: 'Excluded Cash',
          accountType: AccountType.cash,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('500.00'),
          includeInNetWorth: false,
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: AccountsScreen(
              destinations: const <VlasneNavDestination>[
                VlasneNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Overview',
                ),
                VlasneNavDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet),
                  label: 'Accounts',
                ),
              ],
              selectedIndex: 1,
              onDestinationSelected: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('У капіталі'), findsNWidgets(2));
        expect(find.text('Виключено'), findsNothing);

        final badges = tester.widgetList<NetWorthInclusionBadge>(
          find.byType(NetWorthInclusionBadge),
        ).toList();
        expect(badges, hasLength(2));

        final includedTooltip = tester.widget<Tooltip>(
          find.descendant(
            of: find.byWidget(badges[0]),
            matching: find.byType(Tooltip),
          ),
        );
        final excludedTooltip = tester.widget<Tooltip>(
          find.descendant(
            of: find.byWidget(badges[1]),
            matching: find.byType(Tooltip),
          ),
        );
        expect(
          includedTooltip.message,
          equals('Враховується у Власному капіталі'),
        );
        expect(
          excludedTooltip.message,
          equals('Не враховується у Власному капіталі'),
        );

        final theme = AppTheme.light();
        final colors = theme.extension<VlasneColors>()!;
        final includedContainer = tester.widget<Container>(
          find.descendant(
            of: find.byWidget(badges[0]),
            matching: find.byType(Container),
          ),
        );
        final excludedContainer = tester.widget<Container>(
          find.descendant(
            of: find.byWidget(badges[1]),
            matching: find.byType(Container),
          ),
        );
        expect(
          (includedContainer.decoration! as BoxDecoration).color,
          equals(colors.incomeContainer),
        );
        expect(
          (excludedContainer.decoration! as BoxDecoration).color,
          equals(theme.colorScheme.surfaceContainerHighest),
        );
      },
    );

    testWidgets(
      'renders two-layer inline progress bars for goal accounts and 3 credit utilization thresholds',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final accountsRepo = AccountsRepository(db);

        await accountsRepo.createAccount(
          id: 'goal-progress',
          name: 'Trip Jar',
          accountType: AccountType.other,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('15000.00'),
          targetAmount: DecimalUtils.parse('50000.00'),
        );
        await accountsRepo.createAccount(
          id: 'goal-done',
          name: 'Gift Jar',
          accountType: AccountType.other,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('12000.00'),
          targetAmount: DecimalUtils.parse('10000.00'),
        );
        await accountsRepo.createAccount(
          id: 'cc-normal',
          name: 'CC 75',
          accountType: AccountType.creditCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('-7500.00'),
          creditLimit: DecimalUtils.parse('10000.00'),
        );
        await accountsRepo.createAccount(
          id: 'cc-warning',
          name: 'CC 80',
          accountType: AccountType.creditCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('-8000.00'),
          creditLimit: DecimalUtils.parse('10000.00'),
        );
        await accountsRepo.createAccount(
          id: 'cc-critical',
          name: 'CC 95',
          accountType: AccountType.creditCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('-9500.00'),
          creditLimit: DecimalUtils.parse('10000.00'),
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: AccountsScreen(
              destinations: const <VlasneNavDestination>[
                VlasneNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Overview',
                ),
                VlasneNavDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet),
                  label: 'Accounts',
                ),
              ],
              selectedIndex: 1,
              onDestinationSelected: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        final theme = AppTheme.light();
        final colors = theme.extension<VlasneColors>()!;

        Color fillColorFor(String key) {
          final bar = find.byKey(ValueKey<String>(key));
          expect(bar, findsOneWidget);
          final filledBox = tester.widget<DecoratedBox>(
            find.descendant(
              of: find.descendant(
                of: bar,
                matching: find.byType(OverflowBox),
              ),
              matching: find.byType(DecoratedBox),
            ),
          );
          return (filledBox.decoration as BoxDecoration).color!;
        }

        double widthFactorFor(String key) {
          final box = tester.widget<FractionallySizedBox>(
            find.descendant(
              of: find.byKey(ValueKey<String>(key)),
              matching: find.byType(FractionallySizedBox),
            ),
          );
          return box.widthFactor!;
        }

        expect(
          find.text('Цільова сума 15000.00 / 50000.00 · 30%'),
          findsNWidgets(2),
        );
        expect(
          widthFactorFor('account_goal_progress_goal-progress'),
          closeTo(0.3, 0.0001),
        );
        expect(
          fillColorFor('account_goal_progress_goal-progress'),
          equals(theme.colorScheme.primary),
        );

        expect(
          find.text('Цільова сума 12000.00 / 10000.00 · 120%'),
          findsNWidgets(2),
        );
        expect(
          widthFactorFor('account_goal_progress_goal-done'),
          equals(1.0),
        );
        expect(
          fillColorFor('account_goal_progress_goal-done'),
          equals(colors.income),
        );

        expect(
          fillColorFor('account_credit_progress_cc-normal'),
          equals(theme.colorScheme.primary),
        );
        expect(
          fillColorFor('account_credit_progress_cc-warning'),
          equals(Colors.amber.shade700),
        );
        expect(
          fillColorFor('account_credit_progress_cc-critical'),
          equals(theme.colorScheme.error),
        );

        // Verify dark text contrast on bright amber fill.
        final warningFilledText = tester.widget<Text>(
          find.descendant(
            of: find.descendant(
              of: find.byKey(
                const ValueKey<String>('account_credit_progress_cc-warning'),
              ),
              matching: find.byType(OverflowBox),
            ),
            matching: find.byType(Text),
          ),
        );
        expect(
          warningFilledText.style?.color,
          equals(AccountInlineProgressBar.contrastTextColorFor(Colors.amber.shade700)),
        );
        expect(
          warningFilledText.style?.color,
          isNot(equals(Colors.white)),
        );

        // Open details screen and verify progress bar renders there too.
        await tester.tap(find.text('CC 95'));
        await tester.pumpAndSettle();
        expect(find.byType(AccountDetailsScreen), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('account_credit_progress_cc-critical')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'refreshes account name suggestions on type change, deduplicates bank suggestions, and selects all reminder days on focus',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final accountsRepo = AccountsRepository(db);
        await accountsRepo.createAccount(
          name: 'Мій Гаманець',
          accountType: AccountType.cash,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('500.00'),
        );
        await accountsRepo.createAccount(
          name: 'IBKR Card',
          accountType: AccountType.debitCard,
          currencyCode: 'USD',
          balance: DecimalUtils.parse('1000.00'),
          bankName: 'My Custom Bank',
        );
        await accountsRepo.createAccount(
          name: 'Mono Dup',
          accountType: AccountType.debitCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('100.00'),
          bankName: 'monobank',
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => showAccountFormModal(context),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        // Initially Debit Card: Bank / Service field is visible, name includes custom debit name.
        final bankFieldFinder = find.byKey(
          const ValueKey<String>('account_bank_name_field'),
        );
        expect(bankFieldFinder, findsOneWidget);

        // Open Bank / Service dropdown via trailing arrow button.
        await tester.tap(
          find.byKey(const ValueKey<String>('account_bank_name_dropdown_button')),
        );
        await tester.pumpAndSettle();
        expect(find.widgetWithText(ListTile, 'Monobank'), findsOneWidget);
        expect(find.widgetWithText(ListTile, 'monobank'), findsNothing);
        // Custom bank name is in the scrollable overlay list (scroll down to confirm).
        final optionsList = find.byType(ListView).last;
        await tester.scrollUntilVisible(
          find.widgetWithText(ListTile, 'My Custom Bank'),
          150,
          scrollable: find.descendant(
            of: optionsList,
            matching: find.byType(Scrollable),
          ),
        );
        expect(find.widgetWithText(ListTile, 'My Custom Bank'), findsOneWidget);

        // Switch AccountType to Cash -> bank field hides & name suggestions refresh immediately.
        await tester.tap(
          find.byKey(const ValueKey<String>('account_type_dropdown')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Готівка').last);
        await tester.pumpAndSettle();

        expect(bankFieldFinder, findsNothing);

        final nameFinder = find.byKey(
          const ValueKey<String>('account_name_field'),
        );
        await tester.tap(nameFinder);
        await tester.pumpAndSettle();
        expect(find.widgetWithText(ListTile, 'Мій Гаманець'), findsOneWidget);
        expect(find.widgetWithText(ListTile, 'Зарплатна'), findsNothing);
        expect(find.widgetWithText(ListTile, 'IBKR Card'), findsNothing);

        // Type custom name text, then switch to Credit Card -> text preserved & suggestions refreshed.
        await tester.enterText(nameFinder, 'Моя');
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey<String>('account_type_dropdown')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Кредитна картка').last);
        await tester.pumpAndSettle();

        final editableName = tester.widget<EditableText>(
          find.descendant(of: nameFinder, matching: find.byType(EditableText)),
        );
        expect(editableName.controller.text, equals('Моя'));
        expect(bankFieldFinder, findsOneWidget);

        // Check exact field order for credit_card:
        // Card Number -> Balance -> Credit Limit.
        final cardNumberRect = tester.getRect(
          find.byKey(const ValueKey<String>('account_card_number_field')),
        );
        final balanceRect = tester.getRect(
          find.byKey(const ValueKey<String>('account_balance_field')),
        );
        final creditLimitRect = tester.getRect(
          find.byKey(const ValueKey<String>('account_credit_limit_field')),
        );
        expect(cardNumberRect.top, lessThan(balanceRect.top));
        expect(balanceRect.top, lessThan(creditLimitRect.top));

        // Focusing Name after switching to credit_card opens credit_card presets immediately.
        await tester.tap(nameFinder);
        await tester.pumpAndSettle();
        await tester.enterText(nameFinder, '');
        await tester.pumpAndSettle();
        expect(find.widgetWithText(ListTile, 'Кредитка'), findsOneWidget);
        expect(find.widgetWithText(ListTile, 'Мій Гаманець'), findsNothing);

        // Reminder days field shows updated copy and selects all text on focus.
        expect(find.text('Нагадати за'), findsOneWidget);
        expect(find.text('дн. до кінця пільгового'), findsOneWidget);
        final reminderFinder = find.byKey(
          const ValueKey<String>('account_reminder_days_field'),
        );
        await tester.ensureVisible(reminderFinder);
        await tester.tap(reminderFinder);
        await tester.pumpAndSettle();

        final reminderEditable = tester.widget<EditableText>(
          find.descendant(
            of: reminderFinder,
            matching: find.byType(EditableText),
          ),
        );
        expect(reminderEditable.controller.text, equals('7'));
        expect(reminderEditable.controller.selection.baseOffset, equals(0));
        expect(reminderEditable.controller.selection.extentOffset, equals(1));
      },
    );

    testWidgets('selects all text when balance field gains focus',
        (WidgetTester tester) async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          syncControllerProvider.overrideWith(_WritableSyncController.new),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      await tester.pumpWidget(
        _wrapTestApp(
          container: container,
          child: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showAccountFormModal(context),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final balanceFinder = find.byKey(
        const ValueKey<String>('account_balance_field'),
      );
      expect(balanceFinder, findsOneWidget);

      await tester.tap(balanceFinder);
      await tester.pumpAndSettle();

      final editable = tester.widget<EditableText>(
        find.descendant(
          of: balanceFinder,
          matching: find.byType(EditableText),
        ),
      );
      expect(editable.controller.text, equals('0.00'));
      expect(editable.controller.selection.baseOffset, equals(0));
      expect(editable.controller.selection.extentOffset, equals(4));
    });

    testWidgets(
      'groups accounts by AccountType, hides empty groups, and persists drag-and-drop sortOrder',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final accountsRepo = AccountsRepository(db);

        await accountsRepo.createAccount(
          id: 'other-1',
          name: 'Jar A',
          accountType: AccountType.other,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('100.00'),
          sortOrder: 0,
        );
        await accountsRepo.createAccount(
          id: 'cash-1',
          name: 'Cash One',
          accountType: AccountType.cash,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('200.00'),
          sortOrder: 1,
        );
        await accountsRepo.createAccount(
          id: 'cash-2',
          name: 'Cash Two',
          accountType: AccountType.cash,
          currencyCode: 'USD',
          balance: DecimalUtils.parse('50.00'),
          sortOrder: 2,
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: AccountsScreen(
              destinations: const <VlasneNavDestination>[
                VlasneNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Overview',
                ),
                VlasneNavDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet),
                  label: 'Accounts',
                ),
              ],
              selectedIndex: 1,
              onDestinationSelected: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Only Cash and Other groups exist; empty groups are hidden.
        final cashGroup = find.byKey(
          const ValueKey<String>('accounts_group_cash'),
        );
        final otherGroup = find.byKey(
          const ValueKey<String>('accounts_group_other'),
        );
        expect(cashGroup, findsOneWidget);
        expect(otherGroup, findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('accounts_group_debit_card')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey<String>('accounts_group_credit_card')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey<String>('accounts_group_bank_account')),
          findsNothing,
        );
        expect(
          tester.getRect(cashGroup).top,
          lessThan(tester.getRect(otherGroup).top),
        );

        // Trigger reorder inside Cash group: move Cash One (0) to index 1.
        final cashReorder = tester.widget<ReorderableListView>(
          find.byKey(const ValueKey<String>('accounts_reorder_list_cash')),
        );
        cashReorder.onReorderItem!(0, 1);
        await tester.pumpAndSettle();

        final persisted = await accountsRepo.listAccounts();
        expect(
          persisted.map((a) => a.id).toList(),
          equals(<String>['cash-2', 'cash-1', 'other-1']),
        );
        expect(
          persisted.map((a) => a.sortOrder).toList(),
          equals(<int>[0, 1, 2]),
        );
      },
    );

    testWidgets(
      'renders 5-row mobile account card layout at 320px width without overflow',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(320, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final accountsRepo = AccountsRepository(db);
        final txRepo = TransactionsRepository(db, accountsRepo);

        await accountsRepo.createAccount(
          id: 'cc-mob',
          name: 'Основна кредитна картка Monobank',
          accountType: AccountType.creditCard,
          currencyCode: 'UAH',
          balance: Decimal.zero,
          cardLast4: '4321',
          creditLimit: DecimalUtils.parse('50000.00'),
          gracePeriodDays: 62,
          reminderDaysBefore: 5,
        );
        await txRepo.createTransaction(
          accountId: 'cc-mob',
          type: TransactionType.expense,
          amount: DecimalUtils.parse('41000.00'),
          fxRateSnapshot: Decimal.one,
          baseCurrencyCode: 'UAH',
          occurredAt: DateTime.utc(2026, 12, 1, 10),
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: AccountsScreen(
              destinations: const <VlasneNavDestination>[
                VlasneNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Overview',
                ),
                VlasneNavDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet),
                  label: 'Accounts',
                ),
              ],
              selectedIndex: 1,
              onDestinationSelected: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(
          find.byKey(const ValueKey<String>('account_mobile_card_cc-mob')),
          findsOneWidget,
        );

        // Verify strict 5-row vertical stacking order.
        final row1Name = tester.getRect(
          find.text('Основна кредитна картка Monobank'),
        );
        final row1Handle = tester.getRect(
          find.byKey(const ValueKey<String>('account_drag_handle_cc-mob')),
        );
        final row2Badge = tester.getRect(find.byType(NetWorthInclusionBadge));
        final row3Subtitle = tester.getRect(
          find.text('Кредитна картка · **** **** **** 4321 · UAH'),
        );
        final row4Bar = tester.getRect(
          find.byKey(const ValueKey<String>('account_credit_progress_cc-mob')),
        );
        final row5Grace = tester.getRect(
          find.byIcon(Icons.notifications_active_outlined),
        );

        expect(row1Handle.left, greaterThanOrEqualTo(row1Name.right - 2));
        expect(row2Badge.top, greaterThan(row1Name.top));
        expect(row3Subtitle.top, greaterThan(row2Badge.top));
        expect(row4Bar.top, greaterThan(row3Subtitle.top));
        expect(row5Grace.top, greaterThan(row4Bar.top));
      },
    );

    testWidgets(
      'uses dark-theme-safe high-contrast text color on bright progress bar fills',
      (WidgetTester tester) async {
        final darkTheme = AppTheme.dark();
        final brightFill = darkTheme.colorScheme.primary;
        final expectedInk = AccountInlineProgressBar.contrastTextColorFor(
          brightFill,
        );

        await tester.pumpWidget(
          MaterialApp(
            theme: darkTheme,
            home: Scaffold(
              body: SizedBox(
                width: 300,
                child: AccountInlineProgressBar(
                  fillFraction: 0.6,
                  label: 'Test 60%',
                  fillColor: brightFill,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final filledText = tester.widget<Text>(
          find.descendant(
            of: find.byType(OverflowBox),
            matching: find.byType(Text),
          ),
        );
        expect(filledText.style?.color, equals(expectedInk));
        expect(
          AccountInlineProgressBar.contrastTextColorFor(Colors.amber.shade700),
          equals(const Color(0xFF111827)),
        );
        expect(
          AccountInlineProgressBar.contrastTextColorFor(darkTheme.colorScheme.error),
          equals(const Color(0xFF111827)),
        );
        expect(
          AccountInlineProgressBar.contrastTextColorFor(const Color(0xFF1A237E)),
          equals(Colors.white),
        );
      },
    );

    testWidgets(
      'keeps pinned header row visible while scrolling subtitle on AccountsScreen',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final accountsRepo = AccountsRepository(db);
        for (var i = 0; i < 10; i++) {
          await accountsRepo.createAccount(
            id: 'cash-scroll-$i',
            name: 'Cash $i',
            accountType: AccountType.cash,
            currencyCode: 'UAH',
            balance: DecimalUtils.parse('100.00'),
          );
        }

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: AccountsScreen(
              destinations: const <VlasneNavDestination>[
                VlasneNavDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Overview',
                ),
                VlasneNavDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet),
                  label: 'Accounts',
                ),
              ],
              selectedIndex: 1,
              onDestinationSelected: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        final headerFinder = find.byType(SliverPersistentHeader);
        expect(headerFinder, findsOneWidget);
        expect(
          tester.widget<SliverPersistentHeader>(headerFinder).pinned,
          isTrue,
        );

        final titleRectBefore = tester.getRect(find.text('Рахунки'));
        final buttonRectBefore = tester.getRect(
          find.byKey(const ValueKey<String>('accounts_add_button')),
        );
        expect(
          (titleRectBefore.center.dy - buttonRectBefore.center.dy).abs(),
          lessThan(4),
        );
        expect(buttonRectBefore.height, lessThanOrEqualTo(kVlasneHeaderButtonHeight));
        expect(find.text('Додати'), findsOneWidget);

        // Scroll down so subtitle scrolls off while header stays pinned.
        await tester.drag(
          find.byType(CustomScrollView).first,
          const Offset(0, -400),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(
          tester.getRect(find.text('Рахунки')).top,
          equals(titleRectBefore.top),
        );
        expect(
          tester
              .getRect(find.byKey(const ValueKey<String>('accounts_add_button')))
              .top,
          equals(buttonRectBefore.top),
        );
        expect(
          find.textContaining('Ліквідні залишки:'),
          findsNothing,
        );
      },
    );

    testWidgets(
      'renders AccountFormModal at 320px width without RenderFlex overflow',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(320, 720);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncControllerProvider.overrideWith(_WritableSyncController.new),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapTestApp(
            container: container,
            child: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => showAccountFormModal(context),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Switch to Credit Card to verify all fields + switch + buttons fit at 320px.
        await tester.tap(
          find.byKey(const ValueKey<String>('account_type_dropdown')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Кредитна картка').last);
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('Скасувати'), findsOneWidget);
        expect(find.text('Зберегти'), findsOneWidget);
      },
    );
  });
}
