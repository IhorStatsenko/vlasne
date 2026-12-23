import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers/user_settings_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../fx_rates/providers/fx_rates_providers.dart';
import '../../sync/widgets/sync_error_formatter.dart';
import '../domain/account_models.dart';
import 'account_details_screen.dart';
import 'account_form_modal.dart';
import 'accounts_providers.dart';

/// Liquid accounts list screen displaying dual-currency balances, Net Worth
/// inclusion badges, and a collapsible archived accounts section.
class AccountsScreen extends ConsumerWidget {
  /// Creates an [AccountsScreen].
  const AccountsScreen({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.onQuickAction,
    this.banner,
    this.appBar,
    this.railLeading,
    this.railTrailing,
  });

  /// Root navigation destinations passed to [VlasneScaffold].
  final List<VlasneNavDestination> destinations;

  /// Active navigation destination index.
  final int selectedIndex;

  /// Callback invoked when the user switches tabs.
  final ValueChanged<int> onDestinationSelected;

  /// Callback invoked by the mobile detached `+` quick-action button.
  final VoidCallback? onQuickAction;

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
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final activeAccounts = ref.watch(activeAccountsProvider);
    final archivedAccounts = ref.watch(archivedAccountsProvider);
    final baseCurrency = ref.watch(baseCurrencyProvider);
    final fxConverter = ref.watch(fxConverterProvider);
    final usdToUah = fxConverter?.usdToUah ?? Decimal.one;
    final eurToUah = fxConverter?.eurToUah ?? Decimal.one;
    final isExpanded =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;
    final pagePadding = isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg;

    var totalIncluded = Decimal.zero;
    for (final account in activeAccounts) {
      if (account.includeInNetWorth) {
        totalIncluded = DecimalUtils.add(
          totalIncluded,
          FxConversionUtils.convert(
            amount: account.balance,
            fromCurrency: account.currencyCode,
            toCurrency: baseCurrency.code,
            usdToUah: usdToUah,
            eurToUah: eurToUah,
          ),
        );
      }
    }

    Future<void> handleToggleInclusion(String accountId) async {
      try {
        await ref
            .read(accountsControllerProvider.notifier)
            .toggleIncludeInNetWorth(accountId);
      } catch (error) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(localizeSyncMutationError(l10n, error))),
          );
        }
      }
    }

    Future<void> handleUnarchive(String accountId) async {
      try {
        await ref
            .read(accountsControllerProvider.notifier)
            .unarchiveAccount(accountId);
      } catch (error) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(localizeSyncMutationError(l10n, error))),
          );
        }
      }
    }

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
      slivers: <Widget>[
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            pagePadding,
            pagePadding,
            pagePadding,
            VlasneSpacing.lg,
          ),
          sliver: SliverToBoxAdapter(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.accountsTitle,
                        style: (isExpanded
                                ? theme.textTheme.headlineMedium
                                : theme.textTheme.titleLarge)
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: VlasneSpacing.xs),
                      Text(
                        '${l10n.accountsSubtitle} '
                        '${l10n.totalIncludedLabel}: '
                        '${DecimalUtils.toFixedString(totalIncluded)} '
                        '${baseCurrency.code}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: VlasneSpacing.md),
                FilledButton.icon(
                  key: const ValueKey<String>('accounts_add_button'),
                  onPressed: () => showAccountFormModal(context),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.addAccountAction),
                ),
              ],
            ),
          ),
        ),
        if (activeAccounts.isEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pagePadding),
            sliver: SliverToBoxAdapter(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(VlasneSpacing.xl),
                  child: Text(
                    l10n.noActiveAccounts,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pagePadding),
            sliver: SliverList.builder(
              itemCount: activeAccounts.length,
              itemBuilder: (BuildContext context, int index) {
                final account = activeAccounts[index];
                final equivalentCurrency =
                    FxConversionUtils.secondaryCurrencyFor(
                      primaryCurrency: account.currencyCode,
                      baseCurrency: baseCurrency,
                    );
                final equivalentAmount = FxConversionUtils.convert(
                  amount: account.balance,
                  fromCurrency: account.currencyCode,
                  toCurrency: equivalentCurrency,
                  usdToUah: usdToUah,
                  eurToUah: eurToUah,
                );

                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index == activeAccounts.length - 1
                        ? 0
                        : VlasneSpacing.sm,
                  ),
                  child: _AccountListCard(
                    account: account,
                    equivalentAmount: equivalentAmount,
                    equivalentCurrency: equivalentCurrency,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            AccountDetailsScreen(accountId: account.id),
                      ),
                    ),
                    onToggleInclusion: () => handleToggleInclusion(account.id),
                  ),
                );
              },
            ),
          ),
        if (archivedAccounts.isNotEmpty)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              pagePadding,
              VlasneSpacing.lg,
              pagePadding,
              VlasneSpacing.lg,
            ),
            sliver: SliverToBoxAdapter(
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  key: const ValueKey<String>('archived_accounts_tile'),
                  leading: Icon(
                    Icons.inventory_2_outlined,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  title: Text(
                    l10n.archivedAccountsHeader(archivedAccounts.length),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  children: archivedAccounts.map((AccountModel account) {
                    return ListTile(
                      title: Text(
                        '${account.name} (${account.currencyCode})',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      subtitle: MoneyAmountText(
                        amount: account.balance,
                        currencyCode: account.currencyCode,
                        textAlign: TextAlign.start,
                      ),
                      trailing: TextButton(
                        onPressed: () => handleUnarchive(account.id),
                        child: Text(l10n.unarchiveAccountAction),
                      ),
                    );
                  }).toList(growable: false),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.only(
              bottom: colors.cardBorder.a > 0 ? VlasneSpacing.lg : 0,
            ),
          ),
      ],
    );
  }
}

class _AccountListCard extends StatelessWidget {
  const _AccountListCard({
    required this.account,
    required this.equivalentAmount,
    required this.equivalentCurrency,
    required this.onTap,
    required this.onToggleInclusion,
  });

  final AccountModel account;
  final Decimal equivalentAmount;
  final String equivalentCurrency;
  final VoidCallback onTap;
  final VoidCallback onToggleInclusion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final included = account.includeInNetWorth;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: ValueKey<String>('account_card_${account.id}'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(VlasneSpacing.lg),
          child: Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: included
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(VlasneRadii.input),
                ),
                child: Icon(
                  VlasneFormatters.accountTypeIcon(account.accountType),
                  size: 20,
                  color: included
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: VlasneSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: VlasneSpacing.sm,
                      runSpacing: VlasneSpacing.xs,
                      children: <Widget>[
                        Text(
                          account.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        InkWell(
                          onTap: onToggleInclusion,
                          borderRadius: BorderRadius.circular(VlasneRadii.pill),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: VlasneSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: included
                                  ? colors.incomeContainer
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                VlasneRadii.pill,
                              ),
                              border: included
                                  ? null
                                  : Border.all(color: colors.cardBorder),
                            ),
                            child: Text(
                              included
                                  ? l10n.includeInNetWorthBadge
                                  : l10n.excludedFromNetWorthBadge,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: included
                                    ? colors.income
                                    : theme.colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: VlasneSpacing.xs),
                    Text(
                      '${VlasneFormatters.accountTypeLabel(l10n, account.accountType)} · ${account.currencyCode}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: VlasneSpacing.md),
              MoneyAmountText(
                amount: account.balance,
                currencyCode: account.currencyCode,
                equivalentAmount: equivalentAmount,
                equivalentCurrency: equivalentCurrency,
                tone: account.balance < Decimal.zero
                    ? MoneyTone.expense
                    : MoneyTone.neutral,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
