import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

import '../models/backup_envelope.dart';
import 'drift_backup_service.dart';
import 'json_backup_migrator.dart';

/// Outcome of a manual local JSON export operation.
sealed class LocalExportResult {
  const LocalExportResult();
}

/// Export completed and saved to [fileName] (at optional [savedUri]).
final class LocalExportSuccess extends LocalExportResult {
  /// Creates a [LocalExportSuccess].
  const LocalExportSuccess({
    required this.fileName,
    required this.savedUri,
    required this.checksum,
  });

  /// Suggested/exported filename (`vlasne_backup_YYYYMMDD.json`).
  final String fileName;

  /// Platform URI reported by `FilePicker.saveFile`.
  final Uri savedUri;

  /// SHA-256 checksum embedded in the exported JSON snapshot.
  final String checksum;
}

/// User dismissed the save dialog without writing a file.
final class LocalExportCancelled extends LocalExportResult {
  /// Creates a [LocalExportCancelled].
  const LocalExportCancelled();
}

/// Export failed due to a platform or serialization error.
final class LocalExportFailure extends LocalExportResult {
  /// Creates a [LocalExportFailure].
  const LocalExportFailure(this.message);

  /// Diagnostic error message.
  final String message;
}

/// Outcome of a manual local JSON import operation.
sealed class LocalImportResult {
  const LocalImportResult();
}

/// Import passed schema + SHA-256 validation and replaced user tables
/// atomically in Drift.
final class LocalImportSuccess extends LocalImportResult {
  /// Creates a [LocalImportSuccess].
  const LocalImportSuccess({
    required this.fileName,
    required this.envelope,
  });

  /// Imported file name.
  final String fileName;

  /// Validated and imported [VlasneBackupEnvelope].
  final VlasneBackupEnvelope envelope;
}

/// User cancelled the file picker dialog.
final class LocalImportCancelled extends LocalImportResult {
  /// Creates a [LocalImportCancelled].
  const LocalImportCancelled();
}

/// Imported file targets a newer `schemaVersion` than this app build supports.
final class LocalImportNeedsAppUpdate extends LocalImportResult {
  /// Creates a [LocalImportNeedsAppUpdate].
  const LocalImportNeedsAppUpdate({
    required this.remoteSchemaVersion,
    required this.supportedSchemaVersion,
  });

  /// Schema version declared by the chosen backup file.
  final int remoteSchemaVersion;

  /// Highest schema version supported by this app build.
  final int supportedSchemaVersion;
}

/// Import failed due to malformed JSON, checksum mismatch, or DB error.
final class LocalImportFailure extends LocalImportResult {
  /// Creates a [LocalImportFailure].
  const LocalImportFailure({
    required this.message,
    this.errorType,
  });

  /// Diagnostic error description.
  final String message;

  /// Typed migrator error when validation failed before database import.
  final BackupMigrationErrorType? errorType;
}

/// Handles manual local JSON backup export/import across Web and Mobile via
/// `file_picker`.
class LocalJsonBackupService {
  /// Creates a [LocalJsonBackupService].
  LocalJsonBackupService({
    required this._backupService,
    DateTime Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().toUtc());

  final DriftBackupService _backupService;
  final DateTime Function() _clock;

  /// Formats the canonical backup filename `vlasne_backup_YYYYMMDD.json`.
  static String formatFileName(DateTime timestamp) {
    final DateTime utc = timestamp.toUtc();
    final String year = utc.year.toString().padLeft(4, '0');
    final String month = utc.month.toString().padLeft(2, '0');
    final String day = utc.day.toString().padLeft(2, '0');
    return 'vlasne_backup_$year$month$day.json';
  }

  /// Exports the current Drift user tables into a formatted `.json` file
  /// (`vlasne_backup_YYYYMMDD.json`) using `FilePicker.saveFile`.
  Future<LocalExportResult> exportBackupToFile({
    String? activeDeviceId,
  }) async {
    try {
      final String deviceId =
          activeDeviceId ?? await _backupService.getOrCreateLocalDeviceId();
      final DateTime now = _clock();
      final VlasneBackupEnvelope envelope =
          await _backupService.exportEnvelope(
        activeDeviceId: deviceId,
        exportedAt: now,
      );

      final String prettyJson = const JsonEncoder.withIndent('  ').convert(
        envelope.toJson(),
      );
      final Uint8List bytes = Uint8List.fromList(utf8.encode(prettyJson));
      final String fileName = formatFileName(now);

      final Uri? savedUri = await FilePicker.saveFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'application/json',
      );
      if (savedUri == null) {
        return const LocalExportCancelled();
      }
      return LocalExportSuccess(
        fileName: fileName,
        savedUri: savedUri,
        checksum: envelope.checksum,
      );
    } catch (error) {
      return LocalExportFailure(error.toString());
    }
  }

  /// Lets the user pick a `.json` backup file, validates schema version and
  /// SHA-256 checksum via [JsonBackupMigrator], and imports it atomically into
  /// Drift.
  Future<LocalImportResult> importBackupFromFile() async {
    try {
      final PlatformFile? picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const <String>['json'],
      );
      if (picked == null) {
        return const LocalImportCancelled();
      }

      final Uint8List bytes = await picked.readAsBytes();
      final String rawJson = utf8.decode(bytes);
      return await importRawJsonString(rawJson, fileName: picked.name);
    } on FormatException catch (error) {
      return LocalImportFailure(
        message: 'Invalid UTF-8 backup file: ${error.message}',
        errorType: BackupMigrationErrorType.invalidJson,
      );
    } catch (error) {
      return LocalImportFailure(message: error.toString());
    }
  }

  /// Validates [rawJson] via [JsonBackupMigrator] and applies it atomically to
  /// Drift (extracted for unit testing without invoking native file pickers).
  Future<LocalImportResult> importRawJsonString(
    String rawJson, {
    required String fileName,
  }) async {
    final BackupMigrationResult migration =
        JsonBackupMigrator.migrateFromRawString(rawJson);

    return switch (migration) {
      BackupMigrationNeedsAppUpdate(
        :final int remoteSchemaVersion,
        :final int supportedSchemaVersion,
      ) =>
        LocalImportNeedsAppUpdate(
          remoteSchemaVersion: remoteSchemaVersion,
          supportedSchemaVersion: supportedSchemaVersion,
        ),
      BackupMigrationFailure(
        :final BackupMigrationErrorType errorType,
        :final String message,
      ) =>
        LocalImportFailure(
          message: message,
          errorType: errorType,
        ),
      BackupMigrationSuccess(:final VlasneBackupEnvelope envelope) =>
        _applyImport(fileName: fileName, envelope: envelope),
    };
  }

  Future<LocalImportResult> _applyImport({
    required String fileName,
    required VlasneBackupEnvelope envelope,
  }) async {
    try {
      await _backupService.importEnvelopeAtomic(envelope);
      return LocalImportSuccess(
        fileName: fileName,
        envelope: envelope,
      );
    } catch (error) {
      return LocalImportFailure(message: error.toString());
    }
  }
}
