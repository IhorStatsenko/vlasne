import '../../../l10n/app_localizations.dart';
import '../models/backup_envelope.dart';

/// Returns a localized user-facing error message for sync write-guard failures
/// and unexpected mutation errors.
String localizeSyncMutationError(AppLocalizations l10n, Object error) {
  if (error is SyncWriteBlockedException) {
    return switch (error.status) {
      SyncStatus.offlineReadOnly => l10n.syncWriteBlockedOffline,
      SyncStatus.hijacked => l10n.syncWriteBlockedHijacked,
      SyncStatus.needsAppUpdate => l10n.syncWriteBlockedNeedsUpdate,
      _ => l10n.syncWriteBlockedOffline,
    };
  }
  return l10n.driveActionError(error.toString());
}
