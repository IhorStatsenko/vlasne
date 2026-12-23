import 'package:flutter/foundation.dart';

export '../../../core/models/backup_models.dart';

/// Current supported JSON backup schema version.
const int kCurrentBackupSchemaVersion = 1;

/// High-level synchronization lifecycle status for single-device Drive sync.
enum SyncStatus {
  /// Idle state (e.g. not signed in or before initial sync check).
  idle,

  /// Synchronization operation (read/push/pull/takeOver) is currently running.
  syncing,

  /// Local Drift database and Google Drive snapshot are in sync.
  synced,

  /// Device is offline; writes are blocked and cached data is read-only.
  offlineReadOnly,

  /// Another device took over the active Drive session or ETag conflicted.
  hijacked,

  /// Remote backup uses a newer `schemaVersion` than this app build supports.
  needsAppUpdate,

  /// Last synchronization or backup validation attempt failed.
  error,
}

/// Typed failure reasons produced by `JsonBackupMigrator`.
enum BackupMigrationErrorType {
  /// Raw text could not be decoded as a JSON object.
  invalidJson,

  /// `schemaVersion` field is missing or not a positive integer.
  missingSchemaVersion,

  /// `schemaVersion` is older than supported and has no migration path.
  unsupportedSchemaVersion,

  /// Computed SHA-256 checksum does not match `envelope.checksum`.
  checksumMismatch,

  /// Required envelope or entity fields are missing or malformed.
  invalidStructure,
}

/// Immutable synchronization state exposed to Riverpod providers and UI.
@immutable
class SyncState {
  /// Creates a [SyncState].
  const SyncState({
    this.status = SyncStatus.idle,
    this.deviceId,
    this.activeDeviceId,
    this.driveFileId,
    this.lastEtag,
    this.hasHttpEtag = false,
    this.lastChecksum,
    this.lastSyncedAt,
    this.isOnline = true,
    this.isInitialized = false,
    this.wasHijacked = false,
    this.hasPendingChanges = false,
    this.isFirstTimeSetup = false,
    this.remoteSchemaVersion,
    this.migrationErrorType,
    this.errorMessage,
  });

  /// Current synchronization lifecycle status.
  final SyncStatus status;

  /// Persisted local UUID v4 identifying this device installation.
  final String? deviceId;

  /// Last known `activeDeviceId` stored in Google Drive.
  final String? activeDeviceId;

  /// Google Drive file identifier inside `appDataFolder`.
  final String? driveFileId;

  /// Last known ETag (or Drive `version`/`headRevisionId` fallback on Web).
  final String? lastEtag;

  /// Whether [lastEtag] is a real HTTP `ETag` header safe for `If-Match`.
  final bool hasHttpEtag;

  /// SHA-256 hex checksum of the last synchronized backup payload.
  final String? lastChecksum;

  /// UTC timestamp of the last successful sync.
  final DateTime? lastSyncedAt;

  /// Whether the device currently reports network connectivity.
  final bool isOnline;

  /// Whether initial local sync metadata and connectivity check completed.
  final bool isInitialized;

  /// Whether a previously active session was hijacked by another device.
  final bool wasHijacked;

  /// Whether local mutations are queued awaiting debounced push.
  final bool hasPendingChanges;

  /// Whether first-time Google Sign-In detected no remote backup and no local
  /// accounts yet, signaling that the welcome setup screen should be shown.
  final bool isFirstTimeSetup;

  /// Remote backup schema version when [status] is [SyncStatus.needsAppUpdate].
  final int? remoteSchemaVersion;

  /// Typed validation error when backup parsing/migration fails.
  final BackupMigrationErrorType? migrationErrorType;

  /// Optional diagnostic error message when [status] is [SyncStatus.error].
  final String? errorMessage;

  /// Whether local/remote data mutations must be blocked.
  bool get isReadOnly =>
      !isOnline ||
      status == SyncStatus.offlineReadOnly ||
      status == SyncStatus.hijacked ||
      status == SyncStatus.needsAppUpdate;

  /// Whether this device currently holds a conflict requiring user recovery.
  bool get isHijacked => status == SyncStatus.hijacked;

  /// Whether the remote backup requires a newer version of the app.
  bool get needsAppUpdate => status == SyncStatus.needsAppUpdate;

  /// Returns a copy of this state with updated fields.
  SyncState copyWith({
    SyncStatus? status,
    String? deviceId,
    bool clearDeviceId = false,
    String? activeDeviceId,
    bool clearActiveDeviceId = false,
    String? driveFileId,
    bool clearDriveFileId = false,
    String? lastEtag,
    bool clearLastEtag = false,
    bool? hasHttpEtag,
    String? lastChecksum,
    bool clearLastChecksum = false,
    DateTime? lastSyncedAt,
    bool clearLastSyncedAt = false,
    bool? isOnline,
    bool? isInitialized,
    bool? wasHijacked,
    bool? hasPendingChanges,
    bool? isFirstTimeSetup,
    int? remoteSchemaVersion,
    bool clearRemoteSchemaVersion = false,
    BackupMigrationErrorType? migrationErrorType,
    bool clearMigrationErrorType = false,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return SyncState(
      status: status ?? this.status,
      deviceId: clearDeviceId ? null : (deviceId ?? this.deviceId),
      activeDeviceId:
          clearActiveDeviceId ? null : (activeDeviceId ?? this.activeDeviceId),
      driveFileId: clearDriveFileId ? null : (driveFileId ?? this.driveFileId),
      lastEtag: clearLastEtag ? null : (lastEtag ?? this.lastEtag),
      hasHttpEtag: hasHttpEtag ?? this.hasHttpEtag,
      lastChecksum:
          clearLastChecksum ? null : (lastChecksum ?? this.lastChecksum),
      lastSyncedAt:
          clearLastSyncedAt ? null : (lastSyncedAt ?? this.lastSyncedAt),
      isOnline: isOnline ?? this.isOnline,
      isInitialized: isInitialized ?? this.isInitialized,
      wasHijacked: wasHijacked ?? this.wasHijacked,
      hasPendingChanges: hasPendingChanges ?? this.hasPendingChanges,
      isFirstTimeSetup: isFirstTimeSetup ?? this.isFirstTimeSetup,
      remoteSchemaVersion: clearRemoteSchemaVersion
          ? null
          : (remoteSchemaVersion ?? this.remoteSchemaVersion),
      migrationErrorType: clearMigrationErrorType
          ? null
          : (migrationErrorType ?? this.migrationErrorType),
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is SyncState &&
        other.status == status &&
        other.deviceId == deviceId &&
        other.activeDeviceId == activeDeviceId &&
        other.driveFileId == driveFileId &&
        other.lastEtag == lastEtag &&
        other.hasHttpEtag == hasHttpEtag &&
        other.lastChecksum == lastChecksum &&
        other.lastSyncedAt == lastSyncedAt &&
        other.isOnline == isOnline &&
        other.isInitialized == isInitialized &&
        other.wasHijacked == wasHijacked &&
        other.hasPendingChanges == hasPendingChanges &&
        other.isFirstTimeSetup == isFirstTimeSetup &&
        other.remoteSchemaVersion == remoteSchemaVersion &&
        other.migrationErrorType == migrationErrorType &&
        other.errorMessage == errorMessage;
  }

  @override
  int get hashCode => Object.hash(
        status,
        deviceId,
        activeDeviceId,
        driveFileId,
        lastEtag,
        hasHttpEtag,
        lastChecksum,
        lastSyncedAt,
        isOnline,
        isInitialized,
        wasHijacked,
        hasPendingChanges,
        isFirstTimeSetup,
        remoteSchemaVersion,
        migrationErrorType,
        errorMessage,
      );

  @override
  String toString() =>
      'SyncState(status: $status, deviceId: $deviceId, '
      'activeDeviceId: $activeDeviceId, driveFileId: $driveFileId, '
      'lastEtag: $lastEtag, isOnline: $isOnline, '
      'hasPendingChanges: $hasPendingChanges, '
      'remoteSchemaVersion: $remoteSchemaVersion, '
      'errorMessage: $errorMessage)';
}

/// Thrown when a write operation is attempted while sync is read-only.
class SyncWriteBlockedException implements Exception {
  /// Creates a [SyncWriteBlockedException].
  const SyncWriteBlockedException(this.status, [this.message]);

  /// Current [SyncStatus] preventing writes.
  final SyncStatus status;

  /// Optional human-readable diagnostic message.
  final String? message;

  @override
  String toString() =>
      message ?? 'Write operation blocked due to sync status: $status';
}
