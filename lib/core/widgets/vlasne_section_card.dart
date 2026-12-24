import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';
import '../theme/vlasne_typography.dart';

/// Standard Material 3 surface card with optional header title, trailing
/// action widget, and consistent internal padding ([VlasneSpacing.lg]).
class VlasneSectionCard extends StatelessWidget {
  /// Creates a [VlasneSectionCard].
  const VlasneSectionCard({
    super.key,
    this.title,
    this.titleStyle,
    this.trailing,
    required this.child,
    this.padding = const EdgeInsets.all(VlasneSpacing.lg),
  });

  /// Optional section header title.
  final String? title;

  /// Optional override for the header title style (defaults to
  /// [VlasneTypography.cardTitle]).
  final TextStyle? titleStyle;

  /// Optional trailing action widget aligned with [title].
  final Widget? trailing;

  /// Main content inside the card.
  final Widget child;

  /// Internal padding around the card body.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final hasHeader = title != null || trailing != null;

    return Card(
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (hasHeader) ...<Widget>[
              Row(
                children: <Widget>[
                  if (title != null)
                    Expanded(
                      child: Text(
                        title!,
                        style: titleStyle ?? VlasneTypography.cardTitle(context),
                      ),
                    )
                  else
                    const Spacer(),
                  ?trailing,
                ],
              ),
              const SizedBox(height: VlasneSpacing.md),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
