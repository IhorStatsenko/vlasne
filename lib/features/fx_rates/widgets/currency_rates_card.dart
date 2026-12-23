import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../core/theme/vlasne_typography.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../sync/providers/sync_providers.dart';
import '../models/fx_rate_models.dart';
import '../providers/fx_rates_providers.dart';

/// Displays live or cached USD/UAH and EUR/UAH exchange rates with provider
/// switching, freshness/cache badge, timestamp, and manual force refresh.
class CurrencyRatesCard extends ConsumerWidget {
  /// Creates a [CurrencyRatesCard].
  const CurrencyRatesCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final activeSource = ref.watch(activeFxSourceProvider);
    final asyncState = ref.watch(fxRatesControllerProvider);
    final controller = ref.read(fxRatesControllerProvider.notifier);

    final fxState = asyncState.value;
    final isLoading = asyncState.isLoading || (fxState?.isLoading ?? false);
    final hasQuotes = fxState?.hasQuotes ?? false;
    final usdQuote = fxState?.usdQuote;
    final eurQuote = fxState?.eurQuote;

    return VlasneSectionCard(
      title: l10n.currencyRatesTitle,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (fxState != null && fxState.hasQuotes && fxState.isFromCache)
            _CacheStatusBadge(
              key: const ValueKey<String>('fx_cache_badge'),
              isFallback: fxState.errorMessage != null,
              label: fxState.errorMessage != null
                  ? l10n.fxFallbackBadge
                  : l10n.fxCacheBadge,
            ),
          IconButton(
            key: const ValueKey<String>('fx_refresh_button'),
            tooltip: l10n.refreshAction,
            onPressed: isLoading ? null : () => controller.refresh(force: true),
            icon: isLoading
                ? SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: theme.colorScheme.primary,
                    ),
                  )
                : const Icon(Icons.refresh_rounded, size: 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Wrap(
            spacing: VlasneSpacing.xs,
            runSpacing: VlasneSpacing.xs,
            children: FxRateSource.values
                .map((FxRateSource source) {
                  final isSelected = source == activeSource;
                  return ChoiceChip(
                    key: ValueKey<String>('fx_source_${source.wireValue}'),
                    label: Text(VlasneFormatters.fxSourceLabel(l10n, source)),
                    selected: isSelected,
                    onSelected: (_) async {
                      await controller.selectSource(source);
                      ref.read(syncControllerProvider.notifier).schedulePush();
                    },
                  );
                })
                .toList(growable: false),
          ),
          const SizedBox(height: VlasneSpacing.md),
          const Divider(),
          const SizedBox(height: VlasneSpacing.md),
          if (!hasQuotes && isLoading) ...<Widget>[
            Row(
              children: <Widget>[
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: VlasneSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.fxLoadingRates,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ] else if (!hasQuotes &&
              (fxState?.errorMessage != null || asyncState.hasError)) ...<Widget>[
            Text(
              l10n.fxErrorLoadFailed,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.expense,
              ),
            ),
            const SizedBox(height: VlasneSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                key: const ValueKey<String>('fx_retry_button'),
                onPressed: () => controller.refresh(force: true),
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: Text(l10n.fxRetryAction),
              ),
            ),
          ] else ...<Widget>[
            if (usdQuote != null)
              _FxRateRow(
                pairLabel: 'USD / UAH',
                subtitle: usdQuote.hasBuySell
                    ? l10n.fxBuySellLabel
                    : l10n.fxOfficialLabel,
                value: _formatQuoteValue(usdQuote),
              ),
            if (usdQuote != null && eurQuote != null)
              const SizedBox(height: VlasneSpacing.sm),
            if (eurQuote != null)
              _FxRateRow(
                pairLabel: 'EUR / UAH',
                subtitle: eurQuote.hasBuySell
                    ? l10n.fxBuySellLabel
                    : l10n.fxOfficialLabel,
                value: _formatQuoteValue(eurQuote),
              ),
            if (fxState?.lastUpdatedAt != null) ...<Widget>[
              const SizedBox(height: VlasneSpacing.md),
              Text(
                l10n.fxLastUpdated(
                  '${VlasneFormatters.formatShortDate(context, fxState!.lastUpdatedAt!)}, '
                  '${VlasneFormatters.formatTime(context, fxState.lastUpdatedAt!)}',
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }

  static String _formatQuoteValue(FxRateQuote quote) {
    if (quote.hasBuySell) {
      return '${DecimalUtils.toFixedString(quote.buyRate!)} / '
          '${DecimalUtils.toFixedString(quote.sellRate!)}';
    }
    return _formatOfficialRate(quote.effectiveRate);
  }

  static String _formatOfficialRate(Decimal rate) {
    final fixed2 = DecimalUtils.toFixedString(rate, fractionDigits: 2);
    final fixed4 = DecimalUtils.toFixedString(rate, fractionDigits: 4);
    return fixed4.endsWith('00') ? fixed2 : fixed4;
  }
}

class _CacheStatusBadge extends StatelessWidget {
  const _CacheStatusBadge({
    super.key,
    required this.isFallback,
    required this.label,
  });

  final bool isFallback;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final background = isFallback
        ? colors.pendingContainer
        : theme.colorScheme.surfaceContainerLow;
    final foreground = isFallback
        ? colors.pending
        : theme.colorScheme.onSurfaceVariant;
    final borderColor = isFallback
        ? colors.pending.withValues(alpha: 0.35)
        : colors.cardBorder;

    return Container(
      margin: const EdgeInsets.only(right: VlasneSpacing.xs),
      padding: const EdgeInsets.symmetric(
        horizontal: VlasneSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(VlasneRadii.pill),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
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
