import 'package:material_ui/material_ui.dart';

/// Numeric and financial typography helpers using tabular figures so columns
/// of amounts and rates align vertically without layout jitter.
abstract final class VlasneTypography {
  static const List<FontFeature> _tabularFeatures = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  /// Hero Net Worth figure style for the main dashboard card.
  static TextStyle netWorthHero(BuildContext context) {
    final theme = Theme.of(context);
    final base =
        theme.textTheme.displaySmall ??
        const TextStyle(fontSize: 32, height: 1.15);
    return base.copyWith(
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      fontFeatures: _tabularFeatures,
      color: theme.colorScheme.onSurface,
    );
  }

  /// Primary prominent monetary figure style (e.g. account balance totals).
  static TextStyle amountLarge(BuildContext context) {
    final theme = Theme.of(context);
    final base =
        theme.textTheme.headlineSmall ??
        const TextStyle(fontSize: 24, height: 1.2);
    return base.copyWith(
      fontWeight: FontWeight.w700,
      fontFeatures: _tabularFeatures,
      color: theme.colorScheme.onSurface,
    );
  }

  /// Standard list-row monetary figure style (e.g. transactions and events).
  static TextStyle amountMedium(BuildContext context) {
    final theme = Theme.of(context);
    final base =
        theme.textTheme.titleMedium ??
        const TextStyle(fontSize: 16, height: 1.3);
    return base.copyWith(
      fontWeight: FontWeight.w600,
      fontFeatures: _tabularFeatures,
      color: theme.colorScheme.onSurface,
    );
  }

  /// Muted secondary monetary style (e.g. base-currency equivalents).
  static TextStyle amountSecondary(BuildContext context) {
    final theme = Theme.of(context);
    final base =
        theme.textTheme.bodySmall ??
        const TextStyle(fontSize: 12, height: 1.3);
    return base.copyWith(
      fontWeight: FontWeight.w500,
      fontFeatures: _tabularFeatures,
      color: theme.colorScheme.onSurfaceVariant,
    );
  }
}
