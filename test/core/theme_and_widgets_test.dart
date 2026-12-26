import 'package:flutter/gestures.dart';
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
      expect(
        lightTheme.tooltipTheme.waitDuration,
        equals(const Duration(seconds: 1)),
      );
      expect(
        darkTheme.tooltipTheme.waitDuration,
        equals(const Duration(seconds: 1)),
      );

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

    testWidgets('renders NavigationRail at width 1600, full-width CustomScrollView, and 1200px centered content', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _wrapWithApp(
          child: MediaQuery(
            data: const MediaQueryData(size: Size(1600, 900)),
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

      final railWidth = tester.getSize(find.byType(NavigationRail)).width;
      final scrollWidth = tester.getSize(find.byType(CustomScrollView)).width;
      final contentWidth = tester.getSize(find.byKey(const Key('content'))).width;

      // CustomScrollView spans the full remaining viewport width (1600 - rail - 1px divider).
      expect(scrollWidth, equals(1600 - railWidth - 1));
      expect(scrollWidth, greaterThan(VlasneBreakpoints.maxContentWidth));
      // Inner content stays constrained to maxWidth: 1200.
      expect(contentWidth, equals(VlasneBreakpoints.maxContentWidth));
    });

    testWidgets('renders scrollable NavigationRail without overflow at 840x360 landscape', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(840, 360);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const fiveDestinations = <VlasneNavDestination>[
        VlasneNavDestination(icon: Icon(Icons.dashboard), label: 'Dashboard'),
        VlasneNavDestination(icon: Icon(Icons.account_balance), label: 'Accounts'),
        VlasneNavDestination(icon: Icon(Icons.event_repeat), label: 'Planner'),
        VlasneNavDestination(icon: Icon(Icons.candlestick_chart), label: 'Assets'),
        VlasneNavDestination(icon: Icon(Icons.settings), label: 'Settings'),
      ];

      await tester.pumpWidget(
        _wrapWithApp(
          child: MediaQuery(
            data: const MediaQueryData(size: Size(840, 360)),
            child: VlasneScaffold(
              destinations: fiveDestinations,
              selectedIndex: 0,
              onDestinationSelected: (_) {},
              railLeading: const SizedBox(height: 40, width: 40),
              railTrailing: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.contrast),
              ),
              slivers: const <Widget>[
                SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders floating pill nav bar, quick action button, and bottom scroll padding at width 390', (
      WidgetTester tester,
    ) async {
      var quickActionTapped = false;

      await tester.pumpWidget(
        _wrapWithApp(
          child: MediaQuery(
            data: const MediaQueryData(
              size: Size(390, 844),
              padding: EdgeInsets.only(bottom: 24),
            ),
            child: VlasneScaffold(
              destinations: destinations,
              selectedIndex: 1,
              onDestinationSelected: (_) {},
              onQuickAction: () => quickActionTapped = true,
              quickActionTooltip: 'Quick Action',
              slivers: const <Widget>[
                SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),
        ),
      );

      expect(
        find.byKey(const ValueKey<String>('vlasne_floating_nav_bar')),
        findsOneWidget,
      );
      final quickActionFinder = find.byKey(
        const ValueKey<String>('vlasne_quick_action_button'),
      );
      expect(quickActionFinder, findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.byType(NavigationRail), findsNothing);

      final fabSize = tester.getSize(quickActionFinder);
      expect(fabSize.width, equals(56));
      expect(fabSize.height, equals(56));

      final bottomPaddingFinder = find.byWidgetPredicate(
        (Widget w) =>
            w is SliverPadding &&
            w.padding ==
                const EdgeInsets.only(
                  bottom: VlasneScaffold.mobileBottomScrollReserve + 24,
                ),
      );
      expect(bottomPaddingFinder, findsOneWidget);

      await tester.tap(quickActionFinder);
      await tester.pump();
      expect(quickActionTapped, isTrue);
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

    testWidgets('clears simulated bottom system navigation viewPadding when viewInsets is zero', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(bottom: 48);
      tester.view.viewPadding = const FakeViewPadding(bottom: 48);
      tester.view.viewInsets = FakeViewPadding.zero;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);
      addTearDown(tester.view.resetViewPadding);
      addTearDown(tester.view.resetViewInsets);

      await tester.pumpWidget(
        _wrapWithApp(
          child: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return FilledButton(
                  onPressed: () {
                    showAdaptiveFormModal<void>(
                      context: context,
                      title: 'Transfer',
                      builder: (_) => Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton(
                          key: const Key('modal_save_btn'),
                          onPressed: () {},
                          child: const Text('Save'),
                        ),
                      ),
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

      final saveRect = tester.getRect(find.byKey(const Key('modal_save_btn')));
      // Save button bottom must sit above the 48dp system navigation bar.
      expect(saveRect.bottom, lessThanOrEqualTo(844 - 48));
    });
  });

  group('VlasneTooltip', () {
    testWidgets(
      'waits a fresh 1s on hover when moving from one tooltip to another and cancels on pointer down',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          _wrapWithApp(
            child: const Scaffold(
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  VlasneTooltip(
                    message: 'First tip',
                    child: SizedBox(
                      key: Key('tip_first'),
                      width: 120,
                      height: 40,
                      child: Text('First'),
                    ),
                  ),
                  SizedBox(height: 16),
                  VlasneTooltip(
                    message: 'Second tip',
                    child: SizedBox(
                      key: Key('tip_second'),
                      width: 120,
                      height: 40,
                      child: Text('Second'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        await gesture.addPointer(location: const Offset(500, 500));
        addTearDown(gesture.removePointer);

        // Enter first tooltip: hidden before 1s, visible after 1s.
        await gesture.moveTo(tester.getCenter(find.byKey(const Key('tip_first'))));
        await tester.pump(const Duration(milliseconds: 900));
        expect(find.text('First tip'), findsNothing);

        await tester.pump(const Duration(milliseconds: 150));
        expect(find.text('First tip'), findsOneWidget);

        // Move straight to second tooltip: first hides immediately and second
        // must wait a FULL fresh 1 second (no instant warmup show).
        await gesture.moveTo(
          tester.getCenter(find.byKey(const Key('tip_second'))),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('First tip'), findsNothing);
        expect(find.text('Second tip'), findsNothing);

        await tester.pump(const Duration(milliseconds: 800));
        expect(find.text('Second tip'), findsNothing);

        await tester.pump(const Duration(milliseconds: 200));
        expect(find.text('Second tip'), findsOneWidget);

        // Pointer down dismisses immediately.
        await gesture.down(tester.getCenter(find.byKey(const Key('tip_second'))));
        await tester.pump();
        expect(find.text('Second tip'), findsNothing);
        await gesture.up();
      },
    );
  });
}
