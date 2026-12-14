import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlasne/core/theme/theme.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/widgets/widgets.dart';
import 'package:vlasne/l10n/app_localizations.dart';

Widget _wrapWithApp({
  required Widget child,
  ThemeData? theme,
  Locale locale = const Locale('en'),
}) {
  return MaterialApp(
    theme: theme ?? AppTheme.light(),
    darkTheme: AppTheme.dark(),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );
}

void main() {
  group('AppTheme and VlasneColors', () {
    test('light and dark themes enable Material 3 and attach VlasneColors', () {
      final lightTheme = AppTheme.light();
      final darkTheme = AppTheme.dark();

      expect(lightTheme.useMaterial3, isTrue);
      expect(darkTheme.useMaterial3, isTrue);

      final lightColors = lightTheme.extension<VlasneColors>();
      final darkColors = darkTheme.extension<VlasneColors>();
      expect(lightColors, equals(VlasneColors.light));
      expect(darkColors, equals(VlasneColors.dark));

      // Verify copyWith and lerp behavior.
      final lerped = lightColors!.lerp(darkColors, 0.5);
      expect(lerped, isA<VlasneColors>());
      final copied = lightColors.copyWith(income: const Color(0xFF123456));
      expect(copied.income, equals(const Color(0xFF123456)));
    });

    test('themeModeProvider defaults to ThemeMode.system and updates state', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(themeModeProvider), equals(ThemeMode.system));
      container.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);
      expect(container.read(themeModeProvider), equals(ThemeMode.dark));
    });
  });

  group('AdaptiveTwoColumnRow', () {
    testWidgets('renders Row at width 900 and Column at width 400', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1000, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const first = SizedBox(key: Key('first'), height: 40);
      const second = SizedBox(key: Key('second'), height: 40);

      await tester.pumpWidget(
        _wrapWithApp(
          child: const Scaffold(
            body: Center(
              child: SizedBox(
                width: 900,
                child: AdaptiveTwoColumnRow(first: first, second: second),
              ),
            ),
          ),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(AdaptiveTwoColumnRow),
          matching: find.byType(Row),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(AdaptiveTwoColumnRow),
          matching: find.byType(Column),
        ),
        findsNothing,
      );

      await tester.pumpWidget(
        _wrapWithApp(
          child: const Scaffold(
            body: Center(
              child: SizedBox(
                width: 400,
                child: AdaptiveTwoColumnRow(first: first, second: second),
              ),
            ),
          ),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(AdaptiveTwoColumnRow),
          matching: find.byType(Column),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(AdaptiveTwoColumnRow),
          matching: find.byType(Row),
        ),
        findsNothing,
      );
    });
  });

  group('VlasneScaffold', () {
    const destinations = <VlasneNavDestination>[
      VlasneNavDestination(icon: Icon(Icons.dashboard), label: 'Dashboard'),
      VlasneNavDestination(icon: Icon(Icons.account_balance), label: 'Accounts'),
    ];

    testWidgets('renders NavigationRail at width 1000 and constrains content to 1200', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _wrapWithApp(
          child: MediaQuery(
            data: const MediaQueryData(size: Size(1000, 800)),
            child: VlasneScaffold(
              destinations: destinations,
              selectedIndex: 0,
              onDestinationSelected: (_) {},
              slivers: const <Widget>[
                SliverToBoxAdapter(
                  child: SizedBox(key: Key('content'), height: 100),
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);

      final constrainedBox = tester.widget<ConstrainedBox>(
        find.ancestor(
          of: find.byType(CustomScrollView),
          matching: find.byWidgetPredicate(
            (w) =>
                w is ConstrainedBox &&
                w.constraints.maxWidth == VlasneBreakpoints.maxContentWidth,
          ),
        ),
      );
      expect(
        constrainedBox.constraints.maxWidth,
        equals(VlasneBreakpoints.maxContentWidth),
      );
    });

    testWidgets('renders NavigationBar at width 390', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithApp(
          child: MediaQuery(
            data: const MediaQueryData(size: Size(390, 844)),
            child: VlasneScaffold(
              destinations: destinations,
              selectedIndex: 1,
              onDestinationSelected: (_) {},
              slivers: const <Widget>[
                SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
    });
  });

  group('SyncStatusBanner', () {
    testWidgets('shows localized offline Read-Only banner in Ukrainian and English', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithApp(
          locale: const Locale('uk'),
          child: const Scaffold(
            body: SyncStatusBanner(state: SyncBannerState.offlineReadOnly),
          ),
        ),
      );
      expect(
        find.text(
          'Офлайн-режим: лише перегляд. Підключіться до інтернету для внесення змін.',
        ),
        findsOneWidget,
      );

      await tester.pumpWidget(
        _wrapWithApp(
          locale: const Locale('en'),
          child: const Scaffold(
            body: SyncStatusBanner(state: SyncBannerState.offlineReadOnly),
          ),
        ),
      );
      expect(
        find.text(
          'Offline mode: read-only access. Connect to the internet to make changes.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('shows session hijacked banner and triggers onReconnect', (
      WidgetTester tester,
    ) async {
      var reconnected = false;

      await tester.pumpWidget(
        _wrapWithApp(
          locale: const Locale('en'),
          child: Scaffold(
            body: SyncStatusBanner(
              state: SyncBannerState.sessionHijacked,
              onReconnect: () => reconnected = true,
            ),
          ),
        ),
      );

      expect(
        find.text(
          'Active session was taken over by another device. This session is disconnected.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Reconnect'));
      await tester.pump();
      expect(reconnected, isTrue);
    });
  });

  group('MoneyAmountText and VlasneSectionCard', () {
    testWidgets('renders primary and equivalent amounts with tabularFigures', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithApp(
          child: Scaffold(
            body: VlasneSectionCard(
              title: 'Balance',
              child: MoneyAmountText(
                amount: DecimalUtils.parse('1200.50'),
                currencyCode: 'USD',
                equivalentAmount: DecimalUtils.parse('49820.75'),
                equivalentCurrency: 'UAH',
                tone: MoneyTone.income,
                showSign: true,
              ),
            ),
          ),
        ),
      );

      final primaryFinder = find.text('+1 200.50 USD');
      final secondaryFinder = find.text('≈ 49 820.75 UAH');

      expect(find.text('Balance'), findsOneWidget);
      expect(primaryFinder, findsOneWidget);
      expect(secondaryFinder, findsOneWidget);

      final primaryText = tester.widget<Text>(primaryFinder);
      final secondaryText = tester.widget<Text>(secondaryFinder);

      expect(
        primaryText.style?.fontFeatures,
        contains(const FontFeature.tabularFigures()),
      );
      expect(
        primaryText.style?.color,
        equals(VlasneColors.light.income),
      );
      expect(
        secondaryText.style?.fontFeatures,
        contains(const FontFeature.tabularFigures()),
      );
    });
  });

  group('showAdaptiveFormModal', () {
    testWidgets('opens keyboard-safe modal with isolated FocusTraversalGroup', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithApp(
          child: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return FilledButton(
                  onPressed: () {
                    showAdaptiveFormModal<void>(
                      context: context,
                      title: 'Add Account',
                      builder: (_) => const TextField(),
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Add Account'), findsOneWidget);
      expect(find.byType(FocusTraversalGroup), findsWidgets);
      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
      expect(find.text('Add Account'), findsNothing);
    });
  });
}
