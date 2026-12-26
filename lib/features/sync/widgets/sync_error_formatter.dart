import '../../../core/utils/decimal_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../../accounts/domain/account_rules.dart';
import '../models/backup_envelope.dart';

/// Returns a localized user-facing error message for sync write-guard failures,
/// account balance constraint errors, and unexpected mutation errors.
String localizeSyncMutationError(AppLocalizations l10n, Object error) {
  if (error is SyncWriteBlockedException) {
    return switch (error.status) {
      SyncStatus.offlineReadOnly => l10n.syncWriteBlockedOffline,
      SyncStatus.hijacked => l10n.syncWriteBlockedHijacked,
      SyncStatus.needsAppUpdate => l10n.syncWriteBlockedNeedsUpdate,
      _ => l10n.syncWriteBlockedOffline,
    };
  }
  if (error is AccountBalanceConstraintException) {
    if (error.isCreditLimitExceeded) {
      return l10n.validationCreditLimitExceeded(
        DecimalUtils.toFixedString(error.creditLimit!),
        error.currencyCode ?? '',
      );
    }
    return l10n.validationBalanceNonNegative;
  }
  return l10n.driveActionError(error.toString());
}
