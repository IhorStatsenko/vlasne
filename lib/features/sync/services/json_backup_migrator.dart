import 'dart:convert';

import '../models/backup_envelope.dart';
import 'checksum_helper.dart';

/// Result returned by [JsonBackupMigrator.migrateToLatest].
sealed class BackupMigrationResult {
  const BackupMigrationResult();
}

/// Successful validation (and optional migration) to [kCurrentBackupSchemaVersion].
final class BackupMigrationSuccess extends BackupMigrationResult {
  /// Creates a [BackupMigrationSuccess].
  const BackupMigrationSuccess({
    required this.envelope,
    required this.originalSchemaVersion,
    required this.wasMigrated,
  });

  /// Parsed and checksum-verified [VlasneBackupEnvelope].
  final VlasneBackupEnvelope envelope;

  /// `schemaVersion` originally stored in the raw JSON input.
  final int originalSchemaVersion;

  /// Whether one or more schema migrations were applied.
  final bool wasMigrated;
}

/// Returned when the remote backup uses a newer `schemaVersion` than this app
/// supports. Callers must NEVER overwrite Google Drive in this state.
final class BackupMigrationNeedsAppUpdate extends BackupMigrationResult {
  /// Creates a [BackupMigrationNeedsAppUpdate].
  const BackupMigrationNeedsAppUpdate({
    required this.remoteSchemaVersion,
    this.supportedSchemaVersion = kCurrentBackupSchemaVersion,
  });

  /// Schema version declared by the remote or imported backup file.
  final int remoteSchemaVersion;

  /// Highest schema version supported by this app build.
  final int supportedSchemaVersion;
}

/// Returned when the raw JSON backup fails decoding, structure, or checksum
/// validation.
final class BackupMigrationFailure extends BackupMigrationResult {
  /// Creates a [BackupMigrationFailure].
  const BackupMigrationFailure({
    required this.errorType,
    required this.message,
  });

  /// Categorized error code for localized UI rendering.
  final BackupMigrationErrorType errorType;

  /// Diagnostic English error description.
  final String message;
}

/// Pure Dart migrator and integrity validator for JSON backup snapshots.
abstract final class JsonBackupMigrator {
  /// Decodes [rawJsonString] and delegates to [migrateToLatest].
  static BackupMigrationResult migrateFromRawString(String rawJsonString) {
    final String trimmed = rawJsonString.trim();
    if (trimmed.isEmpty) {
      return const BackupMigrationFailure(
        errorType: BackupMigrationErrorType.invalidJson,
        message: 'Backup JSON content is empty.',
      );
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(trimmed);
    } on FormatException catch (error) {
      return BackupMigrationFailure(
        errorType: BackupMigrationErrorType.invalidJson,
        message: 'Failed to decode backup JSON: ${error.message}',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      return const BackupMigrationFailure(
        errorType: BackupMigrationErrorType.invalidJson,
        message: 'Backup JSON root must be an object.',
      );
    }

    return migrateToLatest(decoded);
  }

  /// Validates and migrates [rawJson] to [kCurrentBackupSchemaVersion].
  ///
  /// When `schemaVersion > kCurrentBackupSchemaVersion`, returns
  /// [BackupMigrationNeedsAppUpdate] immediately so callers know not to
  /// overwrite the remote backup.
  static BackupMigrationResult migrateToLatest(Map<String, dynamic> rawJson) {
    final Object? rawVersion = rawJson['schemaVersion'];
    if (rawVersion is! int || rawVersion < 1) {
      return const BackupMigrationFailure(
        errorType: BackupMigrationErrorType.missingSchemaVersion,
        message: 'Missing or invalid integer schemaVersion.',
      );
    }

    if (rawVersion > kCurrentBackupSchemaVersion) {
      return BackupMigrationNeedsAppUpdate(
        remoteSchemaVersion: rawVersion,
        supportedSchemaVersion: kCurrentBackupSchemaVersion,
      );
    }

    // Clone top-level structure before applying any future schema migrations.
    Map<String, dynamic> working = Map<String, dynamic>.from(rawJson);
    int currentVersion = rawVersion;
    bool wasMigrated = false;

    while (currentVersion < kCurrentBackupSchemaVersion) {
      final Map<String, dynamic>? migrated = _migrateStep(
        currentVersion,
        working,
      );
      if (migrated == null) {
        return BackupMigrationFailure(
          errorType: BackupMigrationErrorType.unsupportedSchemaVersion,
          message: 'No migration path from schemaVersion $currentVersion.',
        );
      }
      working = migrated;
      currentVersion += 1;
      wasMigrated = true;
    }

    final Object? rawData = working['data'];
    if (rawData is! Map<String, dynamic>) {
      return const BackupMigrationFailure(
        errorType: BackupMigrationErrorType.invalidStructure,
        message: 'Backup JSON is missing a valid data object.',
      );
    }

    final Object? rawChecksum = working['checksum'];
    if (rawChecksum is! String || rawChecksum.trim().isEmpty) {
      return const BackupMigrationFailure(
        errorType: BackupMigrationErrorType.checksumMismatch,
        message: 'Backup JSON is missing checksum.',
      );
    }

    final Object? rawExportedAt = working['exportedAt'];
    final Object? rawActiveDeviceId = working['activeDeviceId'];
    if (rawExportedAt is! String || rawActiveDeviceId is! String) {
      return const BackupMigrationFailure(
        errorType: BackupMigrationErrorType.invalidStructure,
        message: 'Backup JSON is missing exportedAt or activeDeviceId.',
      );
    }

    if (!wasMigrated && !ChecksumHelper.verifyRawJson(working)) {
      return const BackupMigrationFailure(
        errorType: BackupMigrationErrorType.checksumMismatch,
        message: 'Backup SHA-256 checksum mismatch.',
      );
    }

    try {
      final VlasneBackupEnvelope parsed = VlasneBackupEnvelope.fromJson(
        _normalizeEnvelopeMap(working),
      );
      final VlasneBackupEnvelope envelope = parsed.copyWith(
        exportedAt: parsed.exportedAt.toUtc(),
        checksum: wasMigrated
            ? ChecksumHelper.computeForEnvelope(parsed)
            : parsed.checksum.trim().toLowerCase(),
      );
      return BackupMigrationSuccess(
        envelope: envelope,
        originalSchemaVersion: rawVersion,
        wasMigrated: wasMigrated,
      );
    } catch (error) {
      return BackupMigrationFailure(
        errorType: BackupMigrationErrorType.invalidStructure,
        message: 'Failed to parse backup envelope: $error',
      );
    }
  }

  /// Placeholder hook for future schema migrations (`fromVersion -> fromVersion + 1`).
  static Map<String, dynamic>? _migrateStep(
    int fromVersion,
    Map<String, dynamic> json,
  ) {
    return switch (fromVersion) {
      _ => null,
    };
  }

  /// Ensures omitted future-module arrays default to `[]` cleanly.
  static Map<String, dynamic> _normalizeEnvelopeMap(Map<String, dynamic> raw) {
    final Map<String, dynamic> data = Map<String, dynamic>.from(
      raw['data']! as Map<String, dynamic>,
    );
    const List<String> listKeys = <String>[
      'accounts',
      'transactions',
      'deposits',
      'loans',
      'ovdpPositions',
      'investmentPositions',
      'cashFlowEvents',
    ];
    for (final String key in listKeys) {
      data.putIfAbsent(key, () => <dynamic>[]);
    }
    return <String, dynamic>{
      ...raw,
      'data': data,
    };
  }
}
