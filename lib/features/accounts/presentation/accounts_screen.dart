import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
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
import '../domain/account_rules.dart';
import 'account_details_screen.dart';
import 'account_form_modal.dart';
import 'account_widgets.dart';
import 'accounts_providers.dart';

/// Liquid accounts list screen grouped by [AccountType] with drag-and-drop
/// reordering, dual-currency balances, Net Worth inclusion badges, and a
/// collapsible archived accounts section.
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

  /// Display order for active account type groups.
  static const List<AccountType> groupOrder = <AccountType>[
    AccountType.cash,
    AccountType.debitCard,
    AccountType.creditCard,
    AccountType.bankAccount,
    AccountType.other,
  ];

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
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isExpanded = screenWidth >= VlasneBreakpoints.expanded;
    final isCompactMobile = screenWidth < VlasneBreakpoints.dashboardDesktop;
    final isNarrowButton = screenWidth < 480;
    final pagePadding = isExpanded
        ? VlasneSpacing.xl
        : (isCompactMobile ? VlasneSpacing.md : VlasneSpacing.lg);

    var totalIncluded = Decimal.zero;
    final grouped = <AccountType, List<AccountModel>>{
      for (final type in groupOrder) type: <AccountModel>[],
    };
    for (final account in activeAccounts) {
      grouped[account.accountType]!.add(account);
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

    final nonEmptyGroups = groupOrder
        .where((type) => grouped[type]!.isNotEmpty)
        .toList(growable: false);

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

    Future<void> handleReorderGroup(
      AccountType groupType,
      int oldIndex,
      int newIndex,
    ) async {
      if (newIndex == oldIndex) return;

      final updatedGroup = List<AccountModel>.of(grouped[groupType]!);
      final moved = updatedGroup.removeAt(oldIndex);
      updatedGroup.insert(newIndex, moved);

      final orderedIds = <String>[];
      for (final type in groupOrder) {
        final items = type == groupType ? updatedGroup : grouped[type]!;
        for (final account in items) {
          orderedIds.add(account.id);
        }
      }

      try {
        await ref
            .read(accountsControllerProvider.notifier)
            .reorderAccounts(orderedIds);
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
        SliverPersistentHeader(
          pinned: true,
          delegate: VlasneStickyHeaderDelegate(
            title: l10n.accountsTitle,
            titleStyle: (isExpanded
                    ? theme.textTheme.headlineMedium
                    : theme.textTheme.titleLarge)
                ?.copyWith(fontWeight: FontWeight.w700),
            horizontalPadding: pagePadding,
            topPadding: pagePadding,
            backgroundColor: theme.scaffoldBackgroundColor,
            dividerColor: colors.cardBorder,
            trailing: FilledButton.icon(
              key: const ValueKey<String>('accounts_add_button'),
              style: vlasneCompactHeaderButtonStyle(),
              onPressed: () => showAccountFormModal(context),
              icon: const Icon(Icons.add, size: 18),
              label: Text(
                isNarrowButton ? l10n.addShortAction : l10n.addAccountAction,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            pagePadding,
            0,
            pagePadding,
            VlasneSpacing.lg,
          ),
          sliver: SliverToBoxAdapter(
            child: Text(
              l10n.accountsSubtitle(
                DecimalUtils.toFixedString(totalIncluded),
                baseCurrency.code,
              ),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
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
              itemCount: nonEmptyGroups.length,
              itemBuilder: (BuildContext context, int groupIndex) {
                final groupType = nonEmptyGroups[groupIndex];
                final items = grouped[groupType]!;
                final isLastGroup = groupIndex == nonEmptyGroups.length - 1;

                return Padding(
                  key: ValueKey<String>(
                    'accounts_group_${groupType.wireValue}',
                  ),
                  padding: EdgeInsets.only(
                    bottom: isLastGroup ? 0 : VlasneSpacing.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                          left: VlasneSpacing.xs,
                          bottom: VlasneSpacing.sm,
                        ),
                        child: Row(
                          children: <Widget>[
                            Icon(
                              VlasneFormatters.accountTypeIcon(groupType),
                              size: 16,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: VlasneSpacing.xs),
                            Expanded(
                              child: Text(
                                VlasneFormatters.accountGroupLabel(
                                  l10n,
                                  groupType,
                                ),
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w700,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              '${items.length}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ReorderableListView.builder(
                        key: ValueKey<String>(
                          'accounts_reorder_list_${groupType.wireValue}',
                        ),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        buildDefaultDragHandles: false,
                        itemCount: items.length,
                        proxyDecorator: (
                          Widget child,
                          int index,
                          Animation<double> animation,
                        ) {
                          return Material(
                            color: Colors.transparent,
                            elevation: 6,
                            borderRadius: BorderRadius.circular(
                              VlasneRadii.card,
                            ),
                            child: child,
                          );
                        },
                        onReorderItem: (int oldIndex, int newIndex) =>
                            handleReorderGroup(groupType, oldIndex, newIndex),
                        itemBuilder: (BuildContext context, int index) {
                          final account = items[index];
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
                            key: ValueKey<String>(
                              'reorder_account_${account.id}',
                            ),
                            padding: EdgeInsets.only(
                              bottom: index == items.length - 1
                                  ? 0
                                  : VlasneSpacing.sm,
                            ),
                            child: _AccountListCard(
                              account: account,
                              dragIndex: index,
                              isCompactMobile: isCompactMobile,
                              equivalentAmount: equivalentAmount,
                              equivalentCurrency: equivalentCurrency,
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => AccountDetailsScreen(
                                    accountId: account.id,
                                  ),
                                ),
                              ),
                              onToggleInclusion: () =>
                                  handleToggleInclusion(account.id),
                            ),
                          );
                        },
                      ),
                    ],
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
    required this.dragIndex,
    required this.isCompactMobile,
    required this.equivalentAmount,
    required this.equivalentCurrency,
    required this.onTap,
    required this.onToggleInclusion,
  });

  final AccountModel account;
  final int dragIndex;
  final bool isCompactMobile;
  final Decimal equivalentAmount;
  final String equivalentCurrency;
  final VoidCallback onTap;
  final VoidCallback onToggleInclusion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final included = account.includeInNetWorth;

    final typeSubtitle = account.cardLast4 != null &&
            account.cardLast4!.isNotEmpty
        ? '${VlasneFormatters.accountTypeLabel(l10n, account.accountType)} · '
            '${AccountRules.formatMaskedCardNumber(account.cardLast4!)} · '
            '${account.currencyCode}'
        : '${VlasneFormatters.accountTypeLabel(l10n, account.accountType)} · '
            '${account.currencyCode}';

    final hasCreditInfo = account.accountType == AccountType.creditCard &&
        account.creditLimit != null &&
        account.creditLimit! > Decimal.zero;
    final hasProgress = (account.accountType == AccountType.other &&
            account.targetAmount != null &&
            account.targetAmount! > Decimal.zero) ||
        (hasCreditInfo && account.balance < Decimal.zero);

    if (isCompactMobile) {
      return _buildMobileCard(
        theme: theme,
        l10n: l10n,
        included: included,
        typeSubtitle: typeSubtitle,
        hasCreditInfo: hasCreditInfo,
        hasProgress: hasProgress,
      );
    }

    return _buildDesktopCard(
      theme: theme,
      l10n: l10n,
      included: included,
      typeSubtitle: typeSubtitle,
      hasCreditInfo: hasCreditInfo,
      hasProgress: hasProgress,
    );
  }

  /// Compact 5-row vertical card layout optimized for widths `< 768px` (down to
  /// `320px`) with zero awkward wrapping or clipped progress bars.
  Widget _buildMobileCard({
    required ThemeData theme,
    required AppLocalizations l10n,
    required bool included,
    required String typeSubtitle,
    required bool hasCreditInfo,
    required bool hasProgress,
  }) {
    return Card(
      key: ValueKey<String>('account_mobile_card_${account.id}'),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Row 1: Account Name + drag handle (outside card Tooltip).
          Row(
            children: <Widget>[
              Expanded(
                child: VlasneTooltip(
                  message: l10n.accountCardTooltip,
                  child: InkWell(
                    key: ValueKey<String>('account_card_${account.id}'),
                    onTap: onTap,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        VlasneSpacing.md,
                        VlasneSpacing.md,
                        VlasneSpacing.xs,
                        VlasneSpacing.xs,
                      ),
                      child: Text(
                        account.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              VlasneTooltip(
                message: l10n.accountDragHandleTooltip,
                child: ReorderableDragStartListener(
                  index: dragIndex,
                  child: Padding(
                    key: ValueKey<String>('account_drag_handle_${account.id}'),
                    padding: const EdgeInsets.fromLTRB(
                      VlasneSpacing.xs,
                      VlasneSpacing.md,
                      VlasneSpacing.md,
                      VlasneSpacing.xs,
                    ),
                    child: Icon(
                      Icons.drag_indicator,
                      size: 20,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Rows 2..5: Type icon + badge + amounts, subtitle, progress bar, grace info.
          VlasneTooltip(
            message: l10n.accountCardTooltip,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  VlasneSpacing.md,
                  0,
                  VlasneSpacing.md,
                  VlasneSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Row 2: Type Icon + badge + dual amounts aligned right.
                    Row(
                      children: <Widget>[
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: included
                                ? theme.colorScheme.primaryContainer
                                : theme.colorScheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(
                              VlasneRadii.badge,
                            ),
                          ),
                          child: Icon(
                            VlasneFormatters.accountTypeIcon(
                              account.accountType,
                            ),
                            size: 18,
                            color: included
                                ? theme.colorScheme.onPrimaryContainer
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: VlasneSpacing.sm),
                        NetWorthInclusionBadge(
                          included: included,
                          onTap: onToggleInclusion,
                        ),
                        const SizedBox(width: VlasneSpacing.sm),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: MoneyAmountText(
                                amount: account.balance,
                                currencyCode: account.currencyCode,
                                equivalentAmount: equivalentAmount,
                                equivalentCurrency: equivalentCurrency,
                                tone: account.balance < Decimal.zero
                                    ? MoneyTone.expense
                                    : MoneyTone.neutral,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: VlasneSpacing.xs),
                    // Row 3: Full-width account type subtitle aligned left.
                    Text(
                      typeSubtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    // Row 4: Full-width inline progress bar.
                    if (hasProgress) ...<Widget>[
                      const SizedBox(height: VlasneSpacing.sm),
                      AccountProgressSection(account: account),
                    ],
                    // Row 5: Grace period row + bell icon.
                    if (hasCreditInfo) ...<Widget>[
                      const SizedBox(height: VlasneSpacing.xs),
                      AccountCreditInfoRow(account: account),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopCard({
    required ThemeData theme,
    required AppLocalizations l10n,
    required bool included,
    required String typeSubtitle,
    required bool hasCreditInfo,
    required bool hasProgress,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: <Widget>[
          Expanded(
            child: VlasneTooltip(
              message: l10n.accountCardTooltip,
              child: InkWell(
                key: ValueKey<String>('account_card_${account.id}'),
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    VlasneSpacing.lg,
                    VlasneSpacing.lg,
                    VlasneSpacing.sm,
                    VlasneSpacing.lg,
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: included
                              ? theme.colorScheme.primaryContainer
                              : theme.colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(
                            VlasneRadii.input,
                          ),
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
                                NetWorthInclusionBadge(
                                  included: included,
                                  onTap: onToggleInclusion,
                                ),
                              ],
                            ),
                            const SizedBox(height: VlasneSpacing.xs),
                            Text(
                              typeSubtitle,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            if (hasProgress) ...<Widget>[
                              const SizedBox(height: VlasneSpacing.xs),
                              AccountProgressSection(account: account),
                            ],
                            if (hasCreditInfo) ...<Widget>[
                              const SizedBox(height: VlasneSpacing.xs),
                              AccountCreditInfoRow(account: account),
                            ],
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
            ),
          ),
          VlasneTooltip(
            message: l10n.accountDragHandleTooltip,
            child: ReorderableDragStartListener(
              index: dragIndex,
              child: Padding(
                key: ValueKey<String>('account_drag_handle_${account.id}'),
                padding: const EdgeInsets.fromLTRB(
                  VlasneSpacing.xs,
                  VlasneSpacing.lg,
                  VlasneSpacing.md,
                  VlasneSpacing.lg,
                ),
                child: Icon(
                  Icons.drag_indicator,
                  size: 20,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
