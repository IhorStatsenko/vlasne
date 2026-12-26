import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_tokens.dart';

/// Opens an adaptive form modal following `GEMINI.md` conventions:
/// - On Web (`kIsWeb`), displays a centered [Dialog] constrained to
///   [VlasneBreakpoints.modalMaxWidth] (`480dp`).
/// - On Mobile (`!kIsWeb`), displays a keyboard-aware modal bottom sheet.
///
/// Always isolates keyboard focus traversal inside the modal via [FocusScope]
/// and [FocusTraversalGroup].
Future<T?> showAdaptiveFormModal<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
}) {
  Widget buildContent(BuildContext modalContext) {
    final l10n = AppLocalizations.of(modalContext);
    final textTheme = Theme.of(modalContext).textTheme;
    const innerPadding = VlasneSpacing.lg;

    return FocusScope(
      autofocus: true,
      child: FocusTraversalGroup(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.fromLTRB(
                innerPadding,
                VlasneSpacing.md,
                VlasneSpacing.sm,
                VlasneSpacing.sm,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      title,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l10n?.closeAction,
                    onPressed: () => Navigator.of(modalContext).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(innerPadding),
                child: builder(modalContext),
              ),
            ),
          ],
        ),
      ),
    );
  }

  if (kIsWeb) {
    return showDialog<T>(
      context: context,
      builder: (BuildContext dialogContext) {
        final isNarrow = MediaQuery.sizeOf(dialogContext).width < 480;
        return Dialog(
          clipBehavior: Clip.antiAlias,
          insetPadding: isNarrow
              ? const EdgeInsets.symmetric(
                  horizontal: VlasneSpacing.md,
                  vertical: VlasneSpacing.xl,
                )
              : const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: VlasneBreakpoints.modalMaxWidth,
            ),
            child: buildContent(dialogContext),
          ),
        );
      },
    );
  }

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetContext) {
      final bottomInset = math.max(
        MediaQuery.viewInsetsOf(sheetContext).bottom,
        math.max(
          MediaQuery.viewPaddingOf(sheetContext).bottom,
          MediaQuery.paddingOf(sheetContext).bottom,
        ),
      );
      return Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: buildContent(sheetContext),
      );
    },
  );
}
