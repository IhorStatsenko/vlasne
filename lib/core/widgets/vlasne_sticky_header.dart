import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';

/// Shared compact height for action buttons placed inside pinned page headers.
const double kVlasneHeaderButtonHeight = 36;

/// Returns a compact [ButtonStyle] that keeps header action buttons optically
/// balanced next to the page title.
ButtonStyle vlasneCompactHeaderButtonStyle() {
  return FilledButton.styleFrom(
    minimumSize: const Size(0, kVlasneHeaderButtonHeight),
    maximumSize: const Size(double.infinity, kVlasneHeaderButtonHeight),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
    visualDensity: VisualDensity.compact,
  );
}

/// Shared [SliverPersistentHeaderDelegate] keeping a screen title and optional
/// trailing action controls pinned on the same horizontal line with a solid
/// scaffold background and scroll-aware bottom divider.
class VlasneStickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  /// Creates a [VlasneStickyHeaderDelegate].
  const VlasneStickyHeaderDelegate({
    required this.title,
    required this.titleStyle,
    required this.horizontalPadding,
    required this.topPadding,
    required this.backgroundColor,
    required this.dividerColor,
    this.trailing,
  });

  /// Screen title displayed on the left.
  final String title;

  /// Text style applied to [title].
  final TextStyle? titleStyle;

  /// Horizontal padding matching the page content column.
  final double horizontalPadding;

  /// Top padding inside the pinned header.
  final double topPadding;

  /// Solid background color (typically `theme.scaffoldBackgroundColor`).
  final Color backgroundColor;

  /// Bottom hairline color shown once content scrolls underneath.
  final Color dividerColor;

  /// Optional trailing action button(s) aligned with [title].
  final Widget? trailing;

  static const double _rowHeight = 42;
  static const double _bottomPadding = VlasneSpacing.sm;

  double get _extent => topPadding + _rowHeight + _bottomPadding;

  @override
  double get minExtent => _extent;

  @override
  double get maxExtent => _extent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final showDivider = overlapsContent || shrinkOffset > 0;
    return SizedBox(
      height: _extent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border(
            bottom: BorderSide(
              color: showDivider ? dividerColor : Colors.transparent,
              width: 1,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            topPadding,
            horizontalPadding,
            _bottomPadding,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: titleStyle,
                ),
              ),
              if (trailing != null) ...<Widget>[
                const SizedBox(width: VlasneSpacing.sm),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant VlasneStickyHeaderDelegate oldDelegate) {
    return oldDelegate.title != title ||
        oldDelegate.titleStyle != titleStyle ||
        oldDelegate.horizontalPadding != horizontalPadding ||
        oldDelegate.topPadding != topPadding ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.dividerColor != dividerColor ||
        oldDelegate.trailing != trailing;
  }
}
