import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth_drive/models/drive_sync_models.dart';
import '../../auth_drive/providers/auth_drive_providers.dart';
import '../models/backup_envelope.dart';
import '../providers/sync_providers.dart';

/// Reason the single-action sync authentication / reconnect modal is displayed.
enum SyncAuthModalReason {
  /// User has no active Google session while online.
  unauthenticated,

  /// Remote Drive session belongs to another device (`hijacked` or HTTP `412`).
  hijacked,
}

/// Opens the adaptive single-action Google sign-in / session reconnect modal.
///
/// - On Web (`kIsWeb`), shows a centered [Dialog] constrained to
///   [VlasneBreakpoints.modalMaxWidth] (`480dp`).
/// - On Mobile (`!kIsWeb`), shows a keyboard- and safe-area-aware bottom sheet.
/// - Always isolates keyboard focus traversal inside the modal via [FocusScope]
///   and [FocusTraversalGroup].
Future<void> showSyncAuthModal(
  BuildContext context, {
  required SyncAuthModalReason reason,
}) {
  final bool isDismissible = reason == SyncAuthModalReason.unauthenticated;

  if (kIsWeb) {
    return showDialog<void>(
      context: context,
      barrierDismissible: isDismissible,
      builder: (BuildContext dialogContext) {
        return Dialog(
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: VlasneBreakpoints.modalMaxWidth,
            ),
            child: SyncAuthModal(initialReason: reason),
          ),
        );
      },
    );
  }

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: isDismissible,
    enableDrag: isDismissible,
    builder: (BuildContext sheetContext) {
      final double bottomInset = math.max(
        MediaQuery.viewInsetsOf(sheetContext).bottom,
        math.max(
          MediaQuery.viewPaddingOf(sheetContext).bottom,
          MediaQuery.paddingOf(sheetContext).bottom,
        ),
      );
      return Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SyncAuthModal(initialReason: reason),
      );
    },
  );
}

/// Reactive modal content presenting a single primary action button for either
/// initial Google sign-in or reconnecting after another device took over the
/// active session.
class SyncAuthModal extends ConsumerWidget {
  /// Creates a [SyncAuthModal].
  const SyncAuthModal({
    super.key,
    required this.initialReason,
  });

  /// Initial reason passed when the modal was opened.
  final SyncAuthModalReason initialReason;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final GoogleAuthState authState = ref.watch(googleAuthControllerProvider);
    final SyncState syncState = ref.watch(syncControllerProvider);

    final bool isHijacked = syncState.status == SyncStatus.hijacked ||
        (initialReason == SyncAuthModalReason.hijacked &&
            syncState.status != SyncStatus.synced);
    final bool isLoading = authState.status == GoogleAuthStatus.loading ||
        syncState.status == SyncStatus.syncing;

    final String title = isHijacked
        ? l10n.syncHijackedModalTitle
        : l10n.syncLoginModalTitle;
    final String body = isHijacked
        ? l10n.syncHijackedModalBody
        : l10n.syncLoginModalBody;
    final String primaryLabel = isHijacked
        ? l10n.syncReconnectAndPullAction
        : l10n.driveAuthSignInAction;
    final IconData icon = isHijacked
        ? Icons.devices_other_rounded
        : Icons.cloud_sync_rounded;
    final String? errorMessage =
        authState.errorMessage ?? syncState.errorMessage;

    Future<void> handlePrimaryAction() async {
      if (isHijacked) {
        await ref.read(syncControllerProvider.notifier).reconnectAndPull();
      } else {
        await ref.read(googleAuthControllerProvider.notifier).signIn();
      }
    }

    return PopScope(
      canPop: !isHijacked,
      child: FocusScope(
        autofocus: true,
        child: FocusTraversalGroup(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(VlasneSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.all(VlasneSpacing.sm),
                      decoration: BoxDecoration(
                        color: isHijacked
                            ? colorScheme.errorContainer
                            : colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(VlasneRadii.input),
                      ),
                      child: Icon(
                        icon,
                        size: 24,
                        color: isHijacked
                            ? colorScheme.onErrorContainer
                            : colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: VlasneSpacing.md),
                    Expanded(
                      child: Text(
                        title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (!isHijacked)
                      IconButton(
                        key: const ValueKey<String>('sync_auth_modal_close'),
                        icon: const Icon(Icons.close),
                        tooltip: l10n.syncContinueOfflineAction,
                        onPressed: isLoading
                            ? null
                            : () => Navigator.of(context).pop(),
                      ),
                  ],
                ),
                const SizedBox(height: VlasneSpacing.md),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                if (errorMessage != null) ...<Widget>[
                  const SizedBox(height: VlasneSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(VlasneSpacing.sm),
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(VlasneRadii.badge),
                    ),
                    child: Text(
                      l10n.driveActionError(errorMessage),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: VlasneSpacing.xl),
                FilledButton.icon(
                  key: const ValueKey<String>('sync_auth_modal_primary_button'),
                  onPressed: isLoading ? null : handlePrimaryAction,
                  icon: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(
                          isHijacked
                              ? Icons.sync_rounded
                              : Icons.login_rounded,
                        ),
                  label: Text(primaryLabel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
