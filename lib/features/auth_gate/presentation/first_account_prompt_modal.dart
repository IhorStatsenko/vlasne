import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';

/// Opens the clean prompt modal displayed on top of `DashboardScreen` after a
/// very first Google Sign-In creates a brand-new `vlasne_backup_v1.json` file.
///
/// Returns `true` if the user wants to create their first account, or `false`
/// if they dismissed to the dashboard.
Future<bool?> showFirstAccountPromptModal(BuildContext context) {
  if (kIsWeb) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: VlasneBreakpoints.modalMaxWidth,
            ),
            child: const FirstAccountPromptModal(),
          ),
        );
      },
    );
  }

  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: false,
    enableDrag: false,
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
        child: const FirstAccountPromptModal(),
      );
    },
  );
}

/// Prompt modal asking a brand-new user whether to create their first account.
class FirstAccountPromptModal extends StatelessWidget {
  /// Creates a [FirstAccountPromptModal].
  const FirstAccountPromptModal({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
                    padding: const EdgeInsets.all(VlasneSpacing.md),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(VlasneRadii.card),
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_outlined,
                      size: 28,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: VlasneSpacing.lg),
                Text(
                  l10n.authFirstAccountPromptTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: VlasneSpacing.sm),
                Text(
                  l10n.authFirstAccountPromptBody,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: VlasneSpacing.xl),
                FilledButton.icon(
                  key: const ValueKey<String>(
                    'first_account_prompt_create_button',
                  ),
                  onPressed: () => Navigator.of(context).pop(true),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.welcomeCreateFirstAccountAction),
                ),
                const SizedBox(height: VlasneSpacing.sm),
                OutlinedButton(
                  key: const ValueKey<String>(
                    'first_account_prompt_dismiss_button',
                  ),
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(l10n.welcomeGoToDashboardAction),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
