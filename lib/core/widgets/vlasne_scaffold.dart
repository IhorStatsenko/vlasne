import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';

/// Destination descriptor used by [VlasneScaffold] for both [NavigationBar]
/// and [NavigationRail].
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

  /// Localized label shown below the icon.
  final String label;
}

/// Adaptive page shell providing responsive navigation (`NavigationRail` on
/// wide screens `>= 840dp`, `NavigationBar` on narrower screens), a centered
/// `1200dp` max-width content column, optional top status banner, and a
/// `CustomScrollView` body safe against mobile landscape overflow.
class VlasneScaffold extends StatelessWidget {
  /// Creates a [VlasneScaffold].
  const VlasneScaffold({
    super.key,
    required this.slivers,
    this.destinations = const <VlasneNavDestination>[],
    this.selectedIndex = 0,
    this.onDestinationSelected,
    this.appBar,
    this.floatingActionButton,
    this.banner,
    this.onRefresh,
    this.railLabelType = NavigationRailLabelType.all,
    this.railLeading,
    this.railTrailing,
  });

  /// Slivers rendered inside the primary [CustomScrollView].
  final List<Widget> slivers;

  /// Navigation destinations; when at least 2 are supplied, adaptive
  /// navigation is rendered automatically.
  final List<VlasneNavDestination> destinations;

  /// Active index within [destinations].
  final int selectedIndex;

  /// Callback invoked when the user selects a destination.
  final ValueChanged<int>? onDestinationSelected;

  /// Optional top application bar.
  final PreferredSizeWidget? appBar;

  /// Optional floating action button.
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

    Widget scrollContent = CustomScrollView(
      physics: onRefresh != null
          ? const AlwaysScrollableScrollPhysics()
          : null,
      slivers: slivers,
    );

    if (onRefresh != null) {
      scrollContent = RefreshIndicator(
        onRefresh: onRefresh!,
        child: scrollContent,
      );
    }

    final centeredBody = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: VlasneBreakpoints.maxContentWidth,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (banner != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  VlasneSpacing.lg,
                  VlasneSpacing.sm,
                  VlasneSpacing.lg,
                  0,
                ),
                child: banner!,
              ),
            Expanded(child: scrollContent),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: !isExpanded && hasNavigation
          ? NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
              destinations: destinations
                  .map(
                    (d) => NavigationDestination(
                      icon: d.icon,
                      selectedIcon: d.selectedIcon ?? d.icon,
                      label: d.label,
                    ),
                  )
                  .toList(growable: false),
            )
          : null,
      body: SafeArea(
        child: isExpanded && hasNavigation
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  NavigationRail(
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
                  const VerticalDivider(width: 1, thickness: 1),
                  Expanded(child: centeredBody),
                ],
              )
            : centeredBody,
      ),
    );
  }
}
