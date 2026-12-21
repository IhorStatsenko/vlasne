import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/core/providers/database_provider.dart';
import 'package:vlasne/core/theme/app_theme.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/widgets/widgets.dart';
import 'package:vlasne/features/accounts/presentation/account_details_screen.dart';
import 'package:vlasne/features/accounts/presentation/accounts_state_provider.dart';
import 'package:vlasne/features/dashboard/presentation/dashboard_state_provider.dart';
import 'package:vlasne/features/fx_rates/providers/fx_rates_providers.dart';
import 'package:vlasne/features/home/presentation/home_shell.dart';
import 'package:vlasne/features/sync/providers/sync_providers.dart';
import 'package:vlasne/l10n/app_localizations.dart';

http.Client _createMockFxClient() {
  return MockClient((http.Request request) async {
    final host = request.url.host;
    if (host.contains('bank.gov.ua')) {
      return http.Response(
        jsonEncode([
          {'cc': 'USD', 'rate': 41.50},
          {'cc': 'EUR', 'rate': 44.85},
        ]),
        200,
      );
    }
    if (host.contains('monobank.ua')) {
      return http.Response(
        jsonEncode([
          {
            'currencyCodeA': 840,
            'currencyCodeB': 980,
            'rateBuy': 41.40,
            'rateSell': 41.90,
          },
          {
            'currencyCodeA': 978,
            'currencyCodeB': 980,
            'rateBuy': 44.75,
            'rateSell': 45.35,
          },
        ]),
        200,
      );
    }
    if (host.contains('privatbank.ua')) {
      return http.Response(
        jsonEncode([
          {'ccy': 'USD', 'base_ccy': 'UAH', 'buy': '41.30', 'sale': '41.90'},
          {'ccy': 'EUR', 'base_ccy': 'UAH', 'buy': '44.65', 'sale': '45.35'},
        ]),
        200,
      );
    }
    return http.Response('Not found', 404);
  });
}

ProviderContainer _createContainer() {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  final container = ProviderContainer(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
      autoShowSyncAuthModalProvider.overrideWithValue(false),
      fxHttpClientProvider.overrideWithValue(_createMockFxClient()),
    ],
  );
  addTearDown(() async {
    container.dispose();
    await db.close();
  });
  return container;
}

Widget _wrapHome({
  required ProviderContainer container,
  required Size size,
  Locale locale = const Locale('en'),
}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: MediaQuery(
        data: MediaQueryData(size: size),
        child: const HomeShell(),
      ),
    ),
  );
}

void main() {
  group('DashboardScreen responsive layout, base currency & FX switching', () {
    testWidgets(
      'switches base currency and FX source, and uses 2-column Row on desktop',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = _createContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        // Desktop uses NavigationRail and two AdaptiveTwoColumnRow widgets
        // laying out Row children side-by-side.
        expect(find.byType(NavigationRail), findsOneWidget);
        expect(find.byType(AdaptiveTwoColumnRow), findsNWidgets(2));
        expect(
          find.descendant(
            of: find.byType(AdaptiveTwoColumnRow).first,
            matching: find.byType(Row),
          ),
          findsWidgets,
        );

        // Initial base currency is USD.
        expect(find.textContaining('USD'), findsWidgets);

        // Switch base currency USD -> UAH.
        await tester.tap(
          find.byKey(const ValueKey<String>('currency_switcher_UAH')),
        );
        await tester.pumpAndSettle();
        expect(
          container.read(dashboardStateProvider).baseCurrency,
          equals(BaseCurrency.uah),
        );

        // Switch back UAH -> USD.
        await tester.tap(
          find.byKey(const ValueKey<String>('currency_switcher_USD')),
        );
        await tester.pumpAndSettle();
        expect(
          container.read(dashboardStateProvider).baseCurrency,
          equals(BaseCurrency.usd),
        );

        // Switch FX source from NBU (Official) to Monobank (Buy / Sell).
        expect(find.text('Official'), findsNWidgets(2));
        await tester.tap(find.byKey(const ValueKey<String>('fx_source_monobank')));
        await tester.pumpAndSettle();
        expect(
          container.read(activeFxSourceProvider),
          equals(FxRateSource.monobank),
        );
        expect(find.text('Buy / Sell'), findsNWidgets(2));
        expect(find.text('41.40 / 41.90'), findsOneWidget);
      },
    );

    testWidgets(
      'stacks cards vertically on mobile (< 840) with Currency Rates after Recent Operations',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = _createContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(390, 844)),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('vlasne_floating_nav_bar')),
          findsOneWidget,
        );
        expect(find.byType(AdaptiveTwoColumnRow), findsNothing);

        final heroTop = tester
            .getTopLeft(find.byKey(const ValueKey<String>('dashboard_hero_card')))
            .dy;
        final capitalTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('dashboard_capital_card')),
            )
            .dy;
        final upcomingTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('dashboard_upcoming_card')),
            )
            .dy;
        final recentTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('dashboard_recent_card')),
            )
            .dy;
        final ratesTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('dashboard_rates_card')),
            )
            .dy;

        expect(capitalTop, greaterThan(heroTop));
        expect(upcomingTop, greaterThan(capitalTop));
        expect(recentTop, greaterThan(upcomingTop));
        expect(ratesTop, greaterThan(recentTop));
      },
    );
  });

  group('AccountsScreen, AccountDetailsScreen, Transfers & Balance Adjustment', () {
    testWidgets(
      'displays dual currency amounts and navigates to AccountDetailsScreen',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = _createContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        // Navigate to Accounts tab (index 1).
        await tester.tap(find.text('Accounts'));
        await tester.pumpAndSettle();

        // Dual currency display for Monobank Black (142 500.00 UAH + ≈ 3 433.73 USD).
        expect(find.text('Monobank Black'), findsOneWidget);
        expect(find.text('142 500.00 UAH'), findsOneWidget);
        expect(find.text('≈ 3 433.73 USD'), findsOneWidget);

        // Tap Monobank Black card to navigate to AccountDetailsScreen.
        await tester.tap(find.text('Monobank Black'));
        await tester.pumpAndSettle();

        expect(find.byType(AccountDetailsScreen), findsOneWidget);
        expect(find.text('Current Balance'), findsOneWidget);
        expect(find.text('Add Operation'), findsOneWidget);
        expect(find.text('Adjust Balance'), findsOneWidget);
        expect(find.text('Transfer'), findsOneWidget);
      },
    );

    testWidgets(
      'multicurrency transfer updates both balances with Decimal and shows effective exchange rate',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = _createContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        // Navigate to Accounts -> Wise USD (12 450.00 USD).
        await tester.tap(find.text('Accounts'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Wise USD'));
        await tester.pumpAndSettle();

        // Open Transfer modal from AccountDetailsScreen (initialSource = Wise USD,
        // initialDestination = Monobank Black).
        await tester.tap(
          find.byKey(const ValueKey<String>('details_transfer_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Multicurrency Transfer'), findsOneWidget);

        // Enter Debit 100.00 USD and Credit 4200.00 UAH.
        await tester.enterText(
          find.byKey(const ValueKey<String>('transfer_debit_field')),
          '100.00',
        );
        await tester.pump();
        await tester.enterText(
          find.byKey(const ValueKey<String>('transfer_credit_field')),
          '4200.00',
        );
        await tester.pump();

        // Verify live effective exchange rate pill: 4200 / 100 = 42.0000 UAH.
        expect(
          find.byKey(const ValueKey<String>('transfer_effective_rate_pill')),
          findsOneWidget,
        );
        expect(find.text('1 USD = 42.0000 UAH'), findsOneWidget);

        // Save transfer.
        await tester.tap(
          find.byKey(const ValueKey<String>('transfer_save_button')),
        );
        await tester.pumpAndSettle();

        final accountsState = container.read(accountsStateProvider);
        final wise = accountsState.findAccountById(
          '11111111-1111-4111-8111-111111111102',
        )!;
        final mono = accountsState.findAccountById(
          '11111111-1111-4111-8111-111111111101',
        )!;

        // 12450.00 - 100.00 = 12350.00 USD; 142500.00 + 4200.00 = 146700.00 UAH.
        expect(wise.balance, equals(DecimalUtils.parse('12350.00')));
        expect(mono.balance, equals(DecimalUtils.parse('146700.00')));
        expect(find.text('12 350.00 USD'), findsOneWidget);
      },
    );

    testWidgets(
      'balance adjustment creates a balanceAdjustment record and updates account balance',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = _createContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Accounts'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Monobank Black'));
        await tester.pumpAndSettle();

        final initialCount = container
            .read(accountsStateProvider)
            .transactionsForAccount('11111111-1111-4111-8111-111111111101')
            .length;

        // Tap Adjust Balance quick action.
        await tester.tap(
          find.byKey(const ValueKey<String>('details_adjust_balance_button')),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey<String>('operation_amount_field')),
          '150000.00',
        );
        await tester.pump();
        await tester.enterText(
          find.byKey(const ValueKey<String>('operation_note_field')),
          'Year-end reconciliation',
        );
        await tester.pump();

        // Preview shows +7 500.00 UAH delta.
        expect(find.text('+7 500.00 UAH'), findsWidgets);

        await tester.tap(
          find.byKey(const ValueKey<String>('operation_save_button')),
        );
        await tester.pumpAndSettle();

        final state = container.read(accountsStateProvider);
        final mono = state.findAccountById(
          '11111111-1111-4111-8111-111111111101',
        )!;
        final txs = state.transactionsForAccount(mono.id);

        expect(mono.balance, equals(DecimalUtils.parse('150000.00')));
        expect(txs.length, equals(initialCount + 1));
        expect(txs.first.type, equals(TransactionType.balanceAdjustment));
        expect(txs.first.signedDelta, equals(Decimal.parse('7500.00')));
        expect(txs.first.note, equals('Year-end reconciliation'));
        expect(find.text('150 000.00 UAH'), findsOneWidget);
      },
    );

    testWidgets(
      'system back pops AccountDetailsScreen to AccountsScreen and returns from non-zero tabs to Dashboard',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = _createContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(390, 844)),
        );
        await tester.pumpAndSettle();

        // Switch to Accounts tab (index 1).
        await tester.tap(find.byIcon(Icons.credit_card_outlined));
        await tester.pumpAndSettle();
        expect(container.read(homeTabProvider), equals(1));

        // Open AccountDetailsScreen for Monobank Black.
        await tester.tap(find.text('Monobank Black'));
        await tester.pumpAndSettle();
        expect(find.byType(AccountDetailsScreen), findsOneWidget);

        // Press system back: pops AccountDetailsScreen back to AccountsScreen.
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(AccountDetailsScreen), findsNothing);
        expect(container.read(homeTabProvider), equals(1));

        // Press system back again on Accounts tab: switches back to Dashboard (0).
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(container.read(homeTabProvider), equals(0));
      },
    );
  });
}
