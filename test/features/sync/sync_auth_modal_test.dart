import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/providers/database_provider.dart';
import 'package:vlasne/core/theme/app_theme.dart';
import 'package:vlasne/core/widgets/sync_status_banner.dart';
import 'package:vlasne/features/auth_drive/models/drive_sync_models.dart';
import 'package:vlasne/features/auth_drive/providers/auth_drive_providers.dart';
import 'package:vlasne/features/home/presentation/home_shell.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/providers/sync_providers.dart';
import 'package:vlasne/l10n/app_localizations.dart';

class _FakeAuthController extends GoogleAuthController {
  _FakeAuthController(this._initialState);

  final GoogleAuthState _initialState;
  int signInCalls = 0;

  @override
  GoogleAuthState build() => _initialState;

  @override
  Future<void> signIn() async {
    signInCalls += 1;
    state = const GoogleAuthState(
      status: GoogleAuthStatus.authenticated,
      email: 'qa@example.com',
      accessToken: 'fake-token',
    );
  }
}

class _FakeSyncController extends SyncController {
  _FakeSyncController(this._initialState);

  final SyncState _initialState;
  int reconnectAndPullCalls = 0;

  @override
  SyncState build() => _initialState;

  @override
  Future<void> reconnectAndPull() async {
    reconnectAndPullCalls += 1;
    state = state.copyWith(
      status: SyncStatus.synced,
      activeDeviceId: state.deviceId ?? 'local-device',
      isOnline: true,
      clearErrorMessage: true,
    );
  }
}

Widget _wrapHome({
  required ProviderContainer container,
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
      home: const MediaQuery(
        data: MediaQueryData(size: Size(1280, 900)),
        child: HomeShell(),
      ),
    ),
  );
}

void main() {
  group('Single-action SyncAuthModal & SyncStatusBanner UX', () {
    testWidgets(
      'auto-opens login modal with single Sign in button when unauthenticated and online',
      (WidgetTester tester) async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final authController = _FakeAuthController(
          const GoogleAuthState.unauthenticated(),
        );
        final syncController = _FakeSyncController(
          const SyncState(status: SyncStatus.idle, isOnline: true),
        );
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            googleAuthControllerProvider.overrideWith(() => authController),
            syncControllerProvider.overrideWith(() => syncController),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(_wrapHome(container: container));
        await tester.pumpAndSettle();

        expect(find.text('Sign in with Google'), findsWidgets);
        expect(
          find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
          findsOneWidget,
        );
        expect(find.text('Take over session'), findsNothing);
        expect(find.text('Забрати сесію'), findsNothing);

        await tester.tap(
          find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
        );
        await tester.pumpAndSettle();

        expect(authController.signInCalls, equals(1));
        expect(
          find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'auto-opens hijacked modal with single Reconnect & update button and triggers reconnectAndPull',
      (WidgetTester tester) async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final authController = _FakeAuthController(
          const GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            email: 'qa@example.com',
            accessToken: 'fake-token',
          ),
        );
        final syncController = _FakeSyncController(
          const SyncState(
            status: SyncStatus.hijacked,
            deviceId: 'local-device',
            activeDeviceId: 'other-device',
            isOnline: true,
          ),
        );
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            googleAuthControllerProvider.overrideWith(() => authController),
            syncControllerProvider.overrideWith(() => syncController),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapHome(container: container, locale: const Locale('uk')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Ви увійшли на іншому пристрої'), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
            matching: find.text('Підключитися та оновити дані'),
          ),
          findsOneWidget,
        );
        expect(find.text('Забрати сесію'), findsNothing);

        await tester.tap(
          find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
        );
        await tester.pumpAndSettle();

        expect(syncController.reconnectAndPullCalls, equals(1));
        expect(
          find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'does NOT show login modal when offlineReadOnly (allows viewing cached data)',
      (WidgetTester tester) async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        final authController = _FakeAuthController(
          const GoogleAuthState.unauthenticated(),
        );
        final syncController = _FakeSyncController(
          const SyncState(status: SyncStatus.offlineReadOnly, isOnline: false),
        );
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            googleAuthControllerProvider.overrideWith(() => authController),
            syncControllerProvider.overrideWith(() => syncController),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(_wrapHome(container: container));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('sync_auth_modal_primary_button')),
          findsNothing,
        );
        expect(find.text('Offline (read-only)'), findsOneWidget);
        expect(find.text('Dashboard'), findsWidgets);
      },
    );

    testWidgets(
      'SyncStatusBanner shows single primary button for hijacked state without Take over button',
      (WidgetTester tester) async {
        int pulls = 0;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            locale: const Locale('uk'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SyncStatusBanner(
                state: SyncBannerState.sessionHijacked,
                onPullFromDrive: () => pulls += 1,
              ),
            ),
          ),
        );

        expect(
          find.descendant(
            of: find.byKey(const ValueKey<String>('banner_reconnect_button')),
            matching: find.text('Підключитися та оновити дані'),
          ),
          findsOneWidget,
        );
        expect(find.text('Забрати сесію'), findsNothing);

        await tester.tap(
          find.byKey(const ValueKey<String>('banner_reconnect_button')),
        );
        await tester.pump();

        expect(pulls, equals(1));
      },
    );
  });
}
