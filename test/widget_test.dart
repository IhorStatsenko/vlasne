import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:vlasne/app.dart';

void main() {
  testWidgets('VlasneApp renders English fallback locale by default', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('de', 'DE')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      const ProviderScope(
        child: VlasneApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Vlasne'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
  });

  testWidgets('VlasneApp resolves Ukrainian locale when system locale is uk', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('uk', 'UA')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      const ProviderScope(
        child: VlasneApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Власне'), findsOneWidget);
    expect(find.text('Дашборд'), findsOneWidget);
  });
}
