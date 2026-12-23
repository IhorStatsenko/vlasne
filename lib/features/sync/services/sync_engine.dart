import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../core/models/enums.dart';
import '../../auth_drive/models/drive_sync_models.dart';
import '../../auth_drive/services/google_drive_client.dart';
import '../models/backup_envelope.dart';
import 'drift_backup_service.dart';
import 'json_backup_migrator.dart';

/// Callback notifying listeners whenever [SyncEngine.state] changes.
typedef SyncStateListener = void Function(SyncState state);

/// Single-device Google Drive synchronization engine with optimistic locking
/// (`ETag` / `If-Match` + `activeDeviceId`), debounced push, schema version
/// protection, and offline read-only gating.
class SyncEngine {
  /// Creates a [SyncEngine].
  SyncEngine({
    required this._backupService,
    required this._driveClient,
    required this._isAuthenticated,
    Future<List<ConnectivityResult>> Function()? checkConnectivity,
    Stream<List<ConnectivityResult>>? onConnectivityChanged,
    this.debounceDuration = const Duration(milliseconds: 1800),
    DateTime Function()? clock,
    this._onStateChanged,
  })  : _checkConnectivity =
            checkConnectivity ?? (() => Connectivity().checkConnectivity()),
        _connectivityStream = onConnectivityChanged,
        _clock = clock ?? (() => DateTime.now().toUtc());

  final DriftBackupService _backupService;
  final GoogleDriveClient _driveClient;
  final bool Function() _isAuthenticated;
  final Future<List<ConnectivityResult>> Function() _checkConnectivity;
  final Stream<List<ConnectivityResult>>? _connectivityStream;
  final DateTime Function() _clock;
  final SyncStateListener? _onStateChanged;

  /// Delay used to coalesce rapid local Drift mutations into one Drive push.
  final Duration debounceDuration;

  SyncState _state = const SyncState();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  Timer? _debounceTimer;
  bool _initialized = false;
  bool _isSyncInFlight = false;
  bool _disposed = false;

  /// Latest immutable [SyncState].
  SyncState get state => _state;

  /// Whether local and remote writes are currently permitted.
  bool get canWrite => !_state.isReadOnly && _isAuthenticated();

  /// Throws [SyncWriteBlockedException] when writes must be blocked (offline
  /// read-only mode, hijacked session, or app update required).
  void ensureWritable() {
    if (_state.isReadOnly) {
      final SyncStatus reason =
          !_state.isOnline ? SyncStatus.offlineReadOnly : _state.status;
      throw SyncWriteBlockedException(reason);
    }
  }

  /// Performs a fast local write guard, checks Google Drive for remote session
  /// takeover (`activeDeviceId` / `ETag`), and re-verifies writability.
  Future<void> ensureWritableAsync() async {
    ensureWritable();
    await checkRemoteSession();
    ensureWritable();
  }

  /// Re-checks network connectivity immediately (used by the offline retry
  /// control inside `LoginModal`).
  Future<bool> recheckConnectivity() async {
    if (_disposed) {
      return _state.isOnline;
    }
    final bool online = await _probeOnline();
    if (!online) {
      _debounceTimer?.cancel();
      _emit(
        _state.copyWith(
          isOnline: false,
          isInitialized: true,
          status: SyncStatus.offlineReadOnly,
          clearErrorMessage: true,
        ),
      );
      await _backupService.updateSyncMetadata(
        sessionStatus: SyncSessionStatus.offlineReadonly,
      );
      return false;
    }

    final SyncStatus nextStatus = _state.status == SyncStatus.offlineReadOnly
        ? SyncStatus.idle
        : _state.status;
    _emit(
      _state.copyWith(
        isOnline: true,
        isInitialized: true,
        status: nextStatus,
        clearErrorMessage: true,
      ),
    );
    return true;
  }

  /// Clears transient session flags after an explicit user sign-out.
  Future<void> resetOnSignOut() async {
    _debounceTimer?.cancel();
    _emit(
      _state.copyWith(
        status: _state.isOnline ? SyncStatus.idle : SyncStatus.offlineReadOnly,
        wasHijacked: false,
        hasPendingChanges: false,
        isFirstTimeSetup: false,
        clearErrorMessage: true,
        clearMigrationErrorType: true,
      ),
    );
    await _backupService.updateSyncMetadata(
      sessionStatus: _state.isOnline
          ? SyncSessionStatus.unauthenticated
          : SyncSessionStatus.offlineReadonly,
    );
  }

  /// Lightweight remote session verification triggered on window/app focus
  /// regain and before mutations to detect takeover by another device.
  Future<void> checkRemoteSession() async {
    if (_disposed || _isSyncInFlight) {
      return;
    }
    if (!_isAuthenticated() || !_state.isOnline || _state.isHijacked) {
      return;
    }

    final String deviceId =
        _state.deviceId ?? await _backupService.getOrCreateLocalDeviceId();
    final String? previousEtag = _state.lastEtag;
    final bool previousHasHttpEtag = _state.hasHttpEtag;
    final String? previousChecksum = _state.lastChecksum;

    _isSyncInFlight = true;
    try {
      final DriveFileMetadata? found = await _driveClient.findBackupFile();
      if (found == null) {
        return;
      }

      // Fast path: unchanged metadata token means no remote takeover occurred.
      final bool tokenComparable = previousHasHttpEtag == found.hasHttpEtag;
      if (tokenComparable &&
          previousEtag != null &&
          found.etag != null &&
          found.etag == previousEtag) {
        return;
      }

      final DriveFileContent remoteContent =
          await _driveClient.readBackupFile(found.fileId);
      final String? remoteEtag = remoteContent.metadata.etag ?? found.etag;
      final bool hasHttpEtag = remoteContent.metadata.hasHttpEtag;

      final BackupMigrationResult migration =
          JsonBackupMigrator.migrateFromRawString(remoteContent.rawJson);

      switch (migration) {
        case BackupMigrationNeedsAppUpdate(:final int remoteSchemaVersion):
          _emit(
            _state.copyWith(
              status: SyncStatus.needsAppUpdate,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
              remoteSchemaVersion: remoteSchemaVersion,
              hasPendingChanges: false,
              clearErrorMessage: true,
            ),
          );
          return;

        case BackupMigrationFailure():
          return;

        case BackupMigrationSuccess(:final VlasneBackupEnvelope envelope):
          final bool ownedByAnotherDevice =
              envelope.activeDeviceId.isNotEmpty &&
              envelope.activeDeviceId != deviceId;
          final bool comparableTokens = previousHasHttpEtag == hasHttpEtag;
          final bool etagChangedUnexpectedly =
              comparableTokens &&
              previousEtag != null &&
              remoteEtag != null &&
              previousEtag != remoteEtag;
          final bool contentDiffersFromKnown =
              previousChecksum != null &&
              envelope.checksum != previousChecksum;

          if (ownedByAnotherDevice ||
              (etagChangedUnexpectedly && contentDiffersFromKnown)) {
            await _markHijacked(
              remoteActiveDeviceId: envelope.activeDeviceId,
              driveFileId: found.fileId,
              remoteEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
            );
            return;
          }

          // Update cached token silently if Drive bumped metadata without conflict.
          if (remoteEtag != previousEtag || hasHttpEtag != previousHasHttpEtag) {
            await _backupService.updateSyncMetadata(
              lastEtag: remoteEtag,
              clearLastEtag: remoteEtag == null,
              sessionStatus: SyncSessionStatus.active,
            );
            _emit(
              _state.copyWith(
                driveFileId: found.fileId,
                lastEtag: remoteEtag,
                clearLastEtag: remoteEtag == null,
                hasHttpEtag: hasHttpEtag,
              ),
            );
          }
      }
    } on DriveConflictException catch (conflict) {
      await _markHijacked(
        remoteActiveDeviceId: _state.activeDeviceId,
        driveFileId: _state.driveFileId,
        remoteEtag: conflict.currentEtag ?? _state.lastEtag,
        hasHttpEtag: conflict.currentEtag != null || _state.hasHttpEtag,
      );
    } on DriveAuthException {
      // Auth token failures are handled by GoogleAuthController on interactive retry.
    } catch (error) {
      if (_isNetworkException(error)) {
        await _enterOfflineReadOnly();
      }
    } finally {
      _isSyncInFlight = false;
    }
  }

  /// Interactive sign-in sync flow triggered when the user clicks
  /// "Sign in with Google" in `LoginModal`.
  ///
  /// - If no `vlasne_backup_v1.json` exists in `appDataFolder`, creates the
  ///   initial DB file on Google Drive and marks [SyncState.isFirstTimeSetup].
  /// - If the file already exists (even if owned by another device), pulls and
  ///   atomically imports it without overwriting with a new empty DB, claims
  ///   `activeDeviceId = localDeviceId`, and clears [SyncState.wasHijacked].
  Future<void> syncOrCreateOnSignIn() async {
    if (_disposed || _isSyncInFlight) {
      return;
    }

    final String deviceId =
        _state.deviceId ?? await _backupService.getOrCreateLocalDeviceId();
    if (_state.deviceId == null) {
      _emit(_state.copyWith(deviceId: deviceId));
    }

    if (!_state.isOnline) {
      _emit(_state.copyWith(status: SyncStatus.offlineReadOnly));
      return;
    }
    if (!_isAuthenticated()) {
      return;
    }

    _debounceTimer?.cancel();
    _isSyncInFlight = true;
    _emit(
      _state.copyWith(
        status: SyncStatus.syncing,
        clearErrorMessage: true,
        clearMigrationErrorType: true,
      ),
    );

    try {
      final DriveFileMetadata? found = await _driveClient.findBackupFile();
      if (found == null) {
        await _createInitialRemoteSnapshot(
          deviceId,
          markFirstTimeIfEmpty: true,
        );
        return;
      }

      final DriveFileContent remoteContent =
          await _driveClient.readBackupFile(found.fileId);
      final String? remoteEtag = remoteContent.metadata.etag ?? found.etag;
      final bool hasHttpEtag = remoteContent.metadata.hasHttpEtag;

      final BackupMigrationResult migration =
          JsonBackupMigrator.migrateFromRawString(remoteContent.rawJson);

      switch (migration) {
        case BackupMigrationNeedsAppUpdate(:final int remoteSchemaVersion):
          _emit(
            _state.copyWith(
              status: SyncStatus.needsAppUpdate,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
              remoteSchemaVersion: remoteSchemaVersion,
              hasPendingChanges: false,
              wasHijacked: false,
              clearErrorMessage: true,
            ),
          );
          return;

        case BackupMigrationFailure(
            :final BackupMigrationErrorType errorType,
            :final String message,
          ):
          _emit(
            _state.copyWith(
              status: SyncStatus.error,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
              migrationErrorType: errorType,
              errorMessage: message,
            ),
          );
          return;

        case BackupMigrationSuccess(:final VlasneBackupEnvelope envelope):
          // Always pull and atomically import existing Drive backup first.
          await _backupService.importEnvelopeAtomic(envelope);
          final VlasneBackupEnvelope claimedEnvelope = envelope.copyWith(
            activeDeviceId: deviceId,
            exportedAt: _clock(),
          );
          await _uploadEnvelopeUpdate(
            fileId: found.fileId,
            envelope: claimedEnvelope,
            ifMatchEtag: hasHttpEtag ? remoteEtag : null,
          );
      }
    } on DriveConflictException catch (conflict) {
      await _markHijacked(
        remoteActiveDeviceId: _state.activeDeviceId,
        driveFileId: _state.driveFileId,
        remoteEtag: conflict.currentEtag ?? _state.lastEtag,
        hasHttpEtag: conflict.currentEtag != null || _state.hasHttpEtag,
      );
    } on DriveAuthException catch (authError) {
      _emit(
        _state.copyWith(
          status: SyncStatus.error,
          errorMessage: authError.message,
        ),
      );
    } catch (error) {
      if (_isNetworkException(error)) {
        await _enterOfflineReadOnly();
      } else {
        _emit(
          _state.copyWith(
            status: SyncStatus.error,
            errorMessage: error.toString(),
          ),
        );
      }
    } finally {
      _isSyncInFlight = false;
    }
  }

  /// Loads or creates the persistent local `deviceId`, restores saved
  /// `sync_metadata`, checks initial connectivity, and subscribes to
  /// connectivity updates.
  Future<void> initialize({bool syncIfAuthenticated = true}) async {
    if (_disposed) {
      return;
    }

    if (!_initialized) {
      _initialized = true;
      final String deviceId = await _backupService.getOrCreateLocalDeviceId();
      final metadata = await _backupService.readSyncMetadata();
      final bool online = await _probeOnline();

      SyncStatus initialStatus = SyncStatus.idle;
      bool wasHijacked = false;
      if (!online) {
        initialStatus = SyncStatus.offlineReadOnly;
      } else if (metadata?.sessionStatus == SyncSessionStatus.hijacked) {
        initialStatus = SyncStatus.hijacked;
        wasHijacked = true;
      }

      _emit(
        _state.copyWith(
          status: initialStatus,
          isInitialized: true,
          wasHijacked: wasHijacked,
          deviceId: deviceId,
          activeDeviceId: metadata?.activeDeviceId,
          driveFileId: metadata?.driveFileId,
          lastEtag: metadata?.lastEtag,
          lastChecksum: metadata?.lastChecksum,
          lastSyncedAt: metadata?.lastSyncedAt,
          isOnline: online,
          clearErrorMessage: true,
        ),
      );

      final Stream<List<ConnectivityResult>> stream =
          _connectivityStream ?? _safeDefaultConnectivityStream();
      _connectivitySub = stream.listen(_handleConnectivityEvent);
    }

    if (syncIfAuthenticated && _isAuthenticated() && _state.isOnline) {
      await syncNow();
    }
  }

  /// Handles connectivity changes from `connectivity_plus`.
  Future<void> _handleConnectivityEvent(
    List<ConnectivityResult> results,
  ) async {
    if (_disposed) {
      return;
    }
    final bool isOnlineNow = _resultsIndicateOnline(results);
    final bool wasOnline = _state.isOnline;
    if (isOnlineNow == wasOnline &&
        (isOnlineNow || _state.status == SyncStatus.offlineReadOnly)) {
      return;
    }

    if (!isOnlineNow) {
      _debounceTimer?.cancel();
      _emit(
        _state.copyWith(
          isOnline: false,
          status: SyncStatus.offlineReadOnly,
          clearErrorMessage: true,
        ),
      );
      await _backupService.updateSyncMetadata(
        sessionStatus: SyncSessionStatus.offlineReadonly,
      );
      return;
    }

    // Back online: clear offlineReadOnly and check Drive if authenticated.
    final SyncStatus nextStatus = _state.status == SyncStatus.offlineReadOnly
        ? SyncStatus.idle
        : _state.status;
    _emit(
      _state.copyWith(
        isOnline: true,
        status: nextStatus,
        clearErrorMessage: true,
      ),
    );

    if (_isAuthenticated() &&
        nextStatus != SyncStatus.hijacked &&
        nextStatus != SyncStatus.needsAppUpdate) {
      await syncNow();
    }
  }

  /// Executes a full sync check against Google Drive `appDataFolder`.
  ///
  /// - If no remote file exists yet, creates one with the local snapshot and
  ///   claims `activeDeviceId`.
  /// - If the remote file has `schemaVersion > kCurrentBackupSchemaVersion`,
  ///   transitions to [SyncStatus.needsAppUpdate] and NEVER overwrites Drive.
  /// - If remote `activeDeviceId != localDeviceId` or `ETag`/`version` changed
  ///   unexpectedly, transitions to [SyncStatus.hijacked].
  Future<void> syncNow() async {
    if (_disposed || _isSyncInFlight) {
      return;
    }

    final String deviceId =
        _state.deviceId ?? await _backupService.getOrCreateLocalDeviceId();
    if (_state.deviceId == null) {
      _emit(_state.copyWith(deviceId: deviceId));
    }

    if (!_state.isOnline) {
      _emit(_state.copyWith(status: SyncStatus.offlineReadOnly));
      return;
    }

    if (!_isAuthenticated()) {
      _emit(
        _state.copyWith(
          status: SyncStatus.idle,
          clearErrorMessage: true,
        ),
      );
      return;
    }

    _isSyncInFlight = true;
    final String? previousEtag = _state.lastEtag;
    final bool previousHasHttpEtag = _state.hasHttpEtag;
    final String? previousChecksum = _state.lastChecksum;
    _emit(
      _state.copyWith(
        status: SyncStatus.syncing,
        clearErrorMessage: true,
        clearMigrationErrorType: true,
      ),
    );

    try {
      final DriveFileMetadata? found = await _driveClient.findBackupFile();
      if (found == null) {
        await _createInitialRemoteSnapshot(deviceId, markFirstTimeIfEmpty: true);
        return;
      }

      final DriveFileContent remoteContent =
          await _driveClient.readBackupFile(found.fileId);
      final String? remoteEtag = remoteContent.metadata.etag ?? found.etag;
      final bool hasHttpEtag = remoteContent.metadata.hasHttpEtag;

      final BackupMigrationResult migration =
          JsonBackupMigrator.migrateFromRawString(remoteContent.rawJson);

      switch (migration) {
        case BackupMigrationNeedsAppUpdate(
            :final int remoteSchemaVersion,
          ):
          _emit(
            _state.copyWith(
              status: SyncStatus.needsAppUpdate,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
              remoteSchemaVersion: remoteSchemaVersion,
              hasPendingChanges: false,
              clearErrorMessage: true,
            ),
          );
          return;

        case BackupMigrationFailure(
            :final BackupMigrationErrorType errorType,
            :final String message,
          ):
          _emit(
            _state.copyWith(
              status: SyncStatus.error,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
              migrationErrorType: errorType,
              errorMessage: message,
            ),
          );
          return;

        case BackupMigrationSuccess(:final VlasneBackupEnvelope envelope):
          final bool ownedByAnotherDevice =
              envelope.activeDeviceId.isNotEmpty &&
              envelope.activeDeviceId != deviceId;

          if (ownedByAnotherDevice) {
            await _markHijacked(
              remoteActiveDeviceId: envelope.activeDeviceId,
              driveFileId: found.fileId,
              remoteEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
            );
            return;
          }

          final VlasneBackupEnvelope localEnvelope =
              await _backupService.exportEnvelope(
            activeDeviceId: deviceId,
            exportedAt: _clock(),
          );

          // Compare ETag/version tokens only when they come from the same
          // source (both real HTTP ETags or both Drive version fallbacks).
          // On Google Drive API v3, `PATCH` may return a `version` (or omit
          // `ETag`) while a subsequent `GET ?alt=media` returns a real HTTP
          // `ETag` header or an asynchronously bumped `version` for the exact
          // same snapshot we just uploaded.
          final bool comparableTokens = previousHasHttpEtag == hasHttpEtag;
          final bool etagChangedUnexpectedly =
              comparableTokens &&
              previousEtag != null &&
              remoteEtag != null &&
              previousEtag != remoteEtag;
          final bool contentDiffersFromKnown =
              envelope.checksum != localEnvelope.checksum &&
              (previousChecksum == null ||
                  envelope.checksum != previousChecksum);

          if (etagChangedUnexpectedly && contentDiffersFromKnown) {
            await _markHijacked(
              remoteActiveDeviceId: envelope.activeDeviceId,
              driveFileId: found.fileId,
              remoteEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
            );
            return;
          }

          if (envelope.checksum != localEnvelope.checksum) {
            if (_state.hasPendingChanges) {
              await _uploadEnvelopeUpdate(
                fileId: found.fileId,
                envelope: localEnvelope,
                ifMatchEtag: hasHttpEtag ? remoteEtag : null,
              );
              return;
            }
            await _backupService.importEnvelopeAtomic(envelope);
          }

          final DateTime syncedAt = _clock();
          await _backupService.updateSyncMetadata(
            activeDeviceId: deviceId,
            driveFileId: found.fileId,
            lastEtag: remoteEtag,
            clearLastEtag: remoteEtag == null,
            lastChecksum: envelope.checksum,
            lastSyncedAt: syncedAt,
            sessionStatus: SyncSessionStatus.active,
          );
          _emit(
            _state.copyWith(
              status: SyncStatus.synced,
              activeDeviceId: deviceId,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              clearLastEtag: remoteEtag == null,
              hasHttpEtag: hasHttpEtag,
              lastChecksum: envelope.checksum,
              lastSyncedAt: syncedAt,
              hasPendingChanges: false,
              wasHijacked: false,
              clearRemoteSchemaVersion: true,
              clearMigrationErrorType: true,
              clearErrorMessage: true,
            ),
          );
      }
    } on DriveConflictException catch (conflict) {
      await _markHijacked(
        remoteActiveDeviceId: _state.activeDeviceId,
        driveFileId: _state.driveFileId,
        remoteEtag: conflict.currentEtag ?? _state.lastEtag,
        hasHttpEtag: conflict.currentEtag != null || _state.hasHttpEtag,
      );
    } on DriveAuthException catch (authError) {
      _emit(
        _state.copyWith(
          status: SyncStatus.error,
          errorMessage: authError.message,
        ),
      );
    } catch (error) {
      if (_isNetworkException(error)) {
        await _enterOfflineReadOnly();
      } else {
        _emit(
          _state.copyWith(
            status: SyncStatus.error,
            errorMessage: error.toString(),
          ),
        );
      }
    } finally {
      _isSyncInFlight = false;
    }
  }

  /// Schedules a debounced push after a local Drift mutation.
  ///
  /// Returns `false` and does not schedule when writes are blocked (offline,
  /// hijacked, needs app update, or unauthenticated).
  bool schedulePush() {
    if (_disposed || !_state.isOnline) {
      if (!_state.isOnline && _state.status != SyncStatus.offlineReadOnly) {
        _emit(_state.copyWith(status: SyncStatus.offlineReadOnly));
      }
      return false;
    }
    if (_state.isHijacked || _state.needsAppUpdate || !_isAuthenticated()) {
      return false;
    }

    _emit(_state.copyWith(hasPendingChanges: true));
    _debounceTimer?.cancel();
    _debounceTimer = Timer(debounceDuration, () {
      unawaited(pushSnapshot());
    });
    return true;
  }

  /// Cancels any active debounce timer and pushes immediately if local changes
  /// are pending.
  Future<void> flushPendingPush() async {
    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }
    if (_state.hasPendingChanges) {
      await pushSnapshot();
    }
  }

  /// Exports and pushes the current local Drift snapshot to Google Drive.
  Future<void> pushSnapshot({bool forceTakeOver = false}) async {
    if (_disposed || _isSyncInFlight) {
      return;
    }
    if (_state.needsAppUpdate) {
      // Never overwrite a newer remote schema version.
      return;
    }
    if (!_state.isOnline) {
      await _enterOfflineReadOnly();
      return;
    }
    if (!forceTakeOver && _state.isHijacked) {
      return;
    }
    if (!_isAuthenticated()) {
      return;
    }

    _debounceTimer?.cancel();
    _isSyncInFlight = true;

    final String deviceId =
        _state.deviceId ?? await _backupService.getOrCreateLocalDeviceId();
    _emit(
      _state.copyWith(
        status: SyncStatus.syncing,
        deviceId: deviceId,
        clearErrorMessage: true,
        clearMigrationErrorType: true,
      ),
    );

    try {
      final VlasneBackupEnvelope envelope =
          await _backupService.exportEnvelope(
        activeDeviceId: deviceId,
        exportedAt: _clock(),
      );

      String? targetFileId = _state.driveFileId;
      String? targetEtag = _state.hasHttpEtag ? _state.lastEtag : null;

      if (targetFileId == null) {
        final DriveFileMetadata? existing =
            await _driveClient.findBackupFile();
        if (existing == null) {
          await _createInitialRemoteSnapshot(deviceId, prebuilt: envelope);
          return;
        }
        targetFileId = existing.fileId;
        targetEtag = existing.hasHttpEtag ? existing.etag : null;
      }

      if (forceTakeOver && targetEtag == null) {
        final DriveFileContent latest =
            await _driveClient.readBackupFile(targetFileId);
        final BackupMigrationResult check =
            JsonBackupMigrator.migrateFromRawString(latest.rawJson);
        if (check is BackupMigrationNeedsAppUpdate) {
          _emit(
            _state.copyWith(
              status: SyncStatus.needsAppUpdate,
              driveFileId: targetFileId,
              lastEtag: latest.metadata.etag,
              hasHttpEtag: latest.metadata.hasHttpEtag,
              remoteSchemaVersion: check.remoteSchemaVersion,
              clearErrorMessage: true,
            ),
          );
          return;
        }
        targetEtag =
            latest.metadata.hasHttpEtag ? latest.metadata.etag : null;
      }

      await _uploadEnvelopeUpdate(
        fileId: targetFileId,
        envelope: envelope,
        ifMatchEtag: targetEtag,
      );
    } on DriveConflictException catch (conflict) {
      await _markHijacked(
        remoteActiveDeviceId: _state.activeDeviceId,
        driveFileId: _state.driveFileId,
        remoteEtag: conflict.currentEtag ?? _state.lastEtag,
        hasHttpEtag: conflict.currentEtag != null || _state.hasHttpEtag,
      );
    } on DriveAuthException catch (authError) {
      _emit(
        _state.copyWith(
          status: SyncStatus.error,
          errorMessage: authError.message,
        ),
      );
    } catch (error) {
      if (_isNetworkException(error)) {
        await _enterOfflineReadOnly();
      } else {
        _emit(
          _state.copyWith(
            status: SyncStatus.error,
            errorMessage: error.toString(),
          ),
        );
      }
    } finally {
      _isSyncInFlight = false;
    }
  }

  /// Recovery action ("Забрати сесію"): pushes the current local snapshot with
  /// this device's `activeDeviceId` to reclaim the single active session.
  ///
  /// Refuses to overwrite Google Drive if the remote file has a newer
  /// `schemaVersion`.
  Future<void> takeOverSession() async {
    if (_disposed || _isSyncInFlight) {
      return;
    }
    if (!_state.isOnline) {
      await _enterOfflineReadOnly();
      return;
    }
    if (!_isAuthenticated()) {
      return;
    }

    _debounceTimer?.cancel();
    _isSyncInFlight = true;

    final String deviceId =
        _state.deviceId ?? await _backupService.getOrCreateLocalDeviceId();
    _emit(
      _state.copyWith(
        status: SyncStatus.syncing,
        deviceId: deviceId,
        clearErrorMessage: true,
        clearMigrationErrorType: true,
      ),
    );

    try {
      final DriveFileMetadata? found = await _driveClient.findBackupFile();
      final VlasneBackupEnvelope localEnvelope =
          await _backupService.exportEnvelope(
        activeDeviceId: deviceId,
        exportedAt: _clock(),
      );

      if (found == null) {
        await _createInitialRemoteSnapshot(deviceId, prebuilt: localEnvelope);
        return;
      }

      // Inspect latest remote header/schema before claiming ownership.
      final DriveFileContent latest =
          await _driveClient.readBackupFile(found.fileId);
      final BackupMigrationResult check =
          JsonBackupMigrator.migrateFromRawString(latest.rawJson);
      if (check is BackupMigrationNeedsAppUpdate) {
        _emit(
          _state.copyWith(
            status: SyncStatus.needsAppUpdate,
            driveFileId: found.fileId,
            lastEtag: latest.metadata.etag ?? found.etag,
            hasHttpEtag: latest.metadata.hasHttpEtag,
            remoteSchemaVersion: check.remoteSchemaVersion,
            clearErrorMessage: true,
          ),
        );
        return;
      }

      await _uploadEnvelopeUpdate(
        fileId: found.fileId,
        envelope: localEnvelope,
        ifMatchEtag:
            latest.metadata.hasHttpEtag ? latest.metadata.etag : null,
      );
    } on DriveConflictException catch (conflict) {
      await _markHijacked(
        remoteActiveDeviceId: _state.activeDeviceId,
        driveFileId: _state.driveFileId,
        remoteEtag: conflict.currentEtag ?? _state.lastEtag,
        hasHttpEtag: conflict.currentEtag != null || _state.hasHttpEtag,
      );
    } on DriveAuthException catch (authError) {
      _emit(
        _state.copyWith(
          status: SyncStatus.error,
          errorMessage: authError.message,
        ),
      );
    } catch (error) {
      if (_isNetworkException(error)) {
        await _enterOfflineReadOnly();
      } else {
        _emit(
          _state.copyWith(
            status: SyncStatus.error,
            errorMessage: error.toString(),
          ),
        );
      }
    } finally {
      _isSyncInFlight = false;
    }
  }

  /// Recovery action ("Оновити з Drive"): fetches the remote JSON snapshot,
  /// validates it via [JsonBackupMigrator], atomically replaces local user
  /// tables in Drift, and claims the session for this device.
  Future<void> pullFromDrive() async {
    if (_disposed || _isSyncInFlight) {
      return;
    }
    if (!_state.isOnline) {
      await _enterOfflineReadOnly();
      return;
    }
    if (!_isAuthenticated()) {
      return;
    }

    _debounceTimer?.cancel();
    _isSyncInFlight = true;

    final String deviceId =
        _state.deviceId ?? await _backupService.getOrCreateLocalDeviceId();
    _emit(
      _state.copyWith(
        status: SyncStatus.syncing,
        deviceId: deviceId,
        clearErrorMessage: true,
        clearMigrationErrorType: true,
      ),
    );

    try {
      final DriveFileMetadata? found = await _driveClient.findBackupFile();
      if (found == null) {
        _emit(
          _state.copyWith(
            status: SyncStatus.error,
            errorMessage: 'Remote backup file not found in appDataFolder.',
          ),
        );
        return;
      }

      final DriveFileContent remoteContent =
          await _driveClient.readBackupFile(found.fileId);
      final String? remoteEtag = remoteContent.metadata.etag ?? found.etag;
      final bool hasHttpEtag = remoteContent.metadata.hasHttpEtag;

      final BackupMigrationResult migration =
          JsonBackupMigrator.migrateFromRawString(remoteContent.rawJson);

      switch (migration) {
        case BackupMigrationNeedsAppUpdate(:final int remoteSchemaVersion):
          _emit(
            _state.copyWith(
              status: SyncStatus.needsAppUpdate,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
              remoteSchemaVersion: remoteSchemaVersion,
              clearErrorMessage: true,
            ),
          );
          return;

        case BackupMigrationFailure(
            :final BackupMigrationErrorType errorType,
            :final String message,
          ):
          _emit(
            _state.copyWith(
              status: SyncStatus.error,
              driveFileId: found.fileId,
              lastEtag: remoteEtag,
              hasHttpEtag: hasHttpEtag,
              migrationErrorType: errorType,
              errorMessage: message,
            ),
          );
          return;

        case BackupMigrationSuccess(:final VlasneBackupEnvelope envelope):
          await _backupService.importEnvelopeAtomic(envelope);
          final VlasneBackupEnvelope claimedEnvelope = envelope.copyWith(
            activeDeviceId: deviceId,
            exportedAt: _clock(),
          );
          await _uploadEnvelopeUpdate(
            fileId: found.fileId,
            envelope: claimedEnvelope,
            ifMatchEtag: hasHttpEtag ? remoteEtag : null,
          );
      }
    } on DriveConflictException catch (conflict) {
      await _markHijacked(
        remoteActiveDeviceId: _state.activeDeviceId,
        driveFileId: _state.driveFileId,
        remoteEtag: conflict.currentEtag ?? _state.lastEtag,
        hasHttpEtag: conflict.currentEtag != null || _state.hasHttpEtag,
      );
    } on DriveAuthException catch (authError) {
      _emit(
        _state.copyWith(
          status: SyncStatus.error,
          errorMessage: authError.message,
        ),
      );
    } catch (error) {
      if (_isNetworkException(error)) {
        await _enterOfflineReadOnly();
      } else {
        _emit(
          _state.copyWith(
            status: SyncStatus.error,
            errorMessage: error.toString(),
          ),
        );
      }
    } finally {
      _isSyncInFlight = false;
    }
  }

  /// Marks first-time welcome setup as completed.
  void completeFirstTimeSetup() {
    if (!_state.isFirstTimeSetup) {
      return;
    }
    _emit(_state.copyWith(isFirstTimeSetup: false));
  }

  /// Releases timers and connectivity subscriptions.
  void dispose() {
    _disposed = true;
    _debounceTimer?.cancel();
    _debounceTimer = null;
    _connectivitySub?.cancel();
    _connectivitySub = null;
  }

  Future<void> _createInitialRemoteSnapshot(
    String deviceId, {
    VlasneBackupEnvelope? prebuilt,
    bool markFirstTimeIfEmpty = false,
  }) async {
    final VlasneBackupEnvelope envelope = prebuilt ??
        await _backupService.exportEnvelope(
          activeDeviceId: deviceId,
          exportedAt: _clock(),
        );
    final bool isFirstTime =
        markFirstTimeIfEmpty && envelope.data.accounts.isEmpty;
    final String jsonText = jsonEncode(envelope.toJson());
    final DriveFileMetadata created =
        await _driveClient.createBackupFile(jsonText);
    final DateTime syncedAt = _clock();

    await _backupService.updateSyncMetadata(
      activeDeviceId: deviceId,
      driveFileId: created.fileId,
      lastEtag: created.etag,
      lastChecksum: envelope.checksum,
      lastSyncedAt: syncedAt,
      sessionStatus: SyncSessionStatus.active,
    );
    _emit(
      _state.copyWith(
        status: SyncStatus.synced,
        activeDeviceId: deviceId,
        driveFileId: created.fileId,
        lastEtag: created.etag,
        hasHttpEtag: created.hasHttpEtag,
        lastChecksum: envelope.checksum,
        lastSyncedAt: syncedAt,
        hasPendingChanges: false,
        wasHijacked: false,
        isFirstTimeSetup: isFirstTime,
        clearRemoteSchemaVersion: true,
        clearMigrationErrorType: true,
        clearErrorMessage: true,
      ),
    );
  }

  Future<void> _uploadEnvelopeUpdate({
    required String fileId,
    required VlasneBackupEnvelope envelope,
    required String? ifMatchEtag,
  }) async {
    final String jsonText = jsonEncode(envelope.toJson());
    final DriveFileMetadata updated = await _driveClient.updateBackupFile(
      fileId: fileId,
      jsonContent: jsonText,
      ifMatchEtag: ifMatchEtag,
    );
    final DateTime syncedAt = _clock();
    // Never fall back to the pre-PATCH `ifMatchEtag`: it is guaranteed stale
    // after a successful write and would trigger a false hijack on the next
    // sync check.
    final String? nextEtag = updated.etag;
    final bool nextHasHttpEtag = updated.hasHttpEtag;

    await _backupService.updateSyncMetadata(
      activeDeviceId: envelope.activeDeviceId,
      driveFileId: updated.fileId,
      lastEtag: nextEtag,
      clearLastEtag: nextEtag == null,
      lastChecksum: envelope.checksum,
      lastSyncedAt: syncedAt,
      sessionStatus: SyncSessionStatus.active,
    );
    _emit(
      _state.copyWith(
        status: SyncStatus.synced,
        activeDeviceId: envelope.activeDeviceId,
        driveFileId: updated.fileId,
        lastEtag: nextEtag,
        clearLastEtag: nextEtag == null,
        hasHttpEtag: nextHasHttpEtag,
        lastChecksum: envelope.checksum,
        lastSyncedAt: syncedAt,
        hasPendingChanges: false,
        wasHijacked: false,
        clearRemoteSchemaVersion: true,
        clearMigrationErrorType: true,
        clearErrorMessage: true,
      ),
    );
  }

  Future<void> _markHijacked({
    required String? remoteActiveDeviceId,
    required String? driveFileId,
    required String? remoteEtag,
    required bool hasHttpEtag,
  }) async {
    _debounceTimer?.cancel();
    await _backupService.updateSyncMetadata(
      activeDeviceId: remoteActiveDeviceId,
      driveFileId: driveFileId,
      lastEtag: remoteEtag,
      sessionStatus: SyncSessionStatus.hijacked,
    );
    _emit(
      _state.copyWith(
        status: SyncStatus.hijacked,
        wasHijacked: true,
        activeDeviceId: remoteActiveDeviceId,
        driveFileId: driveFileId,
        lastEtag: remoteEtag,
        hasHttpEtag: hasHttpEtag,
        hasPendingChanges: false,
        clearErrorMessage: true,
        clearMigrationErrorType: true,
      ),
    );
  }

  Future<void> _enterOfflineReadOnly() async {
    _debounceTimer?.cancel();
    await _backupService.updateSyncMetadata(
      sessionStatus: SyncSessionStatus.offlineReadonly,
    );
    _emit(
      _state.copyWith(
        isOnline: false,
        status: SyncStatus.offlineReadOnly,
        clearErrorMessage: true,
      ),
    );
  }

  Future<bool> _probeOnline() async {
    try {
      final List<ConnectivityResult> results = await _checkConnectivity();
      return _resultsIndicateOnline(results);
    } catch (_) {
      // Fallback to online when platform connectivity plugin is unavailable
      // (e.g. unit/widget tests without platform channel mocks).
      return true;
    }
  }

  Stream<List<ConnectivityResult>> _safeDefaultConnectivityStream() {
    try {
      return Connectivity().onConnectivityChanged;
    } catch (_) {
      return const Stream<List<ConnectivityResult>>.empty();
    }
  }

  static bool _resultsIndicateOnline(List<ConnectivityResult> results) {
    if (results.isEmpty) {
      return false;
    }
    return results.any((ConnectivityResult r) => r != ConnectivityResult.none);
  }

  static bool _isNetworkException(Object error) {
    if (error is http.ClientException || error is TimeoutException) {
      return true;
    }
    final String typeName = error.runtimeType.toString();
    return typeName.contains('SocketException') ||
        typeName.contains('NetworkException') ||
        typeName.contains('HandshakeException');
  }

  void _emit(SyncState nextState) {
    _state = nextState;
    if (!_disposed && _onStateChanged != null) {
      _onStateChanged(nextState);
    }
  }

  /// For tests/diagnostics: checks whether a debounce push timer is active.
  @visibleForTesting
  bool get hasActiveDebounceTimer => _debounceTimer?.isActive ?? false;
}
