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
import 'package:vlasne/core/providers/user_settings_provider.dart';
import 'package:vlasne/core/theme/app_theme.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/widgets/widgets.dart';
import 'package:vlasne/features/accounts/data/accounts_repository.dart';
import 'package:vlasne/features/accounts/presentation/account_details_screen.dart';
import 'package:vlasne/features/accounts/presentation/accounts_providers.dart';
import 'package:vlasne/features/auth_drive/models/drive_sync_models.dart';
import 'package:vlasne/features/auth_drive/providers/auth_drive_providers.dart';
import 'package:vlasne/features/auth_gate/presentation/first_account_prompt_modal.dart';
import 'package:vlasne/features/auth_gate/presentation/privacy_policy_modal.dart';
import 'package:vlasne/features/fx_rates/providers/fx_rates_providers.dart';
import 'package:vlasne/features/home/presentation/home_shell.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/providers/sync_providers.dart';
import 'package:vlasne/features/transactions/data/transactions_repository.dart';
import 'package:vlasne/features/transactions/providers/transactions_providers.dart';
import 'package:vlasne/l10n/app_localizations.dart';

const String _monoId = '11111111-1111-4111-8111-111111111101';
const String _wiseId = '11111111-1111-4111-8111-111111111102';

class _FakeAuthController extends GoogleAuthController {
  _FakeAuthController(this._initialState);
  final GoogleAuthState _initialState;
  int signOutCalls = 0;

  @override
  GoogleAuthState build() => _initialState;

  @override
  Future<void> signOut() async {
    signOutCalls += 1;
    state = const GoogleAuthState.unauthenticated();
  }
}

class _FakeSyncController extends SyncController {
  _FakeSyncController(this._initialState);
  final SyncState _initialState;
  int schedulePushCalls = 0;

  @override
  SyncState build() => _initialState;

  @override
  void ensureWritable() {
    if (state.isReadOnly) {
      throw SyncWriteBlockedException(
        !state.isOnline ? SyncStatus.offlineReadOnly : state.status,
      );
    }
  }

  @override
  Future<void> ensureWritableAsync() async {
    ensureWritable();
  }

  @override
  Future<void> checkRemoteSession() async {}

  @override
  bool schedulePush() {
    if (state.isReadOnly) return false;
    schedulePushCalls += 1;
    return true;
  }

  @override
  void completeFirstTimeSetup() {
    state = state.copyWith(isFirstTimeSetup: false);
  }
}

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

Future<ProviderContainer> _createSeededContainer({
  bool seedAccounts = true,
  SyncState syncState = const SyncState(status: SyncStatus.synced, isOnline: true),
  GoogleAuthState authState = const GoogleAuthState(
    status: GoogleAuthStatus.authenticated,
    email: 'user@example.com',
    accessToken: 'fake-token',
  ),
}) async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  final accountsRepo = AccountsRepository(db);
  final txRepo = TransactionsRepository(db, accountsRepo);

  await db.ensureDefaultUserSettings();
  await db.customStatement(
    "UPDATE user_settings SET base_currency = 'USD', locale = 'en', fx_rate_source = 'nbu' WHERE id = 'default'",
  );

  if (seedAccounts) {
    await accountsRepo.createAccount(
      id: _monoId,
      name: 'Monobank Black',
      accountType: AccountType.debitCard,
      currencyCode: 'UAH',
      balance: DecimalUtils.parse('142500.00'),
      includeInNetWorth: true,
      sortOrder: 0,
    );
    await accountsRepo.createAccount(
      id: _wiseId,
      name: 'Wise USD',
      accountType: AccountType.bankAccount,
      currencyCode: 'USD',
      balance: DecimalUtils.parse('12450.00'),
      includeInNetWorth: true,
      sortOrder: 1,
    );
    await txRepo.createTransaction(
      accountId: _monoId,
      type: TransactionType.expense,
      amount: DecimalUtils.parse('650.00'),
      fxRateSnapshot: Decimal.one,
      baseCurrencyCode: 'USD',
      categoryKey: 'utilities',
      note: 'Kyivstar Fiber',
    );
    // Keep Monobank Black balance at exact 142500.00 after seed transaction.
    await db.transaction(() async {
      await accountsRepo.setBalance(_monoId, DecimalUtils.parse('142500.00'));
    });
  }

  final syncController = _FakeSyncController(syncState);
  final authController = _FakeAuthController(authState);

  final container = ProviderContainer(
    overrides: [
      appDatabaseProvider.overrideWithValue(db),
      fxHttpClientProvider.overrideWithValue(_createMockFxClient()),
      googleAuthControllerProvider.overrideWith(() => authController),
      syncControllerProvider.overrideWith(() => syncController),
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
      'switches persisted base currency and FX source, uses 67/33 and 50/50 desktop grid, donut chart, and unified 18px headers',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer(
          authState: const GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            displayName: 'Olena Koval',
            email: 'olena@example.com',
            accessToken: 'fake-token',
          ),
        );

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        expect(find.byType(NavigationRail), findsOneWidget);
        expect(find.byType(VlasneLogo), findsOneWidget);
        expect(find.byIcon(Icons.contrast_rounded), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('profile_avatar_button')),
          findsOneWidget,
        );
        expect(find.text('Overview'), findsNWidgets(2));
        expect(
          find.text('Consolidated capital and cash flow'),
          findsOneWidget,
        );
        final dashboardHeaderFinder = find.byType(SliverPersistentHeader);
        expect(dashboardHeaderFinder, findsOneWidget);
        expect(
          tester.widget<SliverPersistentHeader>(dashboardHeaderFinder).pinned,
          isTrue,
        );

        // Unified card header typography on desktop (>= 768px): 18px Red Hat Text w600.
        for (final header in <String>[
          'Net Worth',
          'Currency Rates',
          'Capital Structure',
          'Upcoming Cash Flow',
          'Recent Operations',
        ]) {
          final textWidget = tester.widget<Text>(find.text(header));
          expect(textWidget.style?.fontSize, equals(18));
          expect(textWidget.style?.fontWeight, equals(FontWeight.w600));
          expect(textWidget.style?.fontFamily, equals('Red Hat Text'));
        }

        // Row 1 ratio: Net Worth (~67%, flex: 2) / Currency Rates (~33%, flex: 1).
        final heroRect = tester.getRect(
          find.byKey(const ValueKey<String>('dashboard_hero_card')),
        );
        final ratesRect = tester.getRect(
          find.byKey(const ValueKey<String>('dashboard_rates_card')),
        );
        expect(heroRect.width, greaterThan(ratesRect.width * 1.8));
        expect(heroRect.top, equals(ratesRect.top));

        // Row 2: 50/50 with Capital Structure left and Cash Flow stacked above Recent Operations right.
        final capitalRect = tester.getRect(
          find.byKey(const ValueKey<String>('dashboard_capital_card')),
        );
        final upcomingRect = tester.getRect(
          find.byKey(const ValueKey<String>('dashboard_upcoming_card')),
        );
        final recentRect = tester.getRect(
          find.byKey(const ValueKey<String>('dashboard_recent_card')),
        );
        expect((capitalRect.width - upcomingRect.width).abs(), lessThan(2));
        expect(recentRect.top, greaterThan(upcomingRect.top));
        expect(upcomingRect.left, greaterThan(capitalRect.right));

        // Donut chart present, no LinearProgressIndicator, Loans separated below Divider.
        expect(
          find.byKey(const ValueKey<String>('capital_donut_chart')),
          findsOneWidget,
        );
        expect(find.text('5 categories'), findsOneWidget);
        expect(find.byType(LinearProgressIndicator), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('capital_loans_row')),
          findsOneWidget,
        );

        // Net Worth hero card row order: title + currency switcher -> amount -> filter badge.
        final netWorthTitleTop = tester.getTopLeft(find.text('Net Worth')).dy;
        final switcherTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('currency_switcher_UAH')),
            )
            .dy;
        final filterTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('dashboard_filter_button')),
            )
            .dy;
        expect((netWorthTitleTop - switcherTop).abs(), lessThan(24));
        expect(filterTop, greaterThan(netWorthTitleTop));

        expect(container.read(baseCurrencyProvider), equals(BaseCurrency.usd));

        // Switch base currency USD -> UAH (persists to Drift user_settings).
        await tester.tap(
          find.byKey(const ValueKey<String>('currency_switcher_UAH')),
        );
        await tester.pumpAndSettle();
        expect(container.read(baseCurrencyProvider), equals(BaseCurrency.uah));

        // Switch FX source from NBU (Official) to Monobank (Buy / Sell) via dropdown.
        expect(find.text('Official'), findsNWidgets(2));
        expect(find.byType(ChoiceChip), findsNothing);
        await tester.tap(
          find.byKey(const ValueKey<String>('fx_source_dropdown')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey<String>('fx_source_monobank')),
        );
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
      'stacks cards vertically on mobile (< 768) with unified 15px headers and Currency Rates at bottom',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(390, 844)),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('vlasne_floating_nav_bar')),
          findsOneWidget,
        );
        expect(find.byIcon(Icons.contrast_rounded), findsNothing);
        expect(find.byType(VlasneLogo), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('dashboard_desktop_row_1')),
          findsNothing,
        );

        // Unified card header typography on mobile (< 768px): 15px Red Hat Text w600.
        for (final header in <String>[
          'Net Worth',
          'Currency Rates',
          'Capital Structure',
          'Upcoming Cash Flow',
          'Recent Operations',
        ]) {
          final textWidget = tester.widget<Text>(find.text(header));
          expect(textWidget.style?.fontSize, equals(15));
          expect(textWidget.style?.fontWeight, equals(FontWeight.w600));
          expect(textWidget.style?.fontFamily, equals('Red Hat Text'));
        }

        final heroTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('dashboard_hero_card')),
            )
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

    testWidgets(
      'uses 2-column dashboard grid at 768px and 1024px without FX rate overflow',
      (WidgetTester tester) async {
        for (final size in <Size>[
          const Size(768, 1024),
          const Size(1024, 900),
        ]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;

          final container = await _createSeededContainer();

          await tester.pumpWidget(
            _wrapHome(container: container, size: size),
          );
          await tester.pumpAndSettle();

          expect(
            find.byKey(const ValueKey<String>('dashboard_desktop_row_1')),
            findsOneWidget,
          );
          expect(
            find.byKey(const ValueKey<String>('dashboard_desktop_row_2')),
            findsOneWidget,
          );

          // Open FX source dropdown and switch to Monobank (wider buy/sell values).
          await tester.tap(
            find.byKey(const ValueKey<String>('fx_source_dropdown')),
          );
          await tester.pumpAndSettle();
          await tester.tap(
            find.byKey(const ValueKey<String>('fx_source_monobank')),
          );
          await tester.pumpAndSettle();

          expect(find.text('41.40 / 41.90'), findsOneWidget);
          expect(find.text('44.75 / 45.35'), findsOneWidget);
          expect(tester.takeException(), isNull);
        }

        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      },
    );

    testWidgets(
      'profile popover opens next to rail on desktop and handles Privacy Policy and Sign out',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer(
          authState: const GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            displayName: 'Olena Koval',
            email: 'olena@example.com',
            accessToken: 'fake-token',
          ),
        );
        final authController =
            container.read(googleAuthControllerProvider.notifier)
                as _FakeAuthController;

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        // Switch to Accounts tab so we can verify Sign out resets tab to 0.
        container.read(homeTabProvider.notifier).selectTab(1);
        await tester.pumpAndSettle();

        final avatarFinder = find.byKey(
          const ValueKey<String>('profile_avatar_button'),
        );
        expect(avatarFinder, findsOneWidget);
        expect(find.text('O'), findsOneWidget);

        await tester.tap(avatarFinder);
        await tester.pumpAndSettle();

        final popoverFinder = find.byKey(
          const ValueKey<String>('profile_popover_card'),
        );
        expect(popoverFinder, findsOneWidget);
        expect(find.text('Olena Koval'), findsOneWidget);
        expect(find.text('olena@example.com'), findsOneWidget);
        expect(find.text('Sign out'), findsOneWidget);
        expect(find.text('Privacy Policy'), findsOneWidget);
        expect(find.textContaining('Switch account'), findsNothing);
        expect(find.textContaining('Terms'), findsNothing);

        // Anchored to the right of the desktop NavigationRail avatar.
        final avatarRect = tester.getRect(avatarFinder);
        final popoverRect = tester.getRect(popoverFinder);
        expect(popoverRect.left, greaterThanOrEqualTo(avatarRect.right));

        // Privacy Policy link opens the existing PrivacyPolicyModal.
        await tester.tap(
          find.byKey(const ValueKey<String>('profile_popover_privacy_policy')),
        );
        await tester.pumpAndSettle();
        expect(find.byType(PrivacyPolicyModal), findsOneWidget);
        await tester.tap(
          find.byKey(const ValueKey<String>('privacy_policy_got_it_button')),
        );
        await tester.pumpAndSettle();
        expect(find.byType(PrivacyPolicyModal), findsNothing);

        // Re-open popover and tap Sign out -> resets tab to 0 and calls signOut().
        await tester.tap(avatarFinder);
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey<String>('profile_popover_sign_out')),
        );
        await tester.pumpAndSettle();

        expect(container.read(homeTabProvider), equals(0));
        expect(authController.signOutCalls, equals(1));
      },
    );
  });

  group('AccountsScreen, AccountDetailsScreen, Transfers & Balance Adjustment', () {
    testWidgets(
      'displays dual currency amounts from Drift and navigates to AccountDetailsScreen',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Accounts'));
        await tester.pumpAndSettle();

        expect(find.text('Monobank Black'), findsOneWidget);
        expect(find.text('142 500.00 UAH'), findsOneWidget);
        expect(find.text('≈ 3 433.73 USD'), findsOneWidget);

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
      'multicurrency transfer updates both Drift balances with Decimal and schedules push',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer();
        final syncController =
            container.read(syncControllerProvider.notifier)
                as _FakeSyncController;

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Accounts'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Wise USD'));
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey<String>('details_transfer_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Multicurrency Transfer'), findsOneWidget);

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

        expect(
          find.byKey(const ValueKey<String>('transfer_effective_rate_pill')),
          findsOneWidget,
        );
        expect(find.text('1 USD = 42.0000 UAH'), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey<String>('transfer_save_button')),
        );
        await tester.pumpAndSettle();

        final accountsRepo = container.read(accountsRepositoryProvider);
        final wise = (await accountsRepo.getAccountById(_wiseId))!;
        final mono = (await accountsRepo.getAccountById(_monoId))!;

        expect(wise.balance, equals(DecimalUtils.parse('12350.00')));
        expect(mono.balance, equals(DecimalUtils.parse('146700.00')));
        expect(syncController.schedulePushCalls, greaterThanOrEqualTo(1));
        expect(find.text('12 350.00 USD'), findsOneWidget);
      },
    );

    testWidgets(
      'balance adjustment persists a balanceAdjustment row in Drift',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Accounts'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Monobank Black'));
        await tester.pumpAndSettle();

        final txRepo = container.read(transactionsRepositoryProvider);
        final initialCount = (await txRepo.listTransactionsByAccount(_monoId))
            .length;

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

        expect(find.text('+7 500.00 UAH'), findsWidgets);

        await tester.tap(
          find.byKey(const ValueKey<String>('operation_save_button')),
        );
        await tester.pumpAndSettle();

        final mono = (await container
            .read(accountsRepositoryProvider)
            .getAccountById(_monoId))!;
        final txs = await txRepo.listTransactionsByAccount(_monoId);

        expect(mono.balance, equals(DecimalUtils.parse('150000.00')));
        expect(txs.length, equals(initialCount + 1));
        expect(txs.first.type, equals(TransactionType.balanceAdjustment));
        expect(txs.first.signedDelta, equals(Decimal.parse('7500.00')));
        expect(txs.first.note, equals('Year-end reconciliation'));
        expect(find.text('150 000.00 UAH'), findsOneWidget);
      },
    );

    testWidgets(
      'blocks account creation when sync session is offline_readonly',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer(
          syncState: const SyncState(
            status: SyncStatus.offlineReadOnly,
            isOnline: false,
          ),
        );

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Accounts'));
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey<String>('accounts_add_button')),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey<String>('account_name_field')),
          'Blocked Account',
        );
        await tester.tap(
          find.byKey(const ValueKey<String>('account_save_button')),
        );
        await tester.pumpAndSettle();

        expect(
          find.textContaining('Changes are disabled in offline read-only mode'),
          findsOneWidget,
        );
        final accounts = await container
            .read(accountsRepositoryProvider)
            .listAccounts();
        expect(accounts.any((a) => a.name == 'Blocked Account'), isFalse);
      },
    );

    testWidgets(
      'system back pops AccountDetailsScreen to AccountsScreen and returns to Dashboard',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer();

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(390, 844)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byIcon(Icons.credit_card_outlined));
        await tester.pumpAndSettle();
        expect(container.read(homeTabProvider), equals(1));

        await tester.tap(find.text('Monobank Black'));
        await tester.pumpAndSettle();
        expect(find.byType(AccountDetailsScreen), findsOneWidget);

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(AccountDetailsScreen), findsNothing);
        expect(container.read(homeTabProvider), equals(1));

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(container.read(homeTabProvider), equals(0));
      },
    );
  });

  group('SettingsScreen & FirstAccountPromptModal', () {
    testWidgets(
      'SettingsScreen persists language, base currency, FX source, and showWelcomeModal',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer();
        final syncController =
            container.read(syncControllerProvider.notifier)
                as _FakeSyncController;

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('settings_preferences_card')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('settings_sync_card')),
          findsOneWidget,
        );

        await tester.tap(find.text('EUR'));
        await tester.pumpAndSettle();
        expect(container.read(baseCurrencyProvider), equals(BaseCurrency.eur));

        await tester.tap(
          find.byKey(const ValueKey<String>('settings_fx_source_privatbank')),
        );
        await tester.pumpAndSettle();
        expect(
          container.read(fxRateSourceProvider),
          equals(FxRateSource.privatbank),
        );

        expect(container.read(showWelcomeModalProvider), isTrue);
        final pushesBefore = syncController.schedulePushCalls;
        await tester.tap(
          find.byKey(const ValueKey<String>('settings_show_welcome_modal_switch')),
        );
        await tester.pumpAndSettle();
        expect(container.read(showWelcomeModalProvider), isFalse);
        expect(syncController.schedulePushCalls, greaterThan(pushesBefore));

        await tester.tap(find.text('Українська'));
        await tester.pumpAndSettle();
        expect(container.read(appLocaleProvider), equals(AppLocale.uk));
      },
    );

    testWidgets(
      'FirstAccountPromptModal renders over DashboardScreen on first-time setup and dismisses cleanly',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = await _createSeededContainer(
          seedAccounts: false,
          syncState: const SyncState(
            status: SyncStatus.synced,
            isOnline: true,
            isInitialized: true,
            isFirstTimeSetup: true,
          ),
        );

        await tester.pumpWidget(
          _wrapHome(container: container, size: const Size(1280, 900)),
        );
        await tester.pumpAndSettle();

        expect(find.byType(FirstAccountPromptModal), findsOneWidget);
        expect(
          find.text('Would you like to create your first account?'),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('dashboard_hero_card')),
          findsOneWidget,
        );

        await tester.tap(
          find.byKey(const ValueKey<String>('first_account_prompt_dismiss_button')),
        );
        await tester.pumpAndSettle();

        expect(find.byType(FirstAccountPromptModal), findsNothing);
        expect(
          find.byKey(const ValueKey<String>('dashboard_hero_card')),
          findsOneWidget,
        );
      },
    );
  });
}
