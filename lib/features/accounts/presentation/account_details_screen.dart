import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_typography.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../fx_rates/providers/fx_rates_providers.dart';
import '../../sync/widgets/sync_error_formatter.dart';
import '../../transactions/providers/transactions_providers.dart';
import '../domain/account_models.dart';
import '../domain/account_rules.dart';
import 'account_form_modal.dart';
import 'account_widgets.dart';
import 'accounts_providers.dart';
import 'transaction_form_modal.dart';
import 'transfer_form_modal.dart';

/// Account details screen showing current balance, 3 quick actions (`Add
/// Operation`, `Adjust Balance`, `Transfer`), and chronological transactions.
class AccountDetailsScreen extends ConsumerWidget {
  /// Creates an [AccountDetailsScreen].
  const AccountDetailsScreen({
    super.key,
    required this.accountId,
  });

  /// Identifier of the displayed [AccountModel].
  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final account = ref.watch(accountByIdProvider(accountId));
    final transactions =
        ref.watch(transactionsByAccountProvider(accountId)).value ?? const [];
    final allTransactions =
        ref.watch(allTransactionsProvider).value ?? const [];
    final baseCurrency = ref.watch(baseCurrencyProvider);
    final fxConverter = ref.watch(fxConverterProvider);
    final usdToUah = fxConverter?.usdToUah ?? Decimal.one;
    final eurToUah = fxConverter?.eurToUah ?? Decimal.one;
    final isExpanded =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;
    final pagePadding = isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg;

    if (account == null) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.backToAccountsTooltip),
            ),
          ),
        ),
      );
    }

    final equivalentCurrency = FxConversionUtils.secondaryCurrencyFor(
      primaryCurrency: account.currencyCode,
      baseCurrency: baseCurrency,
    );
    final equivalentBalance = FxConversionUtils.convert(
      amount: account.balance,
      fromCurrency: account.currencyCode,
      toCurrency: equivalentCurrency,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
    );

    final cardMaskPart = account.cardLast4 != null &&
            account.cardLast4!.isNotEmpty
        ? ' · ${AccountRules.formatMaskedCardNumber(account.cardLast4!)}'
        : '';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: <Widget>[
            VlasneCenteredSliver(
              horizontalPadding: pagePadding,
              sliver: SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  0,
                  pagePadding,
                  0,
                  VlasneSpacing.lg,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          IconButton.outlined(
                            tooltip: l10n.backToAccountsTooltip,
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.arrow_back_rounded),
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
                                      style: theme.textTheme.headlineSmall
                                          ?.copyWith(fontWeight: FontWeight.w700),
                                    ),
                                    NetWorthInclusionBadge(
                                      included: account.includeInNetWorth,
                                    ),
                                  ],
                                ),
                                Text(
                                  '${VlasneFormatters.accountTypeLabel(l10n, account.accountType)}'
                                  '$cardMaskPart · '
                                  '${account.currencyCode}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.editAccountAction,
                            onPressed: () => showAccountFormModal(
                              context,
                              existing: account,
                            ),
                            icon: const Icon(Icons.edit_outlined),
                          ),
                          IconButton(
                            tooltip: l10n.archiveAccountAction,
                            onPressed: () =>
                                _handleArchive(context, ref, account),
                            icon: const Icon(Icons.archive_outlined),
                          ),
                        ],
                      ),
                      const SizedBox(height: VlasneSpacing.lg),
                      _AccountBalanceHeroCard(
                        account: account,
                        equivalentBalance: equivalentBalance,
                        equivalentCurrency: equivalentCurrency,
                        onAddOperation: () => showTransactionFormModal(
                          context,
                          accountId: account.id,
                          initialMode: OperationFormMode.expense,
                        ),
                        onAdjustBalance: () => showTransactionFormModal(
                          context,
                          accountId: account.id,
                          initialMode: OperationFormMode.balanceAdjustment,
                        ),
                        onTransfer: () => showTransferFormModal(
                          context,
                          initialSourceAccountId: account.id,
                        ),
                      ),
                      const SizedBox(height: VlasneSpacing.xl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            l10n.transactionsSectionTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${transactions.length}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (transactions.isEmpty)
              VlasneCenteredSliver(
                horizontalPadding: pagePadding,
                sliver: SliverToBoxAdapter(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(VlasneSpacing.xl),
                      child: Text(
                        l10n.noTransactionsYet,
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
              VlasneCenteredSliver(
                horizontalPadding: pagePadding,
                sliver: SliverPadding(
                  padding: const EdgeInsets.only(bottom: VlasneSpacing.xl),
                  sliver: SliverList.builder(
                    itemCount: transactions.length,
                    itemBuilder: (BuildContext context, int index) {
                      final tx = transactions[index];
                      final counterparty = tx.counterpartyAccountId == null
                          ? null
                          : ref.watch(
                              accountByIdProvider(tx.counterpartyAccountId!),
                            );
                      final linkedTx = _findTransaction(
                        allTransactions,
                        tx.linkedTransactionId,
                      );

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == transactions.length - 1
                              ? 0
                              : VlasneSpacing.sm,
                        ),
                        child: _AccountTransactionCard(
                          tx: tx,
                          counterparty: counterparty,
                          linkedTx: linkedTx,
                          baseCurrency: baseCurrency,
                          usdToUah: usdToUah,
                          eurToUah: eurToUah,
                          onEdit: () => _handleEditTransaction(
                            context,
                            tx: tx,
                            linkedTx: linkedTx,
                          ),
                          onDelete: () => _handleDeleteTransaction(
                            context,
                            ref,
                            tx: tx,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleArchive(
    BuildContext context,
    WidgetRef ref,
    AccountModel account,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    if (account.balance != Decimal.zero) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: Text(l10n.archiveNonZeroWarningTitle),
            content: Text(
              l10n.archiveNonZeroWarningBody(
                account.name,
                VlasneFormatters.formatInlineAmount(
                  account.balance,
                  account.currencyCode,
                ),
              ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.cancelAction),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.archiveConfirmAction),
              ),
            ],
          );
        },
      );
      if (confirmed != true) return;
    }

    try {
      await ref
          .read(accountsControllerProvider.notifier)
          .archiveAccount(account.id);
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizeSyncMutationError(l10n, error))),
        );
      }
    }
  }

  void _handleEditTransaction(
    BuildContext context, {
    required TransactionModel tx,
    required TransactionModel? linkedTx,
  }) {
    if (tx.transferGroupId != null && linkedTx != null) {
      final outLeg = tx.type == TransactionType.transferOut ? tx : linkedTx;
      final inLeg = tx.type == TransactionType.transferIn ? tx : linkedTx;
      showTransferFormModal(
        context,
        existingOutLeg: outLeg,
        existingInLeg: inLeg,
      );
      return;
    }
    showTransactionFormModal(context, existing: tx);
  }

  Future<void> _handleDeleteTransaction(
    BuildContext context,
    WidgetRef ref, {
    required TransactionModel tx,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final isTransfer = tx.transferGroupId != null;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            isTransfer
                ? l10n.deleteTransferTitle
                : l10n.deleteTransactionTitle,
          ),
          content: Text(
            isTransfer ? l10n.deleteTransferBody : l10n.deleteTransactionBody,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancelAction),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.deleteAction),
            ),
          ],
        );
      },
    );
    if (confirmed != true) return;

    try {
      final controller = ref.read(transactionsControllerProvider.notifier);
      if (isTransfer) {
        await controller.deleteTransfer(tx.transferGroupId!);
      } else {
        await controller.deleteTransaction(tx.id);
      }
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizeSyncMutationError(l10n, error))),
        );
      }
    }
  }

  static TransactionModel? _findTransaction(
    List<TransactionModel> transactions,
    String? id,
  ) {
    if (id == null) return null;
    for (final tx in transactions) {
      if (tx.id == id) return tx;
    }
    return null;
  }
}

class _AccountBalanceHeroCard extends StatelessWidget {
  const _AccountBalanceHeroCard({
    required this.account,
    required this.equivalentBalance,
    required this.equivalentCurrency,
    required this.onAddOperation,
    required this.onAdjustBalance,
    required this.onTransfer,
  });

  final AccountModel account;
  final Decimal equivalentBalance;
  final String equivalentCurrency;
  final VoidCallback onAddOperation;
  final VoidCallback onAdjustBalance;
  final VoidCallback onTransfer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final hasCreditInfo = account.accountType == AccountType.creditCard &&
        account.creditLimit != null &&
        account.creditLimit! > Decimal.zero;
    final hasProgress = (account.accountType == AccountType.other &&
            account.targetAmount != null &&
            account.targetAmount! > Decimal.zero) ||
        (hasCreditInfo && account.balance < Decimal.zero);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(VlasneSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: VlasneSpacing.xl,
              runSpacing: VlasneSpacing.lg,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.currentBalanceLabel,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: VlasneSpacing.xs),
                    MoneyAmountText(
                      amount: account.balance,
                      currencyCode: account.currencyCode,
                      equivalentAmount: equivalentBalance,
                      equivalentCurrency: equivalentCurrency,
                      style: VlasneTypography.netWorthHero(context),
                      equivalentStyle: VlasneTypography.amountMedium(context)
                          .copyWith(color: theme.colorScheme.onSurfaceVariant),
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
                Wrap(
                  spacing: VlasneSpacing.sm,
                  runSpacing: VlasneSpacing.sm,
                  children: <Widget>[
                    FilledButton.icon(
                      key: const ValueKey<String>(
                        'details_add_operation_button',
                      ),
                      onPressed: onAddOperation,
                      icon: const Icon(Icons.add, size: 18),
                      label: Text(l10n.addOperationAction),
                    ),
                    OutlinedButton.icon(
                      key: const ValueKey<String>(
                        'details_adjust_balance_button',
                      ),
                      onPressed: onAdjustBalance,
                      icon: const Icon(Icons.tune_rounded, size: 18),
                      label: Text(l10n.adjustBalanceAction),
                    ),
                    OutlinedButton.icon(
                      key: const ValueKey<String>('details_transfer_button'),
                      onPressed: onTransfer,
                      icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                      label: Text(l10n.transferAction),
                    ),
                  ],
                ),
              ],
            ),
            if (hasCreditInfo) ...<Widget>[
              const SizedBox(height: VlasneSpacing.md),
              AccountCreditInfoRow(account: account),
            ],
            if (hasProgress) ...<Widget>[
              const SizedBox(height: VlasneSpacing.sm),
              AccountProgressSection(account: account),
            ],
          ],
        ),
      ),
    );
  }
}

class _AccountTransactionCard extends StatelessWidget {
  const _AccountTransactionCard({
    required this.tx,
    required this.counterparty,
    required this.linkedTx,
    required this.baseCurrency,
    required this.usdToUah,
    required this.eurToUah,
    required this.onEdit,
    required this.onDelete,
  });

  final TransactionModel tx;
  final AccountModel? counterparty;
  final TransactionModel? linkedTx;
  final BaseCurrency baseCurrency;
  final Decimal usdToUah;
  final Decimal eurToUah;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final badge = VlasneFormatters.transactionBadgeColors(context, tx.type);

    final title = switch (tx.type) {
      TransactionType.transferOut =>
        l10n.txTypeTransferTo(counterparty?.name ?? ''),
      TransactionType.transferIn =>
        l10n.txTypeTransferFrom(counterparty?.name ?? ''),
      TransactionType.balanceAdjustment => l10n.txTypeBalanceAdjustment,
      TransactionType.income =>
        (tx.note?.isNotEmpty ?? false) ? tx.note! : l10n.txTypeIncome,
      TransactionType.expense =>
        (tx.note?.isNotEmpty ?? false) ? tx.note! : l10n.txTypeExpense,
    };

    final subtitleParts = <String>[
      VlasneFormatters.formatShortDate(context, tx.occurredAt),
      if (tx.categoryKey != null && tx.categoryKey!.isNotEmpty) tx.categoryKey!,
      if ((tx.type == TransactionType.balanceAdjustment ||
              tx.type == TransactionType.transferOut ||
              tx.type == TransactionType.transferIn) &&
          tx.note != null &&
          tx.note!.isNotEmpty)
        tx.note!,
      if (tx.feeAmount != null && tx.feeAmount! > Decimal.zero)
        l10n.feeLabel(
          VlasneFormatters.formatInlineAmount(tx.feeAmount!, tx.currencyCode),
        ),
    ];

    final secondaryCurrency = linkedTx != null
        ? linkedTx!.currencyCode
        : FxConversionUtils.secondaryCurrencyFor(
            primaryCurrency: tx.currencyCode,
            baseCurrency: baseCurrency,
          );
    final equivalentAmount = linkedTx != null
        ? linkedTx!.amount
        : FxConversionUtils.convert(
            amount: tx.amount,
            fromCurrency: tx.currencyCode,
            toCurrency: secondaryCurrency,
            usdToUah: usdToUah,
            eurToUah: eurToUah,
          );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onEdit,
        child: Padding(
          padding: const EdgeInsets.all(VlasneSpacing.lg),
          child: Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: badge.background,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  VlasneFormatters.transactionIcon(tx.type),
                  size: 20,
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
              const SizedBox(width: VlasneSpacing.md),
              MoneyAmountText(
                amount: tx.signedDelta,
                currencyCode: tx.currencyCode,
                equivalentAmount: equivalentAmount,
                equivalentCurrency: secondaryCurrency,
                tone: VlasneFormatters.transactionTone(tx.type, tx.signedDelta),
                showSign: true,
              ),
              const SizedBox(width: VlasneSpacing.xs),
              PopupMenuButton<String>(
                key: ValueKey<String>('tx_menu_${tx.id}'),
                icon: const Icon(Icons.more_vert_rounded, size: 18),
                onSelected: (String value) {
                  if (value == 'edit') {
                    onEdit();
                  } else if (value == 'delete') {
                    onDelete();
                  }
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: 'edit',
                    child: Text(
                      tx.transferGroupId != null
                          ? l10n.editTransferAction
                          : l10n.editOperationAction,
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'delete',
                    child: Text(l10n.deleteAction),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
