import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';
import '../theme/vlasne_colors.dart';

/// Destination descriptor used by [VlasneScaffold] for both the mobile
/// floating pill navigation bar and desktop [NavigationRail].
@immutable
class VlasneNavDestination {
  /// Creates a [VlasneNavDestination].
  const VlasneNavDestination({
    required this.icon,
    this.selectedIcon,
    required this.label,
  });

  /// Default icon displayed when the destination is inactive.
  final Widget icon;

  /// Optional icon displayed when the destination is selected.
  final Widget? selectedIcon;

  /// Localized label shown on [NavigationRail] and used for semantics/tooltips.
  final String label;
}

/// Centers a child [sliver] within [maxWidth] inside a full-width
/// [CustomScrollView] so side gutters still receive scroll wheel events and
/// the scrollbar stays flush against the right edge of the viewport.
class VlasneCenteredSliver extends StatelessWidget {
  /// Creates a [VlasneCenteredSliver].
  const VlasneCenteredSliver({
    super.key,
    required this.sliver,
    this.horizontalPadding = 0,
    this.maxWidth = VlasneBreakpoints.maxContentWidth,
  });

  /// Inner sliver whose content width is capped at [maxWidth].
  final Widget sliver;

  /// Additional horizontal padding applied symmetrically on top of centering.
  final double horizontalPadding;

  /// Maximum width of the centered content column.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (BuildContext context, SliverConstraints constraints) {
        final extraSidePadding = math.max(
          0.0,
          (constraints.crossAxisExtent - maxWidth) / 2,
        );
        return SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding + extraSidePadding,
          ),
          sliver: sliver,
        );
      },
    );
  }
}

/// Adaptive page shell providing responsive navigation (`NavigationRail` on
/// wide screens `>= 840dp`, floating pill navigation bar + detached quick
/// action button on narrower screens), a centered `1200dp` max-width content
/// column inside a full-width `CustomScrollView`, optional top status banner,
/// and overflow-safe scrolling for mobile landscape.
class VlasneScaffold extends StatelessWidget {
  /// Creates a [VlasneScaffold].
  const VlasneScaffold({
    super.key,
    required this.slivers,
    this.destinations = const <VlasneNavDestination>[],
    this.selectedIndex = 0,
    this.onDestinationSelected,
    this.onQuickAction,
    this.quickActionTooltip,
    this.appBar,
    this.floatingActionButton,
    this.banner,
    this.onRefresh,
    this.railLabelType = NavigationRailLabelType.all,
    this.railLeading,
    this.railTrailing,
  });

  /// Height reserved at the bottom of the mobile scroll view so the last card
  /// clears the floating navigation pill bar.
  static const double mobileBottomScrollReserve = 100;

  /// Slivers rendered inside the primary [CustomScrollView].
  final List<Widget> slivers;

  /// Navigation destinations; when at least 2 are supplied, adaptive
  /// navigation is rendered automatically.
  final List<VlasneNavDestination> destinations;

  /// Active index within [destinations].
  final int selectedIndex;

  /// Callback invoked when the user selects a destination.
  final ValueChanged<int>? onDestinationSelected;

  /// Callback invoked by the mobile detached `56x56` circular `+` button.
  final VoidCallback? onQuickAction;

  /// Optional tooltip/semantic label for the quick-action `+` button.
  final String? quickActionTooltip;

  /// Optional top application bar.
  final PreferredSizeWidget? appBar;

  /// Optional floating action button (used only when floating nav is absent).
  final Widget? floatingActionButton;

  /// Optional status banner shown above the scrollable content.
  final Widget? banner;

  /// Optional pull-to-refresh handler wrapping the scroll view.
  final Future<void> Function()? onRefresh;

  /// Label visibility mode for [NavigationRail] on expanded viewports.
  final NavigationRailLabelType railLabelType;

  /// Optional leading widget in the [NavigationRail].
  final Widget? railLeading;

  /// Optional trailing widget in the [NavigationRail].
  final Widget? railTrailing;

  @override
  Widget build(BuildContext context) {
    final isExpanded =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;
    final hasNavigation = destinations.length >= 2;
    final showMobileFloatingBar = !isExpanded && hasNavigation;

    final effectiveSlivers = <Widget>[
      for (final sliver in slivers) VlasneCenteredSliver(sliver: sliver),
      if (showMobileFloatingBar)
        SliverPadding(
          padding: EdgeInsets.only(
            bottom:
                mobileBottomScrollReserve + MediaQuery.paddingOf(context).bottom,
          ),
        ),
    ];

    Widget scrollContent = CustomScrollView(
      physics: onRefresh != null
          ? const AlwaysScrollableScrollPhysics()
          : null,
      slivers: effectiveSlivers,
    );

    if (onRefresh != null) {
      scrollContent = RefreshIndicator(
        onRefresh: onRefresh!,
        child: scrollContent,
      );
    }

    final mainContent = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (banner != null)
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: VlasneBreakpoints.maxContentWidth,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  VlasneSpacing.lg,
                  VlasneSpacing.sm,
                  VlasneSpacing.lg,
                  0,
                ),
                child: banner!,
              ),
            ),
          ),
        Expanded(child: scrollContent),
      ],
    );

    final Widget bodyContent;
    if (isExpanded && hasNavigation) {
      bodyContent = SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: NavigationRail(
                        selectedIndex: selectedIndex,
                        onDestinationSelected: onDestinationSelected,
                        labelType: railLabelType,
                        leading: railLeading,
                        trailing: railTrailing,
                        destinations: destinations
                            .map(
                              (d) => NavigationRailDestination(
                                icon: d.icon,
                                selectedIcon: d.selectedIcon ?? d.icon,
                                label: Text(d.label),
                              ),
                            )
                            .toList(growable: false),
                      ),
                    ),
                  ),
                );
              },
            ),
            const VerticalDivider(width: 1, thickness: 1),
            Expanded(child: mainContent),
          ],
        ),
      );
    } else if (showMobileFloatingBar) {
      bodyContent = Stack(
        children: <Widget>[
          SafeArea(
            bottom: false,
            child: mainContent,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  VlasneSpacing.lg,
                  0,
                  VlasneSpacing.lg,
                  VlasneSpacing.lg,
                ),
                child: _FloatingMobileNavRow(
                  destinations: destinations,
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                  onQuickAction: onQuickAction,
                  quickActionTooltip: quickActionTooltip,
                ),
              ),
            ),
          ),
        ],
      );
    } else {
      bodyContent = SafeArea(child: mainContent);
    }

    return Scaffold(
      appBar: appBar,
      floatingActionButton: showMobileFloatingBar ? null : floatingActionButton,
      body: bodyContent,
    );
  }
}

class _FloatingMobileNavRow extends StatelessWidget {
  const _FloatingMobileNavRow({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.onQuickAction,
    this.quickActionTooltip,
  });

  final List<VlasneNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int>? onDestinationSelected;
  final VoidCallback? onQuickAction;
  final String? quickActionTooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colors = context.vlasneColors;
    final barSurface = isDark
        ? const Color(0xFF1F2630)
        : const Color(0xFFFFFFFF);
    final shadowColor = isDark
        ? Colors.black.withValues(alpha: 0.45)
        : const Color(0xFF0B1C30).withValues(alpha: 0.10);

    final boxShadows = <BoxShadow>[
      BoxShadow(
        color: shadowColor,
        blurRadius: 16,
        offset: const Offset(0, 4),
      ),
    ];

    return Row(
      children: <Widget>[
        Expanded(
          child: Container(
            key: const ValueKey<String>('vlasne_floating_nav_bar'),
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: VlasneSpacing.sm),
            decoration: BoxDecoration(
              color: barSurface.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(VlasneRadii.pill),
              border: Border.all(color: colors.cardBorder),
              boxShadow: boxShadows,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List<Widget>.generate(destinations.length, (int index) {
                final destination = destinations[index];
                final isSelected = index == selectedIndex;
                return Expanded(
                  child: Semantics(
                    label: destination.label,
                    selected: isSelected,
                    button: true,
                    child: Tooltip(
                      message: destination.label,
                      child: InkWell(
                        onTap: onDestinationSelected == null
                            ? null
                            : () => onDestinationSelected!(index),
                        borderRadius: BorderRadius.circular(VlasneRadii.pill),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          curve: Curves.easeOut,
                          height: 40,
                          margin: const EdgeInsets.symmetric(
                            horizontal: VlasneSpacing.xs / 2,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? theme.colorScheme.primaryContainer
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(
                              VlasneRadii.pill,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: IconTheme(
                            data: IconThemeData(
                              size: 20,
                              color: isSelected
                                  ? theme.colorScheme.onPrimaryContainer
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                            child: isSelected
                                ? (destination.selectedIcon ?? destination.icon)
                                : destination.icon,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
        if (onQuickAction != null) ...<Widget>[
          const SizedBox(width: VlasneSpacing.sm),
          Semantics(
            label: quickActionTooltip ?? 'Quick action',
            button: true,
            child: Tooltip(
              message: quickActionTooltip ?? '',
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  key: const ValueKey<String>('vlasne_quick_action_button'),
                  onTap: onQuickAction,
                  borderRadius: BorderRadius.circular(VlasneRadii.pill),
                  child: Ink(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: barSurface.withValues(alpha: 0.96),
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.cardBorder),
                      boxShadow: boxShadows,
                    ),
                    child: Icon(
                      Icons.add,
                      size: 24,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
