import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_typography.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/widgets/adaptive_form_modal.dart';
import '../../../core/widgets/money_amount_text.dart';
import '../../../l10n/app_localizations.dart';
import '../../sync/models/backup_envelope.dart';
import '../../sync/widgets/sync_error_formatter.dart';
import '../../transactions/providers/transactions_providers.dart';
import '../domain/account_models.dart';
import '../domain/account_rules.dart';
import 'accounts_providers.dart';

/// Operation modes supported by the operation / balance adjustment modal.
enum OperationFormMode {
  income,
  expense,
  balanceAdjustment,
}

/// Opens an adaptive modal form to record or edit an income, expense, or
/// balance adjustment on an account.
Future<void> showTransactionFormModal(
  BuildContext context, {
  String? accountId,
  OperationFormMode initialMode = OperationFormMode.expense,
  TransactionModel? existing,
}) {
  final l10n = AppLocalizations.of(context)!;
  final title = existing != null
      ? l10n.editOperationAction
      : (initialMode == OperationFormMode.balanceAdjustment
            ? l10n.adjustBalanceAction
            : l10n.addOperationAction);
  return showAdaptiveFormModal<void>(
    context: context,
    title: title,
    builder: (_) => _TransactionFormBody(
      initialAccountId: existing?.accountId ?? accountId,
      initialMode: existing == null
          ? initialMode
          : switch (existing.type) {
              TransactionType.income => OperationFormMode.income,
              TransactionType.expense => OperationFormMode.expense,
              TransactionType.balanceAdjustment =>
                OperationFormMode.balanceAdjustment,
              _ => initialMode,
            },
      existing: existing,
    ),
  );
}

class _TransactionFormBody extends ConsumerStatefulWidget {
  const _TransactionFormBody({
    this.initialAccountId,
    required this.initialMode,
    this.existing,
  });

  final String? initialAccountId;
  final OperationFormMode initialMode;
  final TransactionModel? existing;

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
  bool _isSaving = false;
  String? _errorText;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _mode = widget.initialMode;

    final activeAccounts = ref.read(activeAccountsProvider);
    _selectedAccountId =
        widget.initialAccountId ??
        (activeAccounts.isNotEmpty ? activeAccounts.first.id : '');

    final initialAccount = ref.read(accountByIdProvider(_selectedAccountId));
    String initialAmountText = '';
    if (existing != null) {
      initialAmountText = _mode == OperationFormMode.balanceAdjustment
          ? DecimalUtils.toFixedString(existing.signedDelta)
          : DecimalUtils.toFixedString(existing.amount);
    } else if (_mode == OperationFormMode.balanceAdjustment &&
        initialAccount != null) {
      initialAmountText = DecimalUtils.toFixedString(initialAccount.balance);
    }

    _amountController = TextEditingController(text: initialAmountText);
    _categoryController = TextEditingController(
      text: existing?.categoryKey ?? '',
    );
    _noteController = TextEditingController(text: existing?.note ?? '');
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
    final colorScheme = theme.colorScheme;
    final activeAccounts = ref.watch(activeAccountsProvider);
    final selectedAccount = ref.watch(accountByIdProvider(_selectedAccountId));

    if (selectedAccount == null) {
      return Text(l10n.noActiveAccounts);
    }

    final parsedInput = DecimalUtils.tryParseUserInput(_amountController.text);
    final deltaPreview =
        !_isEditing &&
            _mode == OperationFormMode.balanceAdjustment &&
            parsedInput != null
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
          if (_errorText != null) ...<Widget>[
            Container(
              padding: const EdgeInsets.all(VlasneSpacing.sm),
              decoration: BoxDecoration(
                color: colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(VlasneRadii.badge),
              ),
              child: Text(
                _errorText!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ),
            const SizedBox(height: VlasneSpacing.md),
          ],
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
                if (!_isEditing) {
                  if (next == OperationFormMode.balanceAdjustment) {
                    _amountController.text = DecimalUtils.toFixedString(
                      selectedAccount.balance,
                    );
                  } else {
                    _amountController.clear();
                  }
                }
              });
            },
          ),
          const SizedBox(height: VlasneSpacing.md),
          if (widget.initialAccountId == null || _isEditing) ...<Widget>[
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
                final nextAccount = ref.read(accountByIdProvider(value));
                setState(() {
                  _selectedAccountId = value;
                  if (!_isEditing &&
                      _mode == OperationFormMode.balanceAdjustment &&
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
          if (!_isEditing && _mode == OperationFormMode.balanceAdjustment) ...<Widget>[
            Container(
              padding: const EdgeInsets.all(VlasneSpacing.md),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(VlasneRadii.input),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    l10n.currentBalanceLabel,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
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
              labelText:
                  !_isEditing && _mode == OperationFormMode.balanceAdjustment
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
                if (!_isEditing &&
                    DecimalUtils.round(parsed) == selectedAccount.balance) {
                  return l10n.validationSameAdjustment;
                }
                if (_isEditing && parsed == Decimal.zero) {
                  return l10n.validationPositiveAmount;
                }
                if (!_isEditing &&
                    !AccountRules.isBalanceValid(
                      accountType: selectedAccount.accountType,
                      balance: parsed,
                      creditLimit: selectedAccount.creditLimit,
                    )) {
                  if (selectedAccount.accountType == AccountType.creditCard &&
                      selectedAccount.creditLimit != null &&
                      selectedAccount.creditLimit! > Decimal.zero) {
                    return l10n.validationCreditLimitExceeded(
                      DecimalUtils.toFixedString(selectedAccount.creditLimit!),
                      selectedAccount.currencyCode,
                    );
                  }
                  return l10n.validationBalanceNonNegative;
                }
                return null;
              }
              if (parsed <= Decimal.zero) {
                return l10n.validationPositiveAmount;
              }
              if (!_isEditing && _mode == OperationFormMode.expense) {
                final projected = DecimalUtils.subtract(
                  selectedAccount.balance,
                  parsed,
                );
                if (!AccountRules.isBalanceValid(
                  accountType: selectedAccount.accountType,
                  balance: projected,
                  creditLimit: selectedAccount.creditLimit,
                )) {
                  if (selectedAccount.accountType == AccountType.creditCard &&
                      selectedAccount.creditLimit != null &&
                      selectedAccount.creditLimit! > Decimal.zero) {
                    return l10n.validationCreditLimitExceeded(
                      DecimalUtils.toFixedString(selectedAccount.creditLimit!),
                      selectedAccount.currencyCode,
                    );
                  }
                  return l10n.validationBalanceNonNegative;
                }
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
                    color: colorScheme.onSurfaceVariant,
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
                onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
                child: Text(l10n.cancelAction),
              ),
              const SizedBox(width: VlasneSpacing.sm),
              FilledButton(
                key: const ValueKey<String>('operation_save_button'),
                onPressed: _isSaving ? null : () => _submit(selectedAccount),
                child: Text(l10n.saveAction),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _submit(AccountModel selectedAccount) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      final amount = DecimalUtils.tryParseUserInput(_amountController.text)!;
      final baseCurrency = ref.read(baseCurrencyProvider);
      final controller = ref.read(transactionsControllerProvider.notifier);
      final existing = widget.existing;

      if (existing != null) {
        final type = switch (_mode) {
          OperationFormMode.income => TransactionType.income,
          OperationFormMode.expense => TransactionType.expense,
          OperationFormMode.balanceAdjustment =>
            TransactionType.balanceAdjustment,
        };
        await controller.updateTransaction(
          transactionId: existing.id,
          accountId: selectedAccount.id,
          type: type,
          amount: amount.abs(),
          baseCurrencyCode: baseCurrency.code,
          categoryKey: _categoryController.text,
          note: _noteController.text,
          isNegativeAdjustment:
              _mode == OperationFormMode.balanceAdjustment &&
              amount < Decimal.zero,
        );
      } else if (_mode == OperationFormMode.balanceAdjustment) {
        await controller.createBalanceAdjustment(
          accountId: selectedAccount.id,
          targetBalance: amount,
          baseCurrencyCode: baseCurrency.code,
          note: _noteController.text,
        );
      } else {
        await controller.createTransaction(
          accountId: selectedAccount.id,
          type: _mode == OperationFormMode.income
              ? TransactionType.income
              : TransactionType.expense,
          amount: amount,
          baseCurrencyCode: baseCurrency.code,
          categoryKey: _categoryController.text,
          note: _noteController.text,
        );
      }

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (error is SyncWriteBlockedException &&
          error.status == SyncStatus.hijacked) {
        return;
      }
      if (mounted) {
        setState(() {
          _errorText = localizeSyncMutationError(l10n, error);
          _isSaving = false;
        });
      }
    }
  }
}
