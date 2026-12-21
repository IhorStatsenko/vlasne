import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../core/theme/vlasne_typography.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth_drive/widgets/drive_debug_card.dart';
import '../../cash_flow/domain/cash_flow_models.dart';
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
    final summary = ref.watch(dashboardSummaryProvider);
    final notifier = ref.read(dashboardStateProvider.notifier);
    final isExpanded =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;

    final heroCard = _NetWorthHeroCard(
      key: const ValueKey<String>('dashboard_hero_card'),
      dashboard: dashboard,
      summary: summary,
      onBaseCurrencySelected: notifier.setBaseCurrency,
      onOpenFilter: () => _showAssetFilterModal(context),
    );

    final capitalCard = _CapitalStructureCard(
      key: const ValueKey<String>('dashboard_capital_card'),
      baseCurrency: dashboard.baseCurrency,
      secondaryCurrencyCode: summary.secondaryCurrencyCode,
      breakdown: summary.breakdown,
    );

    final ratesCard = _CurrencyRatesCard(
      key: const ValueKey<String>('dashboard_rates_card'),
      dashboard: dashboard,
      onSourceSelected: notifier.setFxSource,
      onRefresh: notifier.refreshRates,
    );

    final upcomingCard = _UpcomingCashFlowCard(
      key: const ValueKey<String>('dashboard_upcoming_card'),
      events: dashboard.upcomingCashFlow,
      baseCurrency: dashboard.baseCurrency,
      usdToUah: dashboard.usdToUah,
      eurToUah: dashboard.eurToUah,
      onConfirm: notifier.confirmCashFlowEvent,
      onViewAll: () => onDestinationSelected(2),
    );

    final recentCard = _RecentOperationsCard(
      key: const ValueKey<String>('dashboard_recent_card'),
      operations: summary.recentOperations,
      baseCurrency: dashboard.baseCurrency,
      usdToUah: dashboard.usdToUah,
      eurToUah: dashboard.eurToUah,
      onViewAll: () => onDestinationSelected(1),
    );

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
      onRefresh: notifier.refreshRates,
      slivers: <Widget>[
        SliverPadding(
          padding: EdgeInsets.all(
            isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _DashboardHeader(
                  isExpanded: isExpanded,
                  onRefresh: notifier.refreshRates,
                  onAddOperation: onAddOperation,
                ),
                SizedBox(
                  height: isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg,
                ),
                if (isExpanded) ...<Widget>[
                  heroCard,
                  const SizedBox(height: VlasneSpacing.xl),
                  AdaptiveTwoColumnRow(
                    first: capitalCard,
                    second: ratesCard,
                  ),
                  const SizedBox(height: VlasneSpacing.xl),
                  AdaptiveTwoColumnRow(
                    first: upcomingCard,
                    second: recentCard,
                  ),
                  const SizedBox(height: VlasneSpacing.xl),
                  const DriveDebugCard(
                    key: ValueKey<String>('dashboard_drive_debug_card'),
                  ),
                ] else ...<Widget>[
                  // Mobile order: Hero -> Capital Structure -> Upcoming ->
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
                  const SizedBox(height: VlasneSpacing.lg),
                  const DriveDebugCard(
                    key: ValueKey<String>('dashboard_drive_debug_card'),
                  ),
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

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({
    required this.isExpanded,
    required this.onRefresh,
    this.onAddOperation,
  });

  final bool isExpanded;
  final Future<void> Function() onRefresh;
  final VoidCallback? onAddOperation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.dashboardTitle,
                style: (isExpanded
                        ? theme.textTheme.headlineMedium
                        : theme.textTheme.titleLarge)
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: VlasneSpacing.xs),
              Text(
                l10n.netWorthSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (isExpanded) ...<Widget>[
          IconButton.outlined(
            tooltip: l10n.refreshAction,
            onPressed: onRefresh,
            icon: const Icon(Icons.refresh_rounded, size: 20),
          ),
          if (onAddOperation != null) ...<Widget>[
            const SizedBox(width: VlasneSpacing.sm),
            FilledButton.icon(
              onPressed: onAddOperation,
              icon: const Icon(Icons.add, size: 18),
              label: Text(l10n.addOperationAction),
            ),
          ],
        ],
      ],
    );
  }
}

class _NetWorthHeroCard extends StatelessWidget {
  const _NetWorthHeroCard({
    super.key,
    required this.dashboard,
    required this.summary,
    required this.onBaseCurrencySelected,
    required this.onOpenFilter,
  });

  final DashboardState dashboard;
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
          children: <Widget>[
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: VlasneSpacing.md,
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
                _CurrencyPillSwitcher(
                  selected: dashboard.baseCurrency,
                  onSelected: onBaseCurrencySelected,
                ),
              ],
            ),
            const SizedBox(height: VlasneSpacing.lg),
            Text(
              l10n.netWorthTitle,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: VlasneSpacing.xs),
            MoneyAmountText(
              amount: summary.netWorthInBase,
              currencyCode: dashboard.baseCurrency.code,
              equivalentAmount: summary.equivalentNetWorth,
              equivalentCurrency: summary.secondaryCurrencyCode,
              style: VlasneTypography.netWorthHero(context),
              equivalentStyle: VlasneTypography.amountMedium(context).copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.start,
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
    final theme = Theme.of(context);

    return VlasneSectionCard(
      title: l10n.capitalStructureTitle,
      trailing: Text(
        l10n.categoriesCountLabel(breakdown.length),
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final columns = constraints.maxWidth >= 700
              ? 3
              : (constraints.maxWidth >= 420 ? 2 : 1);
          final tileWidth = columns == 1
              ? constraints.maxWidth
              : (constraints.maxWidth - (VlasneSpacing.md * (columns - 1))) /
                    columns;

          return Wrap(
            spacing: VlasneSpacing.md,
            runSpacing: VlasneSpacing.md,
            children: breakdown.map((CapitalBreakdownItem item) {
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
    );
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
    final barColor = switch (item.key) {
      CapitalCategoryKey.liquidAccounts ||
      CapitalCategoryKey.stocks => theme.colorScheme.primary,
      CapitalCategoryKey.deposits => colors.income,
      CapitalCategoryKey.ovdp => colors.transfer,
      CapitalCategoryKey.crypto => colors.pending,
      CapitalCategoryKey.loans => colors.expense,
    };

    final clampedProgress = item.included
        ? (item.sharePercent.abs().clamp(0, 100) / 100.0)
        : 0.0;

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
                    color: item.included ? barColor : theme.colorScheme.outline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: VlasneSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(VlasneRadii.pill),
              child: LinearProgressIndicator(
                value: clampedProgress,
                minHeight: 6,
                backgroundColor: theme.colorScheme.surfaceContainerHigh,
                valueColor: AlwaysStoppedAnimation<Color>(barColor),
              ),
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

class _CurrencyRatesCard extends StatelessWidget {
  const _CurrencyRatesCard({
    super.key,
    required this.dashboard,
    required this.onSourceSelected,
    required this.onRefresh,
  });

  final DashboardState dashboard;
  final ValueChanged<FxRateSource> onSourceSelected;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final quote = dashboard.activeQuote;
    final hasBuySell =
        quote.usdBuyRate != null &&
        quote.usdSellRate != null &&
        quote.eurBuyRate != null &&
        quote.eurSellRate != null;

    return VlasneSectionCard(
      title: l10n.currencyRatesTitle,
      trailing: IconButton(
        tooltip: l10n.refreshAction,
        onPressed: onRefresh,
        icon: const Icon(Icons.refresh_rounded, size: 18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Wrap(
            spacing: VlasneSpacing.xs,
            runSpacing: VlasneSpacing.xs,
            children: FxRateSource.values.map((FxRateSource source) {
              final isSelected = source == dashboard.fxSource;
              return ChoiceChip(
                key: ValueKey<String>('fx_source_${source.wireValue}'),
                label: Text(VlasneFormatters.fxSourceLabel(l10n, source)),
                selected: isSelected,
                onSelected: (_) => onSourceSelected(source),
              );
            }).toList(growable: false),
          ),
          const SizedBox(height: VlasneSpacing.md),
          const Divider(),
          const SizedBox(height: VlasneSpacing.md),
          _FxRateRow(
            pairLabel: 'USD / UAH',
            subtitle: hasBuySell ? l10n.fxBuySellLabel : l10n.fxOfficialLabel,
            value: hasBuySell
                ? '${DecimalUtils.toFixedString(quote.usdBuyRate!)} / '
                      '${DecimalUtils.toFixedString(quote.usdSellRate!)}'
                : DecimalUtils.toFixedString(quote.usdRate),
          ),
          const SizedBox(height: VlasneSpacing.sm),
          _FxRateRow(
            pairLabel: 'EUR / UAH',
            subtitle: hasBuySell ? l10n.fxBuySellLabel : l10n.fxOfficialLabel,
            value: hasBuySell
                ? '${DecimalUtils.toFixedString(quote.eurBuyRate!)} / '
                      '${DecimalUtils.toFixedString(quote.eurSellRate!)}'
                : DecimalUtils.toFixedString(quote.eurRate),
          ),
          const SizedBox(height: VlasneSpacing.md),
          Text(
            l10n.fxLastUpdated(
              VlasneFormatters.formatTime(context, quote.updatedAt),
            ),
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.cardBorder == theme.colorScheme.outlineVariant
                  ? theme.colorScheme.onSurfaceVariant
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _FxRateRow extends StatelessWidget {
  const _FxRateRow({
    required this.pairLabel,
    required this.subtitle,
    required this.value,
  });

  final String pairLabel;
  final String subtitle;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                pairLabel,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Text(
          value,
          style: VlasneTypography.amountMedium(context),
        ),
      ],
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
      child: Column(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (var i = 0; i < operations.length; i++) ...<Widget>[
            if (i > 0) const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: VlasneSpacing.sm),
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
