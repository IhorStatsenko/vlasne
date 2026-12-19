import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_typography.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../../core/widgets/adaptive_form_modal.dart';
import '../../../core/widgets/money_amount_text.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/presentation/dashboard_state_provider.dart';
import '../domain/account_models.dart';
import 'accounts_state_provider.dart';

/// Operation modes supported by the operation / balance adjustment modal.
enum OperationFormMode {
  income,
  expense,
  balanceAdjustment,
}

/// Opens an adaptive modal form to record an income, expense, or balance
/// adjustment on an account.
Future<void> showTransactionFormModal(
  BuildContext context, {
  String? accountId,
  OperationFormMode initialMode = OperationFormMode.expense,
}) {
  final l10n = AppLocalizations.of(context)!;
  final title = initialMode == OperationFormMode.balanceAdjustment
      ? l10n.adjustBalanceAction
      : l10n.addOperationAction;
  return showAdaptiveFormModal<void>(
    context: context,
    title: title,
    builder: (_) => _TransactionFormBody(
      initialAccountId: accountId,
      initialMode: initialMode,
    ),
  );
}

class _TransactionFormBody extends ConsumerStatefulWidget {
  const _TransactionFormBody({
    this.initialAccountId,
    required this.initialMode,
  });

  final String? initialAccountId;
  final OperationFormMode initialMode;

  @override
  ConsumerState<_TransactionFormBody> createState() =>
      _TransactionFormBodyState();
}

class _TransactionFormBodyState extends ConsumerState<_TransactionFormBody> {
  final _formKey = GlobalKey<FormState>();
  late OperationFormMode _mode;
  late String _selectedAccountId;
  late final TextEditingController _amountController;
  late final TextEditingController _categoryController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
    final accountsState = ref.read(accountsStateProvider);
    final activeAccounts = accountsState.activeAccounts;
    _selectedAccountId =
        widget.initialAccountId ??
        (activeAccounts.isNotEmpty ? activeAccounts.first.id : '');

    final initialAccount = accountsState.findAccountById(_selectedAccountId);
    _amountController = TextEditingController(
      text: _mode == OperationFormMode.balanceAdjustment &&
              initialAccount != null
          ? DecimalUtils.toFixedString(initialAccount.balance)
          : '',
    );
    _categoryController = TextEditingController();
    _noteController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _categoryController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final accountsState = ref.watch(accountsStateProvider);
    final activeAccounts = accountsState.activeAccounts;
    final selectedAccount = accountsState.findAccountById(_selectedAccountId);

    if (selectedAccount == null) {
      return Text(l10n.noActiveAccounts);
    }

    final parsedInput = DecimalUtils.tryParseUserInput(_amountController.text);
    final deltaPreview =
        _mode == OperationFormMode.balanceAdjustment && parsedInput != null
            ? DecimalUtils.subtract(
                DecimalUtils.round(parsedInput),
                selectedAccount.balance,
              )
            : null;

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SegmentedButton<OperationFormMode>(
            key: const ValueKey<String>('operation_mode_selector'),
            segments: <ButtonSegment<OperationFormMode>>[
              ButtonSegment<OperationFormMode>(
                value: OperationFormMode.income,
                label: Text(l10n.txTypeIncome),
              ),
              ButtonSegment<OperationFormMode>(
                value: OperationFormMode.expense,
                label: Text(l10n.txTypeExpense),
              ),
              ButtonSegment<OperationFormMode>(
                value: OperationFormMode.balanceAdjustment,
                label: Text(l10n.adjustBalanceAction),
              ),
            ],
            selected: <OperationFormMode>{_mode},
            onSelectionChanged: (Set<OperationFormMode> selection) {
              final next = selection.first;
              setState(() {
                _mode = next;
                if (next == OperationFormMode.balanceAdjustment) {
                  _amountController.text = DecimalUtils.toFixedString(
                    selectedAccount.balance,
                  );
                } else {
                  _amountController.clear();
                }
              });
            },
          ),
          const SizedBox(height: VlasneSpacing.md),
          if (widget.initialAccountId == null) ...<Widget>[
            DropdownButtonFormField<String>(
              key: const ValueKey<String>('operation_account_dropdown'),
              initialValue: _selectedAccountId,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.accountsTitle),
              items: activeAccounts
                  .map(
                    (AccountModel account) => DropdownMenuItem<String>(
                      value: account.id,
                      child: Text(
                        '${account.name} (${account.currencyCode})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(growable: false),
              onChanged: (String? value) {
                if (value == null) return;
                final nextAccount = accountsState.findAccountById(value);
                setState(() {
                  _selectedAccountId = value;
                  if (_mode == OperationFormMode.balanceAdjustment &&
                      nextAccount != null) {
                    _amountController.text = DecimalUtils.toFixedString(
                      nextAccount.balance,
                    );
                  }
                });
              },
            ),
            const SizedBox(height: VlasneSpacing.md),
          ],
          if (_mode == OperationFormMode.balanceAdjustment) ...<Widget>[
            Container(
              padding: const EdgeInsets.all(VlasneSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(VlasneRadii.input),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    l10n.currentBalanceLabel,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  MoneyAmountText(
                    amount: selectedAccount.balance,
                    currencyCode: selectedAccount.currencyCode,
                  ),
                ],
              ),
            ),
            const SizedBox(height: VlasneSpacing.md),
          ],
          TextFormField(
            key: const ValueKey<String>('operation_amount_field'),
            controller: _amountController,
            keyboardType: TextInputType.numberWithOptions(
              decimal: true,
              signed: _mode == OperationFormMode.balanceAdjustment,
            ),
            decoration: InputDecoration(
              labelText: _mode == OperationFormMode.balanceAdjustment
                  ? l10n.newBalanceLabel
                  : l10n.amountLabel,
              suffixText: selectedAccount.currencyCode,
            ),
            onChanged: (_) => setState(() {}),
            validator: (String? value) {
              final parsed = DecimalUtils.tryParseUserInput(value);
              if (parsed == null) {
                return l10n.validationInvalidNumber;
              }
              if (_mode == OperationFormMode.balanceAdjustment) {
                if (DecimalUtils.round(parsed) == selectedAccount.balance) {
                  return l10n.validationSameAdjustment;
                }
                return null;
              }
              if (parsed <= Decimal.zero) {
                return l10n.validationPositiveAmount;
              }
              return null;
            },
          ),
          if (deltaPreview != null && deltaPreview != Decimal.zero) ...<Widget>[
            const SizedBox(height: VlasneSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  l10n.deltaPreviewLabel,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                MoneyAmountText(
                  amount: deltaPreview,
                  currencyCode: selectedAccount.currencyCode,
                  tone: deltaPreview >= Decimal.zero
                      ? MoneyTone.income
                      : MoneyTone.expense,
                  showSign: true,
                  style: VlasneTypography.amountMedium(context),
                ),
              ],
            ),
          ],
          if (_mode != OperationFormMode.balanceAdjustment) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            TextFormField(
              key: const ValueKey<String>('operation_category_field'),
              controller: _categoryController,
              decoration: InputDecoration(labelText: l10n.categoryLabel),
            ),
          ],
          const SizedBox(height: VlasneSpacing.md),
          TextFormField(
            key: const ValueKey<String>('operation_note_field'),
            controller: _noteController,
            decoration: InputDecoration(labelText: l10n.noteLabel),
          ),
          const SizedBox(height: VlasneSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.cancelAction),
              ),
              const SizedBox(width: VlasneSpacing.sm),
              FilledButton(
                key: const ValueKey<String>('operation_save_button'),
                onPressed: () => _submit(selectedAccount),
                child: Text(l10n.saveAction),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _submit(AccountModel selectedAccount) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final amount = DecimalUtils.tryParseUserInput(_amountController.text)!;
    final dashboard = ref.read(dashboardStateProvider);
    final fxSnapshot = FxConversionUtils.rateToUah(
      currencyCode: selectedAccount.currencyCode,
      usdToUah: dashboard.usdToUah,
      eurToUah: dashboard.eurToUah,
    );
    final notifier = ref.read(accountsStateProvider.notifier);

    if (_mode == OperationFormMode.balanceAdjustment) {
      notifier.adjustBalance(
        accountId: selectedAccount.id,
        targetBalance: amount,
        fxRateSnapshot: fxSnapshot,
        baseCurrencyCode: dashboard.baseCurrency.code,
        note: _noteController.text,
      );
    } else {
      notifier.addOperation(
        accountId: selectedAccount.id,
        type: _mode == OperationFormMode.income
            ? TransactionType.income
            : TransactionType.expense,
        amount: amount,
        fxRateSnapshot: fxSnapshot,
        baseCurrencyCode: dashboard.baseCurrency.code,
        categoryKey: _categoryController.text,
        note: _noteController.text,
      );
    }

    Navigator.of(context).pop();
  }
}
