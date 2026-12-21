import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_tokens.dart';
import '../theme/vlasne_colors.dart';

/// Connectivity and single-device session status represented by
/// [SyncStatusBanner].
enum SyncBannerState {
  /// No warning banner is displayed.
  none,

  /// Device is offline and operating in read-only mode.
  offlineReadOnly,

  /// Active Drive session was taken over by another device.
  sessionHijacked,

  /// Remote backup uses a newer schema version than this app supports.
  needsAppUpdate,
}

/// Compact accessible status banner displaying localized offline read-only,
/// session-hijacked, or app-update-required warnings.
class SyncStatusBanner extends StatelessWidget {
  /// Creates a [SyncStatusBanner].
  const SyncStatusBanner({
    super.key,
    required this.state,
    this.remoteSchemaVersion,
    this.onReconnect,
    this.onPullFromDrive,
  });

  /// Current synchronization / connectivity state.
  final SyncBannerState state;

  /// Remote schema version shown when [state] is [SyncBannerState.needsAppUpdate].
  final int? remoteSchemaVersion;

  /// Optional legacy reconnect callback invoked in
  /// [SyncBannerState.sessionHijacked] state when [onPullFromDrive] is null.
  final VoidCallback? onReconnect;

  /// Single primary callback to reconnect and pull the latest Drive snapshot.
  final VoidCallback? onPullFromDrive;

  @override
  Widget build(BuildContext context) {
    if (state == SyncBannerState.none) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;

    final bool isHijacked = state == SyncBannerState.sessionHijacked;
    final bool isNeedsUpdate = state == SyncBannerState.needsAppUpdate;

    final Color backgroundColor = isHijacked
        ? theme.colorScheme.errorContainer
        : isNeedsUpdate
            ? theme.colorScheme.tertiaryContainer
            : colors.offlineBanner;
    final Color foregroundColor = isHijacked
        ? theme.colorScheme.onErrorContainer
        : isNeedsUpdate
            ? theme.colorScheme.onTertiaryContainer
            : colors.onOfflineBanner;
    final IconData icon = isHijacked
        ? Icons.warning_amber_rounded
        : isNeedsUpdate
            ? Icons.system_update_rounded
            : Icons.cloud_off_rounded;
    final String message = switch (state) {
      SyncBannerState.sessionHijacked => l10n.sessionHijackedBanner,
      SyncBannerState.needsAppUpdate => remoteSchemaVersion != null
          ? l10n.syncNeedsAppUpdateBanner(remoteSchemaVersion!)
          : l10n.syncNeedsAppUpdateBannerGeneric,
      SyncBannerState.offlineReadOnly ||
      SyncBannerState.none =>
        l10n.offlineReadOnlyBanner,
    };

    final VoidCallback? primaryAction = onPullFromDrive ?? onReconnect;
    final String primaryLabel = onPullFromDrive != null
        ? l10n.syncReconnectAndPullAction
        : l10n.reconnectAction;

    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(VlasneRadii.input),
          border: Border.all(
            color: foregroundColor.withValues(alpha: 0.2),
          ),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: VlasneSpacing.lg,
          vertical: VlasneSpacing.md,
        ),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: VlasneSpacing.md,
          runSpacing: VlasneSpacing.sm,
          children: <Widget>[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(icon, color: foregroundColor, size: 20),
                const SizedBox(width: VlasneSpacing.md),
                Flexible(
                  child: Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: foregroundColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            if (isHijacked && primaryAction != null)
              FilledButton.tonal(
                key: const ValueKey<String>('banner_reconnect_button'),
                onPressed: primaryAction,
                style: FilledButton.styleFrom(
                  backgroundColor: foregroundColor,
                  foregroundColor: backgroundColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: VlasneSpacing.md,
                    vertical: VlasneSpacing.xs,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(primaryLabel),
              ),
          ],
        ),
      ),
    );
  }
}
