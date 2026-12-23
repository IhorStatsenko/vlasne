import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth_drive/models/drive_sync_models.dart';
import '../../auth_drive/providers/auth_drive_providers.dart';
import '../../sync/models/backup_envelope.dart';
import '../../sync/providers/sync_providers.dart';

/// Google account signup URL opened by the helper link in [LoginModal].
final Uri kGoogleAccountSignupUri = Uri.parse(
  'https://accounts.google.com/signup',
);

/// Universal non-dismissible sign-in / reconnect modal displayed over the
/// blank primary background until Google Sign-In and Drive sync succeed.
class LoginModal extends ConsumerWidget {
  /// Creates a [LoginModal].
  const LoginModal({
    super.key,
    required this.wasHijacked,
    this.onOpenSignupUrl,
  });

  /// Whether a previously active session on this device was hijacked by
  /// another device. Never `true` on a normal first sign-in or manual sign-out.
  final bool wasHijacked;

  /// Optional override for launching [kGoogleAccountSignupUri] (used in tests).
  final Future<void> Function(Uri uri)? onOpenSignupUrl;

  Future<void> _openSignup() async {
    if (onOpenSignupUrl != null) {
      await onOpenSignupUrl!(kGoogleAccountSignupUri);
      return;
    }
    await launchUrl(
      kGoogleAccountSignupUri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final GoogleAuthState authState = ref.watch(googleAuthControllerProvider);
    final SyncState syncState = ref.watch(syncControllerProvider);

    final bool isOffline =
        !syncState.isOnline || syncState.status == SyncStatus.offlineReadOnly;
    final bool isLoading =
        authState.status == GoogleAuthStatus.loading ||
        syncState.status == SyncStatus.syncing;
    final String? errorMessage =
        authState.errorMessage ?? syncState.errorMessage;

    Future<void> handleSignIn() async {
      await ref.read(syncControllerProvider.notifier).signInAndSync();
    }

    Future<void> handleCheckConnection() async {
      await ref.read(syncControllerProvider.notifier).recheckConnectivity();
    }

    return PopScope(
      canPop: false,
      child: FocusScope(
        autofocus: true,
        child: FocusTraversalGroup(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(VlasneSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Center(
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(VlasneRadii.card),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'V²',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: VlasneSpacing.lg),
                Text(
                  l10n.authLoginTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: VlasneSpacing.sm),
                Text(
                  l10n.authLoginSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (wasHijacked) ...<Widget>[
                  const SizedBox(height: VlasneSpacing.lg),
                  Container(
                    key: const ValueKey<String>('login_hijacked_notice'),
                    padding: const EdgeInsets.all(VlasneSpacing.md),
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(VlasneRadii.input),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          Icons.devices_other_rounded,
                          size: 20,
                          color: colorScheme.onErrorContainer,
                        ),
                        const SizedBox(width: VlasneSpacing.sm),
                        Expanded(
                          child: Text(
                            l10n.authLoginHijackedMessage,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onErrorContainer,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (isOffline) ...<Widget>[
                  const SizedBox(height: VlasneSpacing.lg),
                  Container(
                    key: const ValueKey<String>('login_offline_notice'),
                    padding: const EdgeInsets.all(VlasneSpacing.md),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(VlasneRadii.input),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Icon(
                          Icons.wifi_off_rounded,
                          size: 20,
                          color: colorScheme.onSecondaryContainer,
                        ),
                        const SizedBox(width: VlasneSpacing.sm),
                        Expanded(
                          child: Text(
                            l10n.authLoginOfflineMessage,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        IconButton(
                          key: const ValueKey<String>(
                            'login_recheck_connection_button',
                          ),
                          tooltip: l10n.authCheckConnectionAction,
                          onPressed: isLoading ? null : handleCheckConnection,
                          icon: const Icon(Icons.refresh_rounded, size: 20),
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ],
                    ),
                  ),
                ],
                if (errorMessage != null && !isOffline) ...<Widget>[
                  const SizedBox(height: VlasneSpacing.md),
                  Container(
                    key: const ValueKey<String>('login_error_notice'),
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
                  key: const ValueKey<String>('login_google_sign_in_button'),
                  onPressed: (isLoading || isOffline) ? null : handleSignIn,
                  icon: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.login_rounded),
                  label: Text(l10n.driveAuthSignInAction),
                ),
                const SizedBox(height: VlasneSpacing.sm),
                Center(
                  child: TextButton(
                    key: const ValueKey<String>('login_create_account_link'),
                    onPressed: isLoading ? null : _openSignup,
                    child: Text(l10n.authLoginNoAccountLink),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
