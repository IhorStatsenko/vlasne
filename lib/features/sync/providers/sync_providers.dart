import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_provider.dart';
import '../../../core/providers/sync_banner_provider.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../../core/widgets/sync_status_banner.dart';
import '../../auth_drive/models/drive_sync_models.dart';
import '../../auth_drive/providers/auth_drive_providers.dart';
import '../models/backup_envelope.dart';
import '../services/drift_backup_service.dart';
import '../services/local_json_backup_service.dart';
import '../services/sync_engine.dart';

/// Provides [DriftBackupService] bound to the singleton [appDatabaseProvider].
final driftBackupServiceProvider = Provider<DriftBackupService>((Ref ref) {
  return DriftBackupService(ref.watch(appDatabaseProvider));
});

/// Provides [LocalJsonBackupService] for manual JSON export/import.
final localJsonBackupServiceProvider = Provider<LocalJsonBackupService>(
  (Ref ref) {
    return LocalJsonBackupService(
      backupService: ref.watch(driftBackupServiceProvider),
    );
  },
);

/// Manages the lifecycle of [SyncEngine] and exposes reactive [SyncState].
class SyncController extends Notifier<SyncState> {
  late SyncEngine _engine;
  bool _isReconnectingAndPulling = false;
  bool? _pendingShowWelcomeModal;

  /// Underlying [SyncEngine] instance.
  SyncEngine get engine => _engine;

  /// Pending `showWelcomeModal` choice made explicitly in `WelcomeModal`, to be
  /// applied after the next Drive pull/import completes.
  bool? get pendingShowWelcomeModal => _pendingShowWelcomeModal;

  /// Records an explicit `showWelcomeModal` choice from `WelcomeModal` so it
  /// survives the subsequent `syncOrCreateOnSignIn()` / `pullFromDrive()`.
  void setPendingShowWelcomeModal(bool? value) {
    _pendingShowWelcomeModal = value;
  }

  @override
  SyncState build() {
    final DriftBackupService backupService = ref.watch(
      driftBackupServiceProvider,
    );
    final driveClient = ref.watch(googleDriveClientProvider);

    _engine = SyncEngine(
      backupService: backupService,
      driveClient: driveClient,
      isAuthenticated: () =>
          ref.read(googleAuthControllerProvider).isAuthenticated,
      onStateChanged: _handleEngineStateChanged,
    );

    // Trigger initial sync check whenever the user transitions into
    // authenticated state (unless driven by signInAndSync / reconnectAndPull),
    // and reset transient sync flags when the user signs out.
    ref.listen<GoogleAuthState>(
      googleAuthControllerProvider,
      (GoogleAuthState? previous, GoogleAuthState next) {
        final bool wasAuth = previous?.isAuthenticated ?? false;
        final bool isAuth = next.isAuthenticated;
        if (!wasAuth && isAuth && !_isReconnectingAndPulling) {
          unawaited(_engine.syncNow());
        } else if (previous?.status != GoogleAuthStatus.unauthenticated &&
            next.status == GoogleAuthStatus.unauthenticated &&
            !_engine.state.isHijacked) {
          _pendingShowWelcomeModal = null;
          unawaited(_engine.resetOnSignOut());
        }
      },
    );

    ref.onDispose(_engine.dispose);

    // Defer async initialization until after provider build completes.
    Future<void>.microtask(
      () => _engine.initialize(syncIfAuthenticated: true),
    );

    return _engine.state;
  }

  void _handleEngineStateChanged(SyncState nextState) {
    state = nextState;
    final SyncBannerState bannerState = switch (nextState.status) {
      SyncStatus.offlineReadOnly => SyncBannerState.offlineReadOnly,
      SyncStatus.needsAppUpdate => SyncBannerState.needsAppUpdate,
      SyncStatus.idle ||
      SyncStatus.syncing ||
      SyncStatus.synced ||
      SyncStatus.hijacked ||
      SyncStatus.error =>
        SyncBannerState.none,
    };
    ref.read(syncBannerStateProvider.notifier).setState(bannerState);
  }

  /// Sync guard: throws [SyncWriteBlockedException] when writes are blocked.
  void ensureWritable() => _engine.ensureWritable();

  /// Async sync guard: checks Drive for remote takeover before permitting a write.
  Future<void> ensureWritableAsync() => _engine.ensureWritableAsync();

  /// Lightweight remote session check triggered on window/app focus regain.
  Future<void> checkRemoteSession() => _engine.checkRemoteSession();

  /// Re-checks network connectivity (used by the offline retry action in `LoginModal`).
  Future<bool> recheckConnectivity() => _engine.recheckConnectivity();

  /// Triggers an immediate sync check with Google Drive.
  Future<void> syncNow() => _engine.syncNow();

  /// Schedules a debounced push after local mutations.
  bool schedulePush() => _engine.schedulePush();

  /// Flushes any pending debounced push immediately.
  Future<void> flushPendingPush() => _engine.flushPendingPush();

  /// Recovery action: pull and atomically apply remote Drive snapshot.
  Future<void> pullFromDrive() => _engine.pullFromDrive();

  /// Clears transient session flags after an explicit user sign-out.
  Future<void> resetOnSignOut() {
    _pendingShowWelcomeModal = null;
    return _engine.resetOnSignOut();
  }

  /// Clears the first-time setup flag after the user finishes onboarding.
  void completeFirstTimeSetup() => _engine.completeFirstTimeSetup();

  Future<void> _applyPendingShowWelcomeModalIfNeeded() async {
    final bool? pending = _pendingShowWelcomeModal;
    if (pending == null || _engine.state.status != SyncStatus.synced) {
      return;
    }
    _pendingShowWelcomeModal = null;
    await ref
        .read(userSettingsProvider.notifier)
        .updateShowWelcomeModal(pending);
    _engine.schedulePush();
  }

  /// Primary interactive sign-in flow driven by `LoginModal`:
  /// authenticates via Google Sign-In, then either pulls and atomically imports
  /// an existing `vlasne_backup_v1.json` (claiming `activeDeviceId`) or creates
  /// the initial Drive DB snapshot and flags first-time account creation.
  Future<void> signInAndSync() async {
    final bool isOnline = await _engine.recheckConnectivity();
    if (!isOnline) {
      return;
    }

    _isReconnectingAndPulling = true;
    try {
      final GoogleAuthState authState = ref.read(googleAuthControllerProvider);
      if (!authState.isAuthenticated) {
        await ref.read(googleAuthControllerProvider.notifier).signIn();
      }
      if (!ref.read(googleAuthControllerProvider).isAuthenticated) {
        return;
      }
      await _engine.syncOrCreateOnSignIn();
      await _applyPendingShowWelcomeModalIfNeeded();
    } finally {
      _isReconnectingAndPulling = false;
    }
  }

  /// Single primary reconnect flow used by banners and sync settings card:
  /// ensures Google authentication is active, then pulls the latest snapshot
  /// from Google Drive, atomically imports it into Drift, and claims
  /// `activeDeviceId = localDeviceId`.
  Future<void> reconnectAndPull() async {
    final GoogleAuthState authState = ref.read(googleAuthControllerProvider);
    if (!authState.isAuthenticated) {
      _isReconnectingAndPulling = true;
      try {
        await ref.read(googleAuthControllerProvider.notifier).signIn();
      } finally {
        _isReconnectingAndPulling = false;
      }
      if (!ref.read(googleAuthControllerProvider).isAuthenticated) {
        return;
      }
    }
    await _engine.pullFromDrive();
    await _applyPendingShowWelcomeModalIfNeeded();
  }
}

/// Provides reactive [SyncState] and actions via [SyncController].
final syncControllerProvider =
    NotifierProvider<SyncController, SyncState>(SyncController.new);

/// Convenience provider indicating whether writes are currently blocked.
final isSyncReadOnlyProvider = Provider<bool>((Ref ref) {
  return ref.watch(syncControllerProvider).isReadOnly;
});
