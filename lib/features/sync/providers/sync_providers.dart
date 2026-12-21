import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_provider.dart';
import '../../../core/providers/sync_banner_provider.dart';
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

  /// Underlying [SyncEngine] instance.
  SyncEngine get engine => _engine;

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
    // authenticated state (unless driven by reconnectAndPull).
    ref.listen<GoogleAuthState>(
      googleAuthControllerProvider,
      (GoogleAuthState? previous, GoogleAuthState next) {
        final bool justSignedIn =
            !(previous?.isAuthenticated ?? false) && next.isAuthenticated;
        if (justSignedIn && !_isReconnectingAndPulling) {
          unawaited(_engine.syncNow());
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
      SyncStatus.hijacked => SyncBannerState.sessionHijacked,
      SyncStatus.needsAppUpdate => SyncBannerState.needsAppUpdate,
      SyncStatus.idle ||
      SyncStatus.syncing ||
      SyncStatus.synced ||
      SyncStatus.error =>
        SyncBannerState.none,
    };
    ref.read(syncBannerStateProvider.notifier).setState(bannerState);
  }

  /// Sync guard: throws [SyncWriteBlockedException] when writes are blocked.
  void ensureWritable() => _engine.ensureWritable();

  /// Triggers an immediate sync check with Google Drive.
  Future<void> syncNow() => _engine.syncNow();

  /// Schedules a debounced push after local mutations.
  bool schedulePush() => _engine.schedulePush();

  /// Flushes any pending debounced push immediately.
  Future<void> flushPendingPush() => _engine.flushPendingPush();

  /// Recovery action: pull and atomically apply remote Drive snapshot.
  Future<void> pullFromDrive() => _engine.pullFromDrive();

  /// Single primary reconnect flow used by the re-login modal, banner, and sync
  /// card: ensures Google authentication is active, then pulls the latest
  /// snapshot from Google Drive, atomically imports it into Drift, and claims
  /// `activeDeviceId = localDeviceId` with the fresh `etag`/`version`.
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
  }
}

/// Provides reactive [SyncState] and actions via [SyncController].
final syncControllerProvider =
    NotifierProvider<SyncController, SyncState>(SyncController.new);

/// Convenience provider indicating whether writes are currently blocked.
final isSyncReadOnlyProvider = Provider<bool>((Ref ref) {
  return ref.watch(syncControllerProvider).isReadOnly;
});

/// Controls whether `HomeShell` automatically opens the single-action Google
/// sign-in / hijack reconnect modal when online and unauthenticated/hijacked.
///
/// Enabled in production; unrelated widget tests can override this to `false`.
final autoShowSyncAuthModalProvider = Provider<bool>((Ref ref) => true);
