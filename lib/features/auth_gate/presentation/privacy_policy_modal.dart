import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';

/// Opens an internal non-dismissible modal displaying the localized Privacy
/// Policy with a single "Got it" / "Зрозуміло" button.
Future<void> showPrivacyPolicyModal(BuildContext context) {
  if (kIsWeb) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: VlasneBreakpoints.modalMaxWidth,
              maxHeight: 680,
            ),
            child: const PrivacyPolicyModal(),
          ),
        );
      },
    );
  }

  return showModalBottomSheet<void>(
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
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.85,
          ),
          child: const PrivacyPolicyModal(),
        ),
      );
    },
  );
}

/// Internal modal content showing the localized UK/EN Privacy Policy text from
/// `docs/modules/00_03_cloud_accounts_and_security.md`.
class PrivacyPolicyModal extends StatelessWidget {
  /// Creates a [PrivacyPolicyModal].
  const PrivacyPolicyModal({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      child: FocusScope(
        autofocus: true,
        child: FocusTraversalGroup(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  VlasneSpacing.xl,
                  VlasneSpacing.lg,
                  VlasneSpacing.xl,
                  VlasneSpacing.md,
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.privacy_tip_outlined,
                      color: theme.colorScheme.primary,
                      size: 24,
                    ),
                    const SizedBox(width: VlasneSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.authPrivacyPolicyTitle,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(VlasneSpacing.xl),
                  child: SelectableText(
                    l10n.authPrivacyPolicyBody,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(VlasneSpacing.lg),
                child: FilledButton(
                  key: const ValueKey<String>('privacy_policy_got_it_button'),
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.authPrivacyPolicyGotIt),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
