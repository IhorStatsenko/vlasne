import 'dart:math' as math;

import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../core/theme/vlasne_typography.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../cash_flow/domain/cash_flow_models.dart';
import '../../fx_rates/providers/fx_rates_providers.dart';
import '../../fx_rates/widgets/currency_rates_card.dart';
import '../../sync/providers/sync_providers.dart';
import 'dashboard_state_provider.dart';

/// Main Net Worth & Cash Flow dashboard screen (Module 02_02).
class DashboardScreen extends ConsumerWidget {
  /// Creates a [DashboardScreen].
  const DashboardScreen({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.onQuickAction,
    this.onAddOperation,
    this.banner,
    this.appBar,
    this.railLeading,
    this.railTrailing,
  });

  /// Root navigation destinations passed to [VlasneScaffold].
  final List<VlasneNavDestination> destinations;

  /// Active navigation destination index.
  final int selectedIndex;

  /// Callback to switch navigation tabs (e.g. from "View all" links).
  final ValueChanged<int> onDestinationSelected;

  /// Callback invoked by the mobile detached `+` quick-action button.
  final VoidCallback? onQuickAction;

  /// Callback invoked by the desktop header `Add Operation` CTA.
  final VoidCallback? onAddOperation;

  /// Optional top sync/connectivity status banner.
  final Widget? banner;

  /// Optional mobile app bar.
  final PreferredSizeWidget? appBar;

  /// Optional leading widget in the desktop [NavigationRail].
  final Widget? railLeading;

  /// Optional trailing widget in the desktop [NavigationRail].
  final Widget? railTrailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final dashboard = ref.watch(dashboardStateProvider);
    final baseCurrency = ref.watch(baseCurrencyProvider);
    final summary = ref.watch(dashboardSummaryProvider);
    final notifier = ref.read(dashboardStateProvider.notifier);
    final fxNotifier = ref.read(fxRatesControllerProvider.notifier);
    final fxConverter = ref.watch(fxConverterProvider);
    final usdToUah = fxConverter?.usdToUah ?? Decimal.one;
    final eurToUah = fxConverter?.eurToUah ?? Decimal.one;
    final isDesktopGrid =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.dashboardDesktop;
    final isExpanded =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;

    Future<void> refreshRates() async {
      await fxNotifier.refresh(force: true);
    }

    Future<void> selectBaseCurrency(BaseCurrency currency) async {
      if (currency == baseCurrency) return;
      await ref.read(userSettingsProvider.notifier).updateBaseCurrency(currency);
      ref.read(syncControllerProvider.notifier).schedulePush();
    }

    final heroCard = _NetWorthHeroCard(
      key: const ValueKey<String>('dashboard_hero_card'),
      baseCurrency: baseCurrency,
      summary: summary,
      onBaseCurrencySelected: selectBaseCurrency,
      onOpenFilter: () => _showAssetFilterModal(context),
    );

    final capitalCard = _CapitalStructureCard(
      key: const ValueKey<String>('dashboard_capital_card'),
      baseCurrency: baseCurrency,
      secondaryCurrencyCode: summary.secondaryCurrencyCode,
      breakdown: summary.breakdown,
    );

    const ratesCard = CurrencyRatesCard(
      key: ValueKey<String>('dashboard_rates_card'),
    );

    final upcomingCard = _UpcomingCashFlowCard(
      key: const ValueKey<String>('dashboard_upcoming_card'),
      events: dashboard.upcomingCashFlow,
      baseCurrency: baseCurrency,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
      onConfirm: notifier.confirmCashFlowEvent,
      onViewAll: () => onDestinationSelected(2),
    );

    final recentCard = _RecentOperationsCard(
      key: const ValueKey<String>('dashboard_recent_card'),
      operations: summary.recentOperations,
      baseCurrency: baseCurrency,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
      onViewAll: () => onDestinationSelected(1),
    );

    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final pagePadding = isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg;

    return VlasneScaffold(
      appBar: appBar,
      destinations: destinations,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      onQuickAction: onQuickAction,
      quickActionTooltip: l10n.quickActionTitle,
      banner: banner,
      railLeading: railLeading,
      railTrailing: railTrailing,
      onRefresh: refreshRates,
      slivers: <Widget>[
        SliverPersistentHeader(
          pinned: true,
          delegate: VlasneStickyHeaderDelegate(
            title: l10n.dashboardTitle,
            titleStyle: (isDesktopGrid
                    ? theme.textTheme.headlineMedium
                    : theme.textTheme.titleLarge)
                ?.copyWith(fontWeight: FontWeight.w700),
            horizontalPadding: pagePadding,
            topPadding: pagePadding,
            backgroundColor: theme.scaffoldBackgroundColor,
            dividerColor: colors.cardBorder,
            trailing: isExpanded
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton.outlined(
                        tooltip: l10n.refreshAction,
                        style: IconButton.styleFrom(
                          minimumSize: const Size.square(
                            kVlasneHeaderButtonHeight,
                          ),
                          maximumSize: const Size.square(
                            kVlasneHeaderButtonHeight,
                          ),
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: refreshRates,
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                      ),
                      if (onAddOperation != null) ...<Widget>[
                        const SizedBox(width: VlasneSpacing.sm),
                        FilledButton.icon(
                          style: vlasneCompactHeaderButtonStyle(),
                          onPressed: onAddOperation,
                          icon: const Icon(Icons.add, size: 18),
                          label: Text(
                            l10n.addOperationAction,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  )
                : null,
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            pagePadding,
            0,
            pagePadding,
            pagePadding,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  l10n.netWorthSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(
                  height: isDesktopGrid ? VlasneSpacing.xl : VlasneSpacing.lg,
                ),
                if (isDesktopGrid) ...<Widget>[
                  // Desktop/Tablet (>= 768px):
                  // Row 1: ~67% Net Worth (flex: 2) / ~33% Currency Rates (flex: 1)
                  IntrinsicHeight(
                    key: const ValueKey<String>('dashboard_desktop_row_1'),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Expanded(flex: 2, child: heroCard),
                        const SizedBox(width: VlasneSpacing.lg),
                        Expanded(flex: 1, child: ratesCard),
                      ],
                    ),
                  ),
                  const SizedBox(height: VlasneSpacing.lg),
                  // Row 2: 50% Capital Structure / 50% Cash Flow + Recent Operations
                  Row(
                    key: const ValueKey<String>('dashboard_desktop_row_2'),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(child: capitalCard),
                      const SizedBox(width: VlasneSpacing.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            upcomingCard,
                            const SizedBox(height: VlasneSpacing.lg),
                            recentCard,
                          ],
                        ),
                      ),
                    ],
                  ),
                ] else ...<Widget>[
                  // Mobile (< 768px): Hero -> Capital Structure -> Upcoming ->
                  // Recent Operations -> Currency Rates strictly at bottom.
                  heroCard,
                  const SizedBox(height: VlasneSpacing.lg),
                  capitalCard,
                  const SizedBox(height: VlasneSpacing.lg),
                  upcomingCard,
                  const SizedBox(height: VlasneSpacing.lg),
                  recentCard,
                  const SizedBox(height: VlasneSpacing.lg),
                  ratesCard,
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showAssetFilterModal(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return showAdaptiveFormModal<void>(
      context: context,
      title: l10n.filterAssetsModalTitle,
      builder: (BuildContext modalContext) {
        return Consumer(
          builder: (BuildContext context, WidgetRef ref, _) {
            final state = ref.watch(dashboardStateProvider);
            final notifier = ref.read(dashboardStateProvider.notifier);
            final localizations = AppLocalizations.of(context)!;

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  localizations.filterAssetsModalHint,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: VlasneSpacing.md),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    _categoryLabel(
                      localizations,
                      CapitalCategoryKey.liquidAccounts,
                    ),
                  ),
                  value: state.includeLiquidAccounts,
                  onChanged: (_) => notifier.toggleCategoryInclusion(
                    CapitalCategoryKey.liquidAccounts,
                  ),
                ),
                for (final entry in state.categories)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(_categoryLabel(localizations, entry.key)),
                    value: entry.included,
                    onChanged: (_) => notifier.toggleCategoryInclusion(
                      entry.key,
                    ),
                  ),
                const SizedBox(height: VlasneSpacing.md),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton(
                    onPressed: () => Navigator.of(modalContext).pop(),
                    child: Text(localizations.closeAction),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _NetWorthHeroCard extends StatelessWidget {
  const _NetWorthHeroCard({
    super.key,
    required this.baseCurrency,
    required this.summary,
    required this.onBaseCurrencySelected,
    required this.onOpenFilter,
  });

  final BaseCurrency baseCurrency;
  final DashboardSummary summary;
  final ValueChanged<BaseCurrency> onBaseCurrencySelected;
  final VoidCallback onOpenFilter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final isFiltered =
        summary.includedAssetCount < summary.totalAssetCount;
    final filterText = isFiltered
        ? l10n.netWorthFilterIndicator(
            summary.includedAssetCount,
            summary.totalAssetCount,
          )
        : l10n.netWorthAllIncluded(summary.totalAssetCount);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(VlasneSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            // Top row: unified widget title + currency switcher pill (same on Desktop & Mobile).
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: VlasneSpacing.md,
              runSpacing: VlasneSpacing.sm,
              children: <Widget>[
                Text(
                  l10n.netWorthTitle,
                  style: VlasneTypography.cardTitle(context),
                ),
                _CurrencyPillSwitcher(
                  selected: baseCurrency,
                  onSelected: onBaseCurrencySelected,
                ),
              ],
            ),
            const SizedBox(height: VlasneSpacing.lg),
            // Middle row: primary tabular amount + approximate equivalent below.
            MoneyAmountText(
              amount: summary.netWorthInBase,
              currencyCode: baseCurrency.code,
              equivalentAmount: summary.equivalentNetWorth,
              equivalentCurrency: summary.secondaryCurrencyCode,
              style: VlasneTypography.netWorthHero(context),
              equivalentStyle: VlasneTypography.amountMedium(context).copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: VlasneSpacing.lg),
            // Bottom row: inclusion filter badge (plus optional 30d delta pill when provided).
            Wrap(
              alignment: WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: VlasneSpacing.sm,
              runSpacing: VlasneSpacing.sm,
              children: <Widget>[
                InkWell(
                  key: const ValueKey<String>('dashboard_filter_button'),
                  onTap: onOpenFilter,
                  borderRadius: BorderRadius.circular(VlasneRadii.pill),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: VlasneSpacing.md,
                      vertical: VlasneSpacing.xs + 2,
                    ),
                    decoration: BoxDecoration(
                      color: isFiltered
                          ? colors.pendingContainer
                          : theme.colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(VlasneRadii.pill),
                      border: Border.all(
                        color: isFiltered
                            ? colors.pending.withValues(alpha: 0.4)
                            : colors.cardBorder,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.filter_list_rounded,
                          size: 16,
                          color: isFiltered
                              ? colors.pending
                              : theme.colorScheme.primary,
                        ),
                        const SizedBox(width: VlasneSpacing.xs),
                        Flexible(
                          child: Text(
                            filterText,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: isFiltered
                                  ? colors.pending
                                  : theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrencyPillSwitcher extends StatelessWidget {
  const _CurrencyPillSwitcher({
    required this.selected,
    required this.onSelected,
  });

  final BaseCurrency selected;
  final ValueChanged<BaseCurrency> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.vlasneColors;

    return Container(
      padding: const EdgeInsets.all(VlasneSpacing.xs),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(VlasneRadii.pill),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: BaseCurrency.values.map((BaseCurrency currency) {
          final isSelected = currency == selected;
          return Semantics(
            selected: isSelected,
            button: true,
            child: InkWell(
              key: ValueKey<String>('currency_switcher_${currency.code}'),
              onTap: () => onSelected(currency),
              borderRadius: BorderRadius.circular(VlasneRadii.pill),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                padding: const EdgeInsets.symmetric(
                  horizontal: VlasneSpacing.md,
                  vertical: VlasneSpacing.xs + 2,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(VlasneRadii.pill),
                ),
                child: Text(
                  currency.code,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? theme.colorScheme.onPrimary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          );
        }).toList(growable: false),
      ),
    );
  }
}

class _CapitalStructureCard extends StatelessWidget {
  const _CapitalStructureCard({
    super.key,
    required this.baseCurrency,
    required this.secondaryCurrencyCode,
    required this.breakdown,
  });

  final BaseCurrency baseCurrency;
  final String secondaryCurrencyCode;
  final List<CapitalBreakdownItem> breakdown;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final assetItems = breakdown
        .where((item) => item.key != CapitalCategoryKey.loans)
        .toList(growable: false);
    CapitalBreakdownItem? loansItem;
    for (final item in breakdown) {
      if (item.key == CapitalCategoryKey.loans) {
        loansItem = item;
        break;
      }
    }

    return VlasneSectionCard(
      title: l10n.capitalStructureTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Center(
            child: _CapitalDonutChart(
              key: const ValueKey<String>('capital_donut_chart'),
              items: assetItems,
              centerLabel: l10n.categoriesCountLabel(assetItems.length),
            ),
          ),
          const SizedBox(height: VlasneSpacing.lg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final columns = constraints.maxWidth >= 360 ? 2 : 1;
              final tileWidth = columns == 1
                  ? constraints.maxWidth
                  : (constraints.maxWidth -
                            (VlasneSpacing.sm * (columns - 1))) /
                        columns;

              return Wrap(
                spacing: VlasneSpacing.sm,
                runSpacing: VlasneSpacing.sm,
                children: assetItems.map((CapitalBreakdownItem item) {
                  return SizedBox(
                    width: tileWidth,
                    child: _CapitalBreakdownTile(
                      item: item,
                      baseCurrencyCode: baseCurrency.code,
                      secondaryCurrencyCode: secondaryCurrencyCode,
                    ),
                  );
                }).toList(growable: false),
              );
            },
          ),
          if (loansItem != null) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            const Divider(height: 1),
            const SizedBox(height: VlasneSpacing.md),
            _LoansLiabilityRow(
              key: const ValueKey<String>('capital_loans_row'),
              item: loansItem,
              baseCurrencyCode: baseCurrency.code,
              secondaryCurrencyCode: secondaryCurrencyCode,
            ),
          ],
        ],
      ),
    );
  }
}

/// Okabe–Ito colorblind-safe palette for Capital Structure categories.
Color _categoryColor(BuildContext context, CapitalCategoryKey key) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return switch (key) {
    CapitalCategoryKey.liquidAccounts =>
      isDark ? const Color(0xFF4DB6AC) : const Color(0xFF0F4C5C),
    CapitalCategoryKey.deposits => const Color(0xFF0072B2),
    CapitalCategoryKey.ovdp => const Color(0xFF56B4E9),
    CapitalCategoryKey.stocks => const Color(0xFFE69F00),
    CapitalCategoryKey.crypto => const Color(0xFFCC79A7),
    CapitalCategoryKey.loans => const Color(0xFFD55E00),
  };
}

class _CapitalDonutChart extends StatelessWidget {
  const _CapitalDonutChart({
    super.key,
    required this.items,
    required this.centerLabel,
  });

  final List<CapitalBreakdownItem> items;
  final String centerLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var totalPositive = Decimal.zero;
    for (final item in items) {
      if (item.included && item.amountInBase > Decimal.zero) {
        totalPositive = DecimalUtils.add(totalPositive, item.amountInBase);
      }
    }

    final segments = <_DonutSegment>[];
    if (totalPositive > Decimal.zero) {
      for (final item in items) {
        if (item.included && item.amountInBase > Decimal.zero) {
          final fraction = DecimalUtils.divide(
            item.amountInBase,
            totalPositive,
            scale: 6,
          );
          segments.add(
            _DonutSegment(
              fraction: fraction.toDouble(),
              color: _categoryColor(context, item.key),
            ),
          );
        }
      }
    }

    return SizedBox(
      width: 176,
      height: 176,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          CustomPaint(
            size: const Size.square(176),
            painter: _DonutChartPainter(
              segments: segments,
              trackColor: theme.colorScheme.surfaceContainerHigh,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: VlasneSpacing.xl),
            child: Text(
              centerLabel,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutSegment {
  const _DonutSegment({
    required this.fraction,
    required this.color,
  });

  final double fraction;
  final Color color;
}

class _DonutChartPainter extends CustomPainter {
  const _DonutChartPainter({
    required this.segments,
    required this.trackColor,
  });

  final List<_DonutSegment> segments;
  final Color trackColor;

  static const double _strokeWidth = 22;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - _strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth
      ..isAntiAlias = true;
    canvas.drawCircle(center, radius, trackPaint);

    if (segments.isEmpty) {
      return;
    }

    var startAngle = -math.pi / 2;
    const fullCircle = math.pi * 2;
    final gapAngle = segments.length > 1 ? 0.035 : 0.0;

    for (final segment in segments) {
      final rawSweep = segment.fraction * fullCircle;
      if (rawSweep <= 0) {
        continue;
      }
      final sweep = math.max(0.01, rawSweep - gapAngle);
      final paint = Paint()
        ..color = segment.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokeWidth
        ..strokeCap = StrokeCap.butt
        ..isAntiAlias = true;
      canvas.drawArc(
        rect,
        startAngle + (gapAngle / 2),
        sweep,
        false,
        paint,
      );
      startAngle += rawSweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    if (oldDelegate.trackColor != trackColor ||
        oldDelegate.segments.length != segments.length) {
      return true;
    }
    for (var i = 0; i < segments.length; i++) {
      if (oldDelegate.segments[i].fraction != segments[i].fraction ||
          oldDelegate.segments[i].color != segments[i].color) {
        return true;
      }
    }
    return false;
  }
}

class _CapitalBreakdownTile extends StatelessWidget {
  const _CapitalBreakdownTile({
    required this.item,
    required this.baseCurrencyCode,
    required this.secondaryCurrencyCode,
  });

  final CapitalBreakdownItem item;
  final String baseCurrencyCode;
  final String secondaryCurrencyCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final dotColor = _categoryColor(context, item.key);

    return Opacity(
      opacity: item.included ? 1.0 : 0.55,
      child: Container(
        padding: const EdgeInsets.all(VlasneSpacing.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(VlasneRadii.input),
          border: Border.all(color: colors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: VlasneSpacing.sm),
                Expanded(
                  child: Text(
                    _categoryLabel(l10n, item.key),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: VlasneSpacing.xs),
                Text(
                  item.included
                      ? '${item.sharePercent}%'
                      : l10n.excludedFromNetWorthBadge,
                  style: VlasneTypography.amountSecondary(context).copyWith(
                    color: item.included
                        ? theme.colorScheme.onSurfaceVariant
                        : theme.colorScheme.outline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: VlasneSpacing.sm),
            MoneyAmountText(
              amount: item.amountInBase,
              currencyCode: baseCurrencyCode,
              equivalentAmount: item.equivalentAmount,
              equivalentCurrency: secondaryCurrencyCode,
              tone: item.amountInBase < Decimal.zero
                  ? MoneyTone.expense
                  : MoneyTone.neutral,
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    );
  }
}

class _LoansLiabilityRow extends StatelessWidget {
  const _LoansLiabilityRow({
    super.key,
    required this.item,
    required this.baseCurrencyCode,
    required this.secondaryCurrencyCode,
  });

  final CapitalBreakdownItem item;
  final String baseCurrencyCode;
  final String secondaryCurrencyCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final dotColor = _categoryColor(context, CapitalCategoryKey.loans);

    return Opacity(
      opacity: item.included ? 1.0 : 0.55,
      child: Container(
        padding: const EdgeInsets.all(VlasneSpacing.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(VlasneRadii.input),
          border: Border.all(color: colors.cardBorder),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: VlasneSpacing.sm),
            Expanded(
              child: Text(
                _categoryLabel(l10n, item.key),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: VlasneSpacing.sm),
            MoneyAmountText(
              amount: item.amountInBase,
              currencyCode: baseCurrencyCode,
              equivalentAmount: item.equivalentAmount,
              equivalentCurrency: secondaryCurrencyCode,
              tone: item.amountInBase < Decimal.zero
                  ? MoneyTone.expense
                  : MoneyTone.neutral,
              textAlign: TextAlign.end,
            ),
          ],
        ),
      ),
    );
  }
}

class _UpcomingCashFlowCard extends StatelessWidget {
  const _UpcomingCashFlowCard({
    super.key,
    required this.events,
    required this.baseCurrency,
    required this.usdToUah,
    required this.eurToUah,
    required this.onConfirm,
    required this.onViewAll,
  });

  final List<CashFlowEventModel> events;
  final BaseCurrency baseCurrency;
  final Decimal usdToUah;
  final Decimal eurToUah;
  final ValueChanged<String> onConfirm;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final hasPending = events.any(
      (e) => e.status == CashFlowStatus.pendingConfirmation,
    );

    return VlasneSectionCard(
      title: l10n.upcomingCashFlowTitle,
      trailing: TextButton(
        onPressed: onViewAll,
        child: Text(l10n.viewAllAction),
      ),
      child: events.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: VlasneSpacing.md),
              child: Text(
                l10n.noUpcomingCashFlow,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (hasPending) ...<Widget>[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: VlasneSpacing.sm,
                        vertical: VlasneSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: colors.pendingContainer,
                        borderRadius: BorderRadius.circular(VlasneRadii.pill),
                      ),
                      child: Text(
                        l10n.pendingConfirmationBadge,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.pending,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: VlasneSpacing.sm),
                ],
                for (var i = 0; i < events.length; i++) ...<Widget>[
                  if (i > 0) const SizedBox(height: VlasneSpacing.sm),
                  _UpcomingCashFlowTile(
                    event: events[i],
                    baseCurrency: baseCurrency,
                    usdToUah: usdToUah,
                    eurToUah: eurToUah,
                    onConfirm: onConfirm,
                  ),
                ],
              ],
            ),
    );
  }
}

class _UpcomingCashFlowTile extends StatelessWidget {
  const _UpcomingCashFlowTile({
    required this.event,
    required this.baseCurrency,
    required this.usdToUah,
    required this.eurToUah,
    required this.onConfirm,
  });

  final CashFlowEventModel event;
  final BaseCurrency baseCurrency;
  final Decimal usdToUah;
  final Decimal eurToUah;
  final ValueChanged<String> onConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final isPending = event.status == CashFlowStatus.pendingConfirmation;
    final isCompleted = event.status == CashFlowStatus.completed;
    final secondaryCurrency = FxConversionUtils.secondaryCurrencyFor(
      primaryCurrency: event.currencyCode,
      baseCurrency: baseCurrency,
    );
    final equivalent = FxConversionUtils.convert(
      amount: event.amount,
      fromCurrency: event.currencyCode,
      toCurrency: secondaryCurrency,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
    );

    final subtitleParts = <String>[
      VlasneFormatters.formatScheduledDate(context, event.scheduledDate),
      if (event.note != null && event.note!.isNotEmpty) event.note!,
    ];

    final confirmButton = isCompleted
        ? null
        : isPending
            ? FilledButton(
                onPressed: () => onConfirm(event.id),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: VlasneSpacing.md,
                    vertical: VlasneSpacing.xs,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(l10n.confirmAction),
              )
            : OutlinedButton(
                onPressed: () => onConfirm(event.id),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: VlasneSpacing.md,
                    vertical: VlasneSpacing.xs,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(l10n.confirmAction),
              );

    return Container(
      padding: const EdgeInsets.all(VlasneSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(VlasneRadii.input),
        border: Border.all(
          color: isPending
              ? colors.pending.withValues(alpha: 0.45)
              : colors.cardBorder,
        ),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final isWideTile = constraints.maxWidth >= 420;
          final mainRow = Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      event.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    const SizedBox(height: VlasneSpacing.xs),
                    Text(
                      subtitleParts.join(' · '),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: VlasneSpacing.sm),
              MoneyAmountText(
                amount: event.amount,
                currencyCode: event.currencyCode,
                equivalentAmount: equivalent,
                equivalentCurrency: secondaryCurrency,
                tone: event.type == CashFlowType.income
                    ? MoneyTone.income
                    : MoneyTone.expense,
                showSign: true,
              ),
              if (isWideTile && confirmButton != null) ...<Widget>[
                const SizedBox(width: VlasneSpacing.sm),
                confirmButton,
              ],
            ],
          );

          if (isWideTile || confirmButton == null) {
            return mainRow;
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              mainRow,
              const SizedBox(height: VlasneSpacing.sm),
              Align(
                alignment: Alignment.centerRight,
                child: confirmButton,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RecentOperationsCard extends StatelessWidget {
  const _RecentOperationsCard({
    super.key,
    required this.operations,
    required this.baseCurrency,
    required this.usdToUah,
    required this.eurToUah,
    required this.onViewAll,
  });

  final List<RecentOperationItem> operations;
  final BaseCurrency baseCurrency;
  final Decimal usdToUah;
  final Decimal eurToUah;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return VlasneSectionCard(
      title: l10n.recentOperationsTitle,
      trailing: TextButton(
        onPressed: onViewAll,
        child: Text(l10n.viewAllAction),
      ),
      child: operations.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: VlasneSpacing.md),
              child: Text(
                l10n.noRecentOperations,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (var i = 0; i < operations.length; i++) ...<Widget>[
                  if (i > 0) const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: VlasneSpacing.sm,
                    ),
                    child: _RecentOperationRow(
                      item: operations[i],
                      baseCurrency: baseCurrency,
                      usdToUah: usdToUah,
                      eurToUah: eurToUah,
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _RecentOperationRow extends StatelessWidget {
  const _RecentOperationRow({
    required this.item,
    required this.baseCurrency,
    required this.usdToUah,
    required this.eurToUah,
  });

  final RecentOperationItem item;
  final BaseCurrency baseCurrency;
  final Decimal usdToUah;
  final Decimal eurToUah;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final tx = item.primaryTransaction;
    final badge = VlasneFormatters.transactionBadgeColors(context, tx.type);
    final isTransfer =
        tx.type == TransactionType.transferOut ||
        tx.type == TransactionType.transferIn;

    final title = isTransfer && item.counterpartyAccountName != null
        ? '${item.accountName} → ${item.counterpartyAccountName}'
        : (tx.note?.isNotEmpty ?? false)
            ? tx.note!
            : switch (tx.type) {
                TransactionType.income => l10n.txTypeIncome,
                TransactionType.expense => l10n.txTypeExpense,
                TransactionType.balanceAdjustment =>
                  l10n.txTypeBalanceAdjustment,
                TransactionType.transferOut ||
                TransactionType.transferIn => l10n.pairedTransferSubtitle,
              };

    final subtitle = isTransfer
        ? '${VlasneFormatters.formatShortDate(context, tx.occurredAt)} · '
              '${l10n.pairedTransferSubtitle}'
        : '${VlasneFormatters.formatShortDate(context, tx.occurredAt)} · '
              '${item.accountName}';

    final Widget amountWidget;
    if (isTransfer && item.counterpartyTransaction != null) {
      final credit = item.counterpartyTransaction!;
      amountWidget = Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          MoneyAmountText(
            amount: tx.signedDelta,
            currencyCode: tx.currencyCode,
            tone: MoneyTone.transfer,
          ),
          Text(
            '→ +${VlasneFormatters.formatInlineAmount(credit.amount, credit.currencyCode)}',
            style: VlasneTypography.amountSecondary(context),
          ),
        ],
      );
    } else {
      final secondaryCurrency = FxConversionUtils.secondaryCurrencyFor(
        primaryCurrency: tx.currencyCode,
        baseCurrency: baseCurrency,
      );
      final equivalent = FxConversionUtils.convert(
        amount: tx.amount,
        fromCurrency: tx.currencyCode,
        toCurrency: secondaryCurrency,
        usdToUah: usdToUah,
        eurToUah: eurToUah,
      );
      amountWidget = MoneyAmountText(
        amount: tx.signedDelta,
        currencyCode: tx.currencyCode,
        equivalentAmount: equivalent,
        equivalentCurrency: secondaryCurrency,
        tone: VlasneFormatters.transactionTone(tx.type, tx.signedDelta),
        showSign: true,
      );
    }

    return Row(
      children: <Widget>[
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: badge.background,
            shape: BoxShape.circle,
          ),
          child: Icon(
            VlasneFormatters.transactionIcon(tx.type),
            size: 18,
            color: badge.foreground,
          ),
        ),
        const SizedBox(width: VlasneSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: VlasneSpacing.sm),
        amountWidget,
      ],
    );
  }
}

String _categoryLabel(AppLocalizations l10n, CapitalCategoryKey key) {
  return switch (key) {
    CapitalCategoryKey.liquidAccounts => l10n.categoryLiquidAccounts,
    CapitalCategoryKey.deposits => l10n.categoryDeposits,
    CapitalCategoryKey.ovdp => l10n.categoryOvdp,
    CapitalCategoryKey.stocks => l10n.categoryStocks,
    CapitalCategoryKey.crypto => l10n.categoryCrypto,
    CapitalCategoryKey.loans => l10n.categoryLoans,
  };
}
