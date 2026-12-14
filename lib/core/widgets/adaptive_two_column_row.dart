import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';

/// Arranges [first] and [second] side-by-side in a 2-column [Row] when the
/// available width is at least [VlasneBreakpoints.expanded] (`840dp`), or
/// stacks them vertically in a [Column] on narrower viewports.
class AdaptiveTwoColumnRow extends StatelessWidget {
  /// Creates an [AdaptiveTwoColumnRow].
  const AdaptiveTwoColumnRow({
    super.key,
    required this.first,
    required this.second,
    this.spacing = VlasneSpacing.lg,
  });

  /// First (left on wide screens, top on narrow screens) child widget.
  final Widget first;

  /// Second (right on wide screens, bottom on narrow screens) child widget.
  final Widget second;

  /// Horizontal (row) or vertical (column) gap between [first] and [second].
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth >= VlasneBreakpoints.expanded) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(child: first),
              SizedBox(width: spacing),
              Expanded(child: second),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            first,
            SizedBox(height: spacing),
            second,
          ],
        );
      },
    );
  }
}
