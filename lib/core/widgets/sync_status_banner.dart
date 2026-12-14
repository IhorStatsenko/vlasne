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
}

/// Compact accessible status banner displaying localized offline read-only or
/// session-hijacked warnings.
class SyncStatusBanner extends StatelessWidget {
  /// Creates a [SyncStatusBanner].
  const SyncStatusBanner({
    super.key,
    required this.state,
    this.onReconnect,
  });

  /// Current synchronization / connectivity state.
  final SyncBannerState state;

  /// Optional callback invoked when the user taps the reconnect button in
  /// [SyncBannerState.sessionHijacked] state.
  final VoidCallback? onReconnect;

  @override
  Widget build(BuildContext context) {
    if (state == SyncBannerState.none) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;

    final bool isHijacked = state == SyncBannerState.sessionHijacked;
    final Color backgroundColor = isHijacked
        ? theme.colorScheme.errorContainer
        : colors.offlineBanner;
    final Color foregroundColor = isHijacked
        ? theme.colorScheme.onErrorContainer
        : colors.onOfflineBanner;
    final IconData icon = isHijacked
        ? Icons.warning_amber_rounded
        : Icons.cloud_off_rounded;
    final String message = isHijacked
        ? l10n.sessionHijackedBanner
        : l10n.offlineReadOnlyBanner;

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
        child: Row(
          children: <Widget>[
            Icon(icon, color: foregroundColor, size: 20),
            const SizedBox(width: VlasneSpacing.md),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: foregroundColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (isHijacked && onReconnect != null) ...<Widget>[
              const SizedBox(width: VlasneSpacing.md),
              FilledButton.tonal(
                onPressed: onReconnect,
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
                child: Text(l10n.reconnectAction),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
