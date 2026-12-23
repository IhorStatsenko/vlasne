import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/core/models/user_settings_model.dart';
import 'package:vlasne/core/providers/database_provider.dart';
import 'package:vlasne/core/providers/user_settings_provider.dart';
import 'package:vlasne/core/theme/app_theme.dart';
import 'package:vlasne/core/widgets/sync_status_banner.dart';
import 'package:vlasne/features/accounts/presentation/account_form_modal.dart';
import 'package:vlasne/features/auth_drive/models/drive_sync_models.dart';
import 'package:vlasne/features/auth_drive/providers/auth_drive_providers.dart';
import 'package:vlasne/features/auth_drive/services/google_drive_client.dart';
import 'package:vlasne/features/auth_gate/presentation/auth_gate.dart';
import 'package:vlasne/features/auth_gate/presentation/first_account_prompt_modal.dart';
import 'package:vlasne/features/auth_gate/presentation/login_modal.dart';
import 'package:vlasne/features/auth_gate/presentation/privacy_policy_modal.dart';
import 'package:vlasne/features/auth_gate/presentation/welcome_modal.dart';
import 'package:vlasne/features/home/presentation/home_shell.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/providers/sync_providers.dart';
import 'package:vlasne/features/sync/services/checksum_helper.dart';
import 'package:vlasne/l10n/app_localizations.dart';

class _FakeAuthController extends GoogleAuthController {
  _FakeAuthController(this._initialState);

  final GoogleAuthState _initialState;
  int signInCalls = 0;
  int signOutCalls = 0;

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

  @override
  Future<void> signOut() async {
    signOutCalls += 1;
    state = const GoogleAuthState.unauthenticated();
  }
}

class _FakeSyncController extends SyncController {
  _FakeSyncController(this._initialState);

  final SyncState _initialState;
  int signInAndSyncCalls = 0;
  int recheckCalls = 0;
  int checkRemoteSessionCalls = 0;

  @override
  SyncState build() => _initialState;

  @override
  Future<void> signInAndSync() async {
    signInAndSyncCalls += 1;
    if (!state.isOnline) {
      return;
    }
    await ref.read(googleAuthControllerProvider.notifier).signIn();
    state = state.copyWith(
      status: SyncStatus.synced,
      isOnline: true,
      isInitialized: true,
      wasHijacked: false,
      activeDeviceId: state.deviceId ?? 'local-device',
      clearErrorMessage: true,
    );
  }

  @override
  Future<bool> recheckConnectivity() async {
    recheckCalls += 1;
    return state.isOnline;
  }

  @override
  Future<void> checkRemoteSession() async {
    checkRemoteSessionCalls += 1;
  }

  void emitState(SyncState next) {
    state = next;
  }

  @override
  void completeFirstTimeSetup() {
    state = state.copyWith(isFirstTimeSetup: false);
  }
}

Widget _wrapAuthGate({
  required ProviderContainer container,
  Locale locale = const Locale('en'),
  Widget? authenticatedChild,
  Future<void> Function(Uri uri)? onOpenSignupUrl,
  VoidCallback? onExitApp,
}) {
  return UncontrolledProviderScope(
    container: container,
    child: Consumer(
      builder: (BuildContext context, WidgetRef ref, Widget? _) {
        final settings = ref.watch(userSettingsProvider).value;
        final activeLocale = settings == null
            ? locale
            : Locale(settings.locale.languageCode);
        return MaterialApp(
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          locale: activeLocale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: const MediaQueryData(size: Size(1280, 900)),
            child: AuthGate(
              onOpenSignupUrl: onOpenSignupUrl,
              onExitApp: onExitApp,
              child: authenticatedChild,
            ),
          ),
        );
      },
    ),
  );
}

Future<AppDatabase> _seedDb({
  AppLocale locale = AppLocale.en,
  bool showWelcomeModal = true,
}) async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  await db.ensureDefaultUserSettings();
  await (db.update(
    db.userSettings,
  )..where((t) => t.id.equals(AppDatabase.defaultSettingsId))).write(
    UserSettingsCompanion(
      locale: Value(locale),
      showWelcomeModal: Value(showWelcomeModal),
    ),
  );
  return db;
}

void main() {
  group('Strict AuthGate (WelcomeModal -> LoginModal)', () {
    testWidgets(
      'shows blank primary background with no financial content while initializing',
      (WidgetTester tester) async {
        final db = await _seedDb();
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            googleAuthControllerProvider.overrideWith(
              () => _FakeAuthController(const GoogleAuthState.unauthenticated()),
            ),
            syncControllerProvider.overrideWith(
              () => _FakeSyncController(
                const SyncState(
                  status: SyncStatus.idle,
                  isOnline: true,
                  isInitialized: false,
                ),
              ),
            ),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapAuthGate(
            container: container,
            authenticatedChild: const Text('SECRET_FINANCIAL_DATA'),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('auth_gate_initializing')),
          findsOneWidget,
        );
        expect(find.text('SECRET_FINANCIAL_DATA'), findsNothing);
        expect(find.byType(WelcomeModal), findsNothing);
        expect(find.byType(LoginModal), findsNothing);
      },
    );

    testWidgets(
      'WelcomeModal opens PrivacyPolicyModal, persists showWelcomeModal=false, exits on mobile, and transitions to LoginModal',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = await _seedDb(locale: AppLocale.uk, showWelcomeModal: true);
        int exitCalls = 0;
        Uri? launchedUri;

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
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
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapAuthGate(
            container: container,
            locale: const Locale('uk'),
            authenticatedChild: const Text('SECRET_FINANCIAL_DATA'),
            onOpenSignupUrl: (Uri uri) async {
              launchedUri = uri;
            },
            onExitApp: () => exitCalls += 1,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(WelcomeModal), findsOneWidget);
        expect(find.text('SECRET_FINANCIAL_DATA'), findsNothing);

        // Open Privacy Policy modal and dismiss via single "Зрозуміло" button.
        await tester.tap(
          find.byKey(const ValueKey<String>('welcome_privacy_policy_link')),
        );
        await tester.pumpAndSettle();
        expect(find.byType(PrivacyPolicyModal), findsOneWidget);
        expect(find.text('Політика конфіденційності'), findsWidgets);
        await tester.tap(
          find.byKey(const ValueKey<String>('privacy_policy_got_it_button')),
        );
        await tester.pumpAndSettle();
        expect(find.byType(PrivacyPolicyModal), findsNothing);

        // Switch language to English.
        await tester.tap(find.text('English'));
        await tester.pumpAndSettle();
        expect(find.text('Continue'), findsOneWidget);

        // Verify checkbox is positioned in the footer BELOW Continue & Exit buttons.
        final double continueTop = tester
            .getTopLeft(find.byKey(const ValueKey<String>('welcome_continue_button')))
            .dy;
        final double exitTop = tester
            .getTopLeft(find.byKey(const ValueKey<String>('welcome_exit_button')))
            .dy;
        final double checkboxTop = tester
            .getTopLeft(
              find.byKey(const ValueKey<String>('welcome_dont_show_again_checkbox')),
            )
            .dy;
        expect(exitTop, greaterThan(continueTop));
        expect(checkboxTop, greaterThan(exitTop));

        // Exit button is available on non-Web test platform.
        await tester.tap(find.byKey(const ValueKey<String>('welcome_exit_button')));
        await tester.pump();
        expect(exitCalls, equals(1));

        // Check "Don't show on startup" and tap Continue.
        await tester.tap(
          find.byKey(const ValueKey<String>('welcome_dont_show_again_checkbox')),
        );
        await tester.pump();
        await tester.tap(
          find.byKey(const ValueKey<String>('welcome_continue_button')),
        );
        await tester.pumpAndSettle();

        // Persisted locally in Drift.
        final row = await (db.select(
          db.userSettings,
        )..where((t) => t.id.equals(AppDatabase.defaultSettingsId))).getSingle();
        expect(row.showWelcomeModal, isFalse);

        // Transitioned to LoginModal WITHOUT hijack message.
        expect(find.byType(WelcomeModal), findsNothing);
        expect(find.byType(LoginModal), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('login_hijacked_notice')),
          findsNothing,
        );

        // Google signup helper link launches signup URL.
        await tester.tap(
          find.byKey(const ValueKey<String>('login_create_account_link')),
        );
        await tester.pump();
        expect(launchedUri, equals(kGoogleAccountSignupUri));
      },
    );

    testWidgets(
      'LoginModal disables Sign in button when offline and supports retry connectivity',
      (WidgetTester tester) async {
        final db = await _seedDb(locale: AppLocale.uk, showWelcomeModal: false);
        final syncController = _FakeSyncController(
          const SyncState(
            status: SyncStatus.offlineReadOnly,
            isOnline: false,
            isInitialized: true,
          ),
        );
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            googleAuthControllerProvider.overrideWith(
              () => _FakeAuthController(const GoogleAuthState.unauthenticated()),
            ),
            syncControllerProvider.overrideWith(() => syncController),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapAuthGate(
            container: container,
            locale: const Locale('uk'),
            authenticatedChild: const Text('SECRET_FINANCIAL_DATA'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(LoginModal), findsOneWidget);
        expect(find.text('SECRET_FINANCIAL_DATA'), findsNothing);
        expect(
          find.text(
            "Немає підключення до інтернету. Перевірте з'єднання, щоб увійти",
          ),
          findsOneWidget,
        );

        final FilledButton signInButton = tester.widget<FilledButton>(
          find.byKey(const ValueKey<String>('login_google_sign_in_button')),
        );
        expect(signInButton.onPressed, isNull);

        await tester.tap(
          find.byKey(const ValueKey<String>('login_recheck_connection_button')),
        );
        await tester.pump();
        expect(syncController.recheckCalls, equals(1));
      },
    );

    testWidgets(
      'unmounts authenticated shell immediately on hijack and displays exact hijack message on LoginModal',
      (WidgetTester tester) async {
        final db = await _seedDb(locale: AppLocale.uk, showWelcomeModal: true);
        final authController = _FakeAuthController(
          const GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            email: 'qa@example.com',
            accessToken: 'fake-token',
          ),
        );
        final syncController = _FakeSyncController(
          const SyncState(
            status: SyncStatus.synced,
            deviceId: 'device-1',
            activeDeviceId: 'device-1',
            isOnline: true,
            isInitialized: true,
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
          _wrapAuthGate(
            container: container,
            locale: const Locale('uk'),
            authenticatedChild: const Text('PROTECTED_DASHBOARD'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('PROTECTED_DASHBOARD'), findsOneWidget);

        // Simulate remote hijack detected on focus regain or write attempt.
        syncController.emitState(
          syncController.state.copyWith(
            status: SyncStatus.hijacked,
            wasHijacked: true,
            activeDeviceId: 'device-2',
          ),
        );
        await tester.pumpAndSettle();

        // Protected UI immediately unmounted; WelcomeModal skipped; LoginModal shows hijack notice.
        expect(find.text('PROTECTED_DASHBOARD'), findsNothing);
        expect(find.byType(WelcomeModal), findsNothing);
        expect(find.byType(LoginModal), findsOneWidget);
        expect(
          find.text(
            'Сесія активна на іншому пристрої. Для продовження виконайте вхід повторно.',
          ),
          findsOneWidget,
        );

        // Re-signing in clears hijack and restores access.
        await tester.tap(
          find.byKey(const ValueKey<String>('login_google_sign_in_button')),
        );
        await tester.pumpAndSettle();

        expect(syncController.signInAndSyncCalls, equals(1));
        expect(find.byType(LoginModal), findsNothing);
        expect(find.text('PROTECTED_DASHBOARD'), findsOneWidget);
      },
    );

    testWidgets(
      'preserves WelcomeModal checkbox state across real sign-in Drive pull and schedules push',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        const connectivityChannel = MethodChannel(
          'dev.fluttercommunity.plus/connectivity',
        );
        const connectivityStreamChannel = MethodChannel(
          'dev.fluttercommunity.plus/connectivity_status',
        );
        messenger.setMockMethodCallHandler(
          connectivityChannel,
          (MethodCall call) async => <String>['wifi'],
        );
        messenger.setMockMethodCallHandler(
          connectivityStreamChannel,
          (MethodCall call) async => null,
        );
        addTearDown(() {
          messenger.setMockMethodCallHandler(connectivityChannel, null);
          messenger.setMockMethodCallHandler(connectivityStreamChannel, null);
        });

        final db = await _seedDb(locale: AppLocale.en, showWelcomeModal: true);
        final DateTime snapshotTime = DateTime.utc(2026, 12, 23, 12, 0);
        final VlasneBackupEnvelope remoteEnvelope =
            ChecksumHelper.populateChecksum(
          VlasneBackupEnvelope(
            schemaVersion: 1,
            exportedAt: snapshotTime,
            activeDeviceId: 'other-device-uuid',
            checksum: '',
            data: VlasneBackupData(
              settings: UserSettingsModel(
                baseCurrency: BaseCurrency.uah,
                locale: AppLocale.en,
                fxRateSource: FxRateSource.nbu,
                showWelcomeModal: true,
                updatedAt: snapshotTime,
              ),
            ),
          ),
        );
        final String remoteJson = jsonEncode(remoteEnvelope.toJson());
        final fakeDriveClient = GoogleDriveClient(
          httpClient: MockClient((http.Request request) async {
            if (request.method == 'GET' && request.url.path == '/drive/v3/files') {
              return http.Response(
                jsonEncode(<String, dynamic>{
                  'files': <Map<String, dynamic>>[
                    <String, dynamic>{
                      'id': 'drive-file-1',
                      'name': GoogleDriveClient.defaultBackupFileName,
                      'version': '1',
                    },
                  ],
                }),
                200,
              );
            }
            if (request.method == 'GET' &&
                request.url.path == '/drive/v3/files/drive-file-1') {
              return http.Response(
                remoteJson,
                200,
                headers: const <String, String>{'etag': '"etag-1"'},
              );
            }
            if (request.method == 'PATCH' &&
                request.url.path == '/upload/drive/v3/files/drive-file-1') {
              return http.Response(
                jsonEncode(<String, dynamic>{
                  'id': 'drive-file-1',
                  'name': GoogleDriveClient.defaultBackupFileName,
                  'version': '2',
                }),
                200,
                headers: const <String, String>{'etag': '"etag-2"'},
              );
            }
            return http.Response('Not found', 404);
          }),
          accessTokenProvider: () async => 'fake-token',
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            googleDriveClientProvider.overrideWithValue(fakeDriveClient),
            googleAuthControllerProvider.overrideWith(
              () => _FakeAuthController(const GoogleAuthState.unauthenticated()),
            ),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await db.close();
        });

        await tester.pumpWidget(
          _wrapAuthGate(
            container: container,
            authenticatedChild: const Text('AUTHENTICATED_APP'),
          ),
        );
        await tester.runAsync(() async {
          for (int i = 0; i < 40; i++) {
            if (container.read(syncControllerProvider).isInitialized &&
                container.read(userSettingsProvider).hasValue) {
              break;
            }
            await Future<void>.delayed(const Duration(milliseconds: 25));
          }
        });
        await tester.pumpAndSettle();

        expect(
          container.read(syncControllerProvider).isInitialized,
          isTrue,
          reason: 'SyncEngine should finish initializing (status=${container.read(syncControllerProvider).status})',
        );
        expect(
          container.read(userSettingsProvider).hasValue,
          isTrue,
          reason: 'UserSettings stream should emit initial row',
        );
        expect(find.byType(WelcomeModal), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey<String>('welcome_dont_show_again_checkbox')),
        );
        await tester.pump();
        await tester.tap(
          find.byKey(const ValueKey<String>('welcome_continue_button')),
        );
        await tester.pumpAndSettle();

        expect(
          container.read(syncControllerProvider.notifier).pendingShowWelcomeModal,
          isFalse,
        );

        await tester.tap(
          find.byKey(const ValueKey<String>('login_google_sign_in_button')),
        );
        await tester.runAsync(() async {
          for (int i = 0; i < 40; i++) {
            if (container.read(syncControllerProvider).status ==
                    SyncStatus.synced &&
                container.read(syncControllerProvider).hasPendingChanges) {
              break;
            }
            await Future<void>.delayed(const Duration(milliseconds: 25));
          }
        });
        await tester.pumpAndSettle();

        expect(find.text('AUTHENTICATED_APP'), findsOneWidget);
        expect(container.read(showWelcomeModalProvider), isFalse);
        expect(
          container.read(syncControllerProvider.notifier).pendingShowWelcomeModal,
          isNull,
        );
        expect(
          container.read(syncControllerProvider).hasPendingChanges,
          isTrue,
        );
      },
    );

    testWidgets(
      'auto-dismisses open AccountFormModal on hijack and resets active tab to Dashboard (0)',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = await _seedDb(locale: AppLocale.en, showWelcomeModal: false);
        final authController = _FakeAuthController(
          const GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            email: 'qa@example.com',
            accessToken: 'fake-token',
          ),
        );
        final syncController = _FakeSyncController(
          const SyncState(
            status: SyncStatus.synced,
            deviceId: 'device-1',
            activeDeviceId: 'device-1',
            isOnline: true,
            isInitialized: true,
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
          _wrapAuthGate(
            container: container,
            authenticatedChild: Builder(
              builder: (BuildContext context) {
                return Scaffold(
                  body: Center(
                    child: FilledButton(
                      key: const ValueKey<String>('open_account_modal_btn'),
                      onPressed: () => showAccountFormModal(context),
                      child: const Text('Open Account Modal'),
                    ),
                  ),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Simulate user being on Accounts tab (index 1) with AccountFormModal open.
        container.read(homeTabProvider.notifier).selectTab(1);
        await tester.tap(
          find.byKey(const ValueKey<String>('open_account_modal_btn')),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('account_save_button')),
          findsOneWidget,
        );

        // Trigger hijack.
        syncController.emitState(
          syncController.state.copyWith(
            status: SyncStatus.hijacked,
            wasHijacked: true,
            activeDeviceId: 'device-2',
          ),
        );
        await tester.pumpAndSettle();

        // Form modal is immediately dismissed, tab reset to Dashboard (0), LoginModal shown.
        expect(
          find.byKey(const ValueKey<String>('account_save_button')),
          findsNothing,
        );
        expect(container.read(homeTabProvider), equals(0));
        expect(find.byType(LoginModal), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('login_hijacked_notice')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'signing out resets active tab to Dashboard (0)',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final db = await _seedDb(locale: AppLocale.en, showWelcomeModal: false);
        final authController = _FakeAuthController(
          const GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            email: 'qa@example.com',
            accessToken: 'fake-token',
          ),
        );
        final syncController = _FakeSyncController(
          const SyncState(
            status: SyncStatus.synced,
            isOnline: true,
            isInitialized: true,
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
          _wrapAuthGate(
            container: container,
            authenticatedChild: const Text('PROTECTED_DASHBOARD'),
          ),
        );
        await tester.pumpAndSettle();

        // Simulate user on Settings tab (index 4).
        container.read(homeTabProvider.notifier).selectTab(4);
        expect(container.read(homeTabProvider), equals(4));

        await authController.signOut();
        await tester.pumpAndSettle();

        expect(container.read(homeTabProvider), equals(0));
        expect(find.byType(LoginModal), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey<String>('login_google_sign_in_button')),
        );
        await tester.pumpAndSettle();

        expect(container.read(homeTabProvider), equals(0));
        expect(find.text('PROTECTED_DASHBOARD'), findsOneWidget);
      },
    );

    testWidgets(
      'signing out returns to WelcomeModal when showWelcomeModal=true, or LoginModal when false',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        const connectivityChannel = MethodChannel(
          'dev.fluttercommunity.plus/connectivity',
        );
        const connectivityStreamChannel = MethodChannel(
          'dev.fluttercommunity.plus/connectivity_status',
        );
        messenger.setMockMethodCallHandler(
          connectivityChannel,
          (MethodCall call) async => <String>['wifi'],
        );
        messenger.setMockMethodCallHandler(
          connectivityStreamChannel,
          (MethodCall call) async => null,
        );
        addTearDown(() {
          messenger.setMockMethodCallHandler(connectivityChannel, null);
          messenger.setMockMethodCallHandler(connectivityStreamChannel, null);
        });

        final db = await _seedDb(locale: AppLocale.en, showWelcomeModal: true);
        final authController = _FakeAuthController(
          const GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            email: 'qa@example.com',
            accessToken: 'fake-token',
          ),
        );
        final syncController = _FakeSyncController(
          const SyncState(
            status: SyncStatus.synced,
            isOnline: true,
            isInitialized: true,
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
          _wrapAuthGate(
            container: container,
            authenticatedChild: const Text('PROTECTED_DASHBOARD'),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('PROTECTED_DASHBOARD'), findsOneWidget);

        await authController.signOut();
        await tester.pumpAndSettle();

        expect(find.text('PROTECTED_DASHBOARD'), findsNothing);
        expect(find.byType(WelcomeModal), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('login_hijacked_notice')),
          findsNothing,
        );

        // Now turn off showWelcomeModal, sign in, and sign out again.
        await container
            .read(userSettingsProvider.notifier)
            .updateShowWelcomeModal(false);
        await tester.tap(
          find.byKey(const ValueKey<String>('welcome_continue_button')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey<String>('login_google_sign_in_button')),
        );
        await tester.pumpAndSettle();
        expect(find.text('PROTECTED_DASHBOARD'), findsOneWidget);

        await authController.signOut();
        await tester.pumpAndSettle();

        expect(find.byType(WelcomeModal), findsNothing);
        expect(find.byType(LoginModal), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('login_hijacked_notice')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'FirstAccountPromptModal renders clean prompt text in Ukrainian',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            locale: const Locale('uk'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: FirstAccountPromptModal()),
          ),
        );

        expect(
          find.text('Чи бажаєте створити ваш перший рахунок?'),
          findsOneWidget,
        );
        expect(find.text('Створити перший рахунок'), findsOneWidget);
        expect(find.text('Перейти до дашборду'), findsOneWidget);
      },
    );

    testWidgets(
      'SyncStatusBanner displays offline read-only warning cleanly',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            locale: const Locale('uk'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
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
      },
    );
  });
}
