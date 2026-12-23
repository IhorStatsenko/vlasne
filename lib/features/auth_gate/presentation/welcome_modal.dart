import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../sync/providers/sync_providers.dart';
import 'privacy_policy_modal.dart';

/// Non-dismissible Welcome modal rendered over the blank primary background
/// before [LoginModal] when `user_settings.showWelcomeModal == true`.
class WelcomeModal extends ConsumerStatefulWidget {
  /// Creates a [WelcomeModal].
  const WelcomeModal({
    super.key,
    required this.onContinue,
    this.onExit,
  });

  /// Called after persisting the "Don't show on startup" choice locally.
  final VoidCallback onContinue;

  /// Optional override invoked when tapping "Exit" on mobile (defaults to
  /// `SystemNavigator.pop`).
  final VoidCallback? onExit;

  @override
  ConsumerState<WelcomeModal> createState() => _WelcomeModalState();
}

class _WelcomeModalState extends ConsumerState<WelcomeModal> {
  bool _dontShowOnStartup = false;
  bool _checkboxTouched = false;
  bool _isSubmitting = false;

  Future<void> _handleContinue() async {
    if (_isSubmitting) {
      return;
    }
    setState(() {
      _isSubmitting = true;
    });
    try {
      if (_checkboxTouched) {
        final bool nextShowWelcome = !_dontShowOnStartup;
        ref
            .read(syncControllerProvider.notifier)
            .setPendingShowWelcomeModal(nextShowWelcome);
        await ref
            .read(userSettingsProvider.notifier)
            .updateShowWelcomeModal(nextShowWelcome);
      }
      if (mounted) {
        widget.onContinue();
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _handleExit() {
    if (widget.onExit != null) {
      widget.onExit!();
      return;
    }
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final activeLocale = ref.watch(appLocaleProvider);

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
                  l10n.welcomeTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: VlasneSpacing.md),
                Text(
                  l10n.authWelcomeDescription,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: VlasneSpacing.sm),
                Center(
                  child: TextButton.icon(
                    key: const ValueKey<String>(
                      'welcome_privacy_policy_link',
                    ),
                    onPressed: () => showPrivacyPolicyModal(context),
                    icon: const Icon(Icons.privacy_tip_outlined, size: 18),
                    label: Text(l10n.authPrivacyPolicyLink),
                  ),
                ),
                const SizedBox(height: VlasneSpacing.md),
                Text(
                  l10n.settingsLanguageLabel,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: VlasneSpacing.sm),
                SegmentedButton<AppLocale>(
                  key: const ValueKey<String>('welcome_language_switcher'),
                  segments: <ButtonSegment<AppLocale>>[
                    ButtonSegment<AppLocale>(
                      value: AppLocale.uk,
                      label: Text(l10n.settingsLanguageUk),
                    ),
                    ButtonSegment<AppLocale>(
                      value: AppLocale.en,
                      label: Text(l10n.settingsLanguageEn),
                    ),
                  ],
                  selected: <AppLocale>{activeLocale},
                  onSelectionChanged: (Set<AppLocale> selection) {
                    final next = selection.first;
                    if (next == activeLocale) {
                      return;
                    }
                    ref.read(userSettingsProvider.notifier).updateLocale(next);
                  },
                ),
                const SizedBox(height: VlasneSpacing.xl),
                FilledButton(
                  key: const ValueKey<String>('welcome_continue_button'),
                  onPressed: _isSubmitting ? null : _handleContinue,
                  child: Text(l10n.authContinueAction),
                ),
                if (!kIsWeb) ...<Widget>[
                  const SizedBox(height: VlasneSpacing.sm),
                  OutlinedButton(
                    key: const ValueKey<String>('welcome_exit_button'),
                    onPressed: _isSubmitting ? null : _handleExit,
                    child: Text(l10n.authExitAction),
                  ),
                ],
                const SizedBox(height: VlasneSpacing.md),
                CheckboxListTile(
                  key: const ValueKey<String>(
                    'welcome_dont_show_again_checkbox',
                  ),
                  value: _dontShowOnStartup,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    l10n.authDontShowOnStartup,
                    style: theme.textTheme.bodyMedium,
                  ),
                  onChanged: _isSubmitting
                      ? null
                      : (bool? value) {
                          setState(() {
                            _checkboxTouched = true;
                            _dontShowOnStartup = value ?? false;
                          });
                        },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
