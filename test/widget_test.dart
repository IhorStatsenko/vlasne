import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'package:vlasne/app.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/core/models/user_settings_model.dart';
import 'package:vlasne/core/providers/database_provider.dart';
import 'package:vlasne/core/providers/user_settings_provider.dart';
import 'package:vlasne/features/auth_drive/models/drive_sync_models.dart';
import 'package:vlasne/features/auth_drive/providers/auth_drive_providers.dart';
import 'package:vlasne/features/fx_rates/providers/fx_rates_providers.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/providers/sync_providers.dart';

http.Client _mockFxClient() => MockClient((_) async {
  return http.Response(
    jsonEncode([
      {'cc': 'USD', 'rate': 41.50},
      {'cc': 'EUR', 'rate': 44.85},
    ]),
    200,
  );
});

class _FakeAuthController extends GoogleAuthController {
  _FakeAuthController(this._initialState);
  final GoogleAuthState _initialState;

  @override
  GoogleAuthState build() => _initialState;
}

class _FakeSyncController extends SyncController {
  _FakeSyncController(this._initialState);
  final SyncState _initialState;

  @override
  SyncState build() => _initialState;

  @override
  Future<void> checkRemoteSession() async {}
}

void main() {
  testWidgets(
    'VlasneApp loads persisted Ukrainian locale and switches reactively to English',
    (WidgetTester tester) async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          fxHttpClientProvider.overrideWithValue(_mockFxClient()),
          googleAuthControllerProvider.overrideWith(
            () => _FakeAuthController(
              const GoogleAuthState(
                status: GoogleAuthStatus.authenticated,
                email: 'qa@example.com',
                accessToken: 'fake-token',
              ),
            ),
          ),
          syncControllerProvider.overrideWith(
            () => _FakeSyncController(
              const SyncState(
                status: SyncStatus.synced,
                isOnline: true,
                isInitialized: true,
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const VlasneApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Власне'), findsOneWidget);
      expect(find.text('Дашборд'), findsOneWidget);

      await container
          .read(userSettingsProvider.notifier)
          .updateLocale(AppLocale.en);
      await tester.pumpAndSettle();

      expect(find.text('Vlasne'), findsOneWidget);
      expect(find.text('Dashboard'), findsOneWidget);
    },
  );

  testWidgets(
    'VlasneApp renders blank scaffold with no data leak while DB locale is loading',
    (WidgetTester tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('de', 'DE')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          fxHttpClientProvider.overrideWithValue(_mockFxClient()),
          googleAuthControllerProvider.overrideWith(
            () => _FakeAuthController(const GoogleAuthState.unauthenticated()),
          ),
          syncControllerProvider.overrideWith(
            () => _FakeSyncController(
              const SyncState(
                status: SyncStatus.idle,
                isOnline: true,
                isInitialized: true,
              ),
            ),
          ),
          userSettingsProvider.overrideWithBuild(
            (ref, notifier) => const Stream<UserSettingsModel>.empty(),
          ),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const VlasneApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('auth_gate_initializing')),
        findsOneWidget,
      );
      expect(find.text('Dashboard'), findsNothing);
      expect(find.text('Дашборд'), findsNothing);
    },
  );
}
