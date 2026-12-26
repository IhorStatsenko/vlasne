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
import '../../../core/widgets/adaptive_form_modal.dart';
import '../../../l10n/app_localizations.dart';
import '../../fx_rates/providers/fx_rates_providers.dart';
import '../../sync/models/backup_envelope.dart';
import '../../sync/widgets/sync_error_formatter.dart';
import '../../transactions/providers/transactions_providers.dart';
import '../domain/account_models.dart';
import '../domain/account_rules.dart';
import 'accounts_providers.dart';

/// Opens an adaptive modal form for creating or editing a paired (same-currency
/// or multicurrency) transfer between two active accounts.
Future<void> showTransferFormModal(
  BuildContext context, {
  String? initialSourceAccountId,
  TransactionModel? existingOutLeg,
  TransactionModel? existingInLeg,
}) {
  final l10n = AppLocalizations.of(context)!;
  final isEditing = existingOutLeg != null && existingInLeg != null;
  return showAdaptiveFormModal<void>(
    context: context,
    title: isEditing ? l10n.editTransferAction : l10n.multicurrencyTransferTitle,
    builder: (_) => _TransferFormBody(
      initialSourceAccountId: initialSourceAccountId,
      existingOutLeg: existingOutLeg,
      existingInLeg: existingInLeg,
    ),
  );
}

class _TransferFormBody extends ConsumerStatefulWidget {
  const _TransferFormBody({
    this.initialSourceAccountId,
    this.existingOutLeg,
    this.existingInLeg,
  });

  final String? initialSourceAccountId;
  final TransactionModel? existingOutLeg;
  final TransactionModel? existingInLeg;

  @override
  ConsumerState<_TransferFormBody> createState() => _TransferFormBodyState();
}

class _TransferFormBodyState extends ConsumerState<_TransferFormBody> {
  final _formKey = GlobalKey<FormState>();
  late String _sourceId;
  late String _destinationId;
  late final TextEditingController _debitController;
  late final TextEditingController _creditController;
  late final TextEditingController _feeController;
  late final TextEditingController _noteController;

  bool _creditManuallyEdited = false;
  bool _isSaving = false;
  String? _errorText;

  bool get _isEditing =>
      widget.existingOutLeg != null && widget.existingInLeg != null;

  @override
  void initState() {
    super.initState();
    final activeAccounts = ref.read(activeAccountsProvider);
    final outLeg = widget.existingOutLeg;
    final inLeg = widget.existingInLeg;

    if (outLeg != null && inLeg != null) {
      _sourceId = outLeg.accountId;
      _destinationId = inLeg.accountId;
      _debitController = TextEditingController(
        text: DecimalUtils.toFixedString(outLeg.amount),
      );
      _creditController = TextEditingController(
        text: DecimalUtils.toFixedString(inLeg.amount),
      );
      _feeController = TextEditingController(
        text: outLeg.feeAmount == null
            ? ''
            : DecimalUtils.toFixedString(outLeg.feeAmount!),
      );
      _noteController = TextEditingController(text: outLeg.note ?? '');
      _creditManuallyEdited = true;
    } else {
      _sourceId =
          widget.initialSourceAccountId ??
          (activeAccounts.isNotEmpty ? activeAccounts.first.id : '');

      _destinationId = '';
      for (final account in activeAccounts) {
        if (account.id != _sourceId) {
          _destinationId = account.id;
          break;
        }
      }
      if (_destinationId.isEmpty && activeAccounts.isNotEmpty) {
        _destinationId = activeAccounts.first.id;
      }

      _debitController = TextEditingController(text: '500.00');
      _creditController = TextEditingController();
      _feeController = TextEditingController();
      _noteController = TextEditingController();

      _syncCreditFromDebit();
    }
  }

  @override
  void dispose() {
    _debitController.dispose();
    _creditController.dispose();
    _feeController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _syncCreditFromDebit() {
    final source = ref.read(accountByIdProvider(_sourceId));
    final destination = ref.read(accountByIdProvider(_destinationId));
    if (source == null || destination == null) return;

    final debit = DecimalUtils.tryParseUserInput(_debitController.text);
    if (debit == null || debit <= Decimal.zero) return;

    if (source.currencyCode == destination.currencyCode) {
      _creditController.text = DecimalUtils.toFixedString(debit);
      return;
    }

    if (!_creditManuallyEdited) {
      final converter = ref.read(fxConverterProvider);
      if (converter != null) {
        final converted = FxConversionUtils.convert(
          amount: debit,
          fromCurrency: source.currencyCode,
          toCurrency: destination.currencyCode,
          usdToUah: converter.usdToUah,
          eurToUah: converter.eurToUah,
        );
        _creditController.text = DecimalUtils.toFixedString(converted);
      } else {
        _creditController.text = DecimalUtils.toFixedString(debit);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final activeAccounts = ref.watch(activeAccountsProvider);
    final source = ref.watch(accountByIdProvider(_sourceId));
    final destination = ref.watch(accountByIdProvider(_destinationId));

    if (activeAccounts.length < 2 || source == null || destination == null) {
      return Text(l10n.noActiveAccounts);
    }

    final dropdownAccounts = <AccountModel>[
      ...activeAccounts,
      if (!activeAccounts.any((a) => a.id == source.id)) source,
      if (!activeAccounts.any((a) => a.id == destination.id) &&
          destination.id != source.id)
        destination,
    ];

    final isSameCurrency = source.currencyCode == destination.currencyCode;
    final debitAmount = DecimalUtils.tryParseUserInput(_debitController.text);
    final creditAmount = DecimalUtils.tryParseUserInput(_creditController.text);

    String? effectiveRateText;
    if (debitAmount != null &&
        creditAmount != null &&
        debitAmount > Decimal.zero &&
        creditAmount > Decimal.zero) {
      final effectiveRate = DecimalUtils.divide(
        creditAmount,
        debitAmount,
        scale: DecimalUtils.fxRateScale,
      );
      effectiveRateText =
          '1 ${source.currencyCode} = '
          '${DecimalUtils.toFixedString(effectiveRate, fractionDigits: DecimalUtils.fxRateScale)} '
          '${destination.currencyCode}';
    }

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
                color: theme.colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(VlasneRadii.badge),
              ),
              child: Text(
                _errorText!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onErrorContainer,
                ),
              ),
            ),
            const SizedBox(height: VlasneSpacing.md),
          ],
          Text(
            l10n.multicurrencyTransferSubtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: VlasneSpacing.md),
          DropdownButtonFormField<String>(
            key: const ValueKey<String>('transfer_source_dropdown'),
            initialValue: _sourceId,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.sourceAccountLabel),
            items: dropdownAccounts
                .map(
                  (AccountModel account) => DropdownMenuItem<String>(
                    value: account.id,
                    child: Text(
                      '${account.name} (${DecimalUtils.toFixedString(account.balance)} ${account.currencyCode})',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(growable: false),
            onChanged: (String? value) {
              if (value == null) return;
              setState(() {
                _sourceId = value;
                _creditManuallyEdited = false;
                _syncCreditFromDebit();
              });
            },
          ),
          const SizedBox(height: VlasneSpacing.md),
          DropdownButtonFormField<String>(
            key: const ValueKey<String>('transfer_destination_dropdown'),
            initialValue: _destinationId,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.destinationAccountLabel,
            ),
            items: dropdownAccounts
                .map(
                  (AccountModel account) => DropdownMenuItem<String>(
                    value: account.id,
                    child: Text(
                      '${account.name} (${DecimalUtils.toFixedString(account.balance)} ${account.currencyCode})',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(growable: false),
            validator: (String? value) {
              if (value == null || value == _sourceId) {
                return l10n.validationDifferentAccounts;
              }
              return null;
            },
            onChanged: (String? value) {
              if (value == null) return;
              setState(() {
                _destinationId = value;
                _creditManuallyEdited = false;
                _syncCreditFromDebit();
              });
            },
          ),
          const SizedBox(height: VlasneSpacing.md),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final debitField = TextFormField(
                key: const ValueKey<String>('transfer_debit_field'),
                controller: _debitController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.debitAmountLabel,
                  suffixText: source.currencyCode,
                ),
                onChanged: (_) {
                  setState(() {
                    _syncCreditFromDebit();
                  });
                },
                validator: (String? value) {
                  final parsed = DecimalUtils.tryParseUserInput(value);
                  if (parsed == null) return l10n.validationInvalidNumber;
                  if (parsed <= Decimal.zero) {
                    return l10n.validationPositiveAmount;
                  }
                  if (!_isEditing) {
                    final fee = _feeController.text.trim().isEmpty
                        ? Decimal.zero
                        : (DecimalUtils.tryParseUserInput(
                                _feeController.text,
                              ) ??
                              Decimal.zero);
                    final projected = DecimalUtils.subtract(
                      source.balance,
                      DecimalUtils.add(parsed, fee),
                    );
                    if (!AccountRules.isBalanceValid(
                      accountType: source.accountType,
                      balance: projected,
                      creditLimit: source.creditLimit,
                    )) {
                      if (source.accountType == AccountType.creditCard &&
                          source.creditLimit != null &&
                          source.creditLimit! > Decimal.zero) {
                        return l10n.validationCreditLimitExceeded(
                          DecimalUtils.toFixedString(source.creditLimit!),
                          source.currencyCode,
                        );
                      }
                      return l10n.validationBalanceNonNegative;
                    }
                  }
                  return null;
                },
              );

              final creditField = TextFormField(
                key: const ValueKey<String>('transfer_credit_field'),
                controller: _creditController,
                readOnly: isSameCurrency,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.creditAmountLabel,
                  suffixText: destination.currencyCode,
                ),
                onChanged: (_) {
                  setState(() {
                    _creditManuallyEdited = !isSameCurrency;
                  });
                },
                validator: (String? value) {
                  final parsed = DecimalUtils.tryParseUserInput(value);
                  if (parsed == null) return l10n.validationInvalidNumber;
                  if (parsed <= Decimal.zero) {
                    return l10n.validationPositiveAmount;
                  }
                  if (!_isEditing) {
                    final fee = _feeController.text.trim().isEmpty
                        ? Decimal.zero
                        : (DecimalUtils.tryParseUserInput(
                                _feeController.text,
                              ) ??
                              Decimal.zero);
                    final projected = DecimalUtils.subtract(
                      source.balance,
                      DecimalUtils.add(parsed, fee),
                    );
                    if (!AccountRules.isBalanceValid(
                      accountType: source.accountType,
                      balance: projected,
                      creditLimit: source.creditLimit,
                    )) {
                      if (source.accountType == AccountType.creditCard &&
                          source.creditLimit != null &&
                          source.creditLimit! > Decimal.zero) {
                        return l10n.validationCreditLimitExceeded(
                          DecimalUtils.toFixedString(source.creditLimit!),
                          source.currencyCode,
                        );
                      }
                      return l10n.validationBalanceNonNegative;
                    }
                  }
                  return null;
                },
              );

              if (constraints.maxWidth < 360) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    debitField,
                    const SizedBox(height: VlasneSpacing.md),
                    creditField,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(child: debitField),
                  const SizedBox(width: VlasneSpacing.md),
                  Expanded(child: creditField),
                ],
              );
            },
          ),
          if (effectiveRateText != null) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            Container(
              key: const ValueKey<String>('transfer_effective_rate_pill'),
              padding: const EdgeInsets.symmetric(
                horizontal: VlasneSpacing.md,
                vertical: VlasneSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: colors.transferContainer,
                borderRadius: BorderRadius.circular(VlasneRadii.input),
                border: Border.all(
                  color: colors.transfer.withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    l10n.effectiveExchangeRateLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.transfer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    effectiveRateText,
                    style: VlasneTypography.amountSecondary(context).copyWith(
                      color: colors.transfer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: VlasneSpacing.md),
          TextFormField(
            key: const ValueKey<String>('transfer_fee_field'),
            controller: _feeController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.optionalFeeLabel,
              suffixText: source.currencyCode,
            ),
            validator: (String? value) {
              if (value == null || value.trim().isEmpty) return null;
              final parsed = DecimalUtils.tryParseUserInput(value);
              if (parsed == null) return l10n.validationInvalidNumber;
              if (parsed < Decimal.zero) return l10n.validationNonNegativeFee;
              return null;
            },
          ),
          const SizedBox(height: VlasneSpacing.md),
          TextFormField(
            key: const ValueKey<String>('transfer_note_field'),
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
                key: const ValueKey<String>('transfer_save_button'),
                onPressed: _isSaving
                    ? null
                    : () => _submit(source, destination),
                child: Text(l10n.saveAction),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _submit(AccountModel source, AccountModel destination) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      final debit = DecimalUtils.tryParseUserInput(_debitController.text)!;
      final credit = DecimalUtils.tryParseUserInput(_creditController.text)!;
      final fee = _feeController.text.trim().isEmpty
          ? null
          : DecimalUtils.tryParseUserInput(_feeController.text);
      final baseCurrency = ref.read(baseCurrencyProvider);
      final controller = ref.read(transactionsControllerProvider.notifier);

      if (_isEditing) {
        await controller.updateTransfer(
          transferGroupId: widget.existingOutLeg!.transferGroupId!,
          sourceAccountId: source.id,
          destinationAccountId: destination.id,
          debitAmount: debit,
          creditAmount: credit,
          feeAmount: fee,
          baseCurrencyCode: baseCurrency.code,
          note: _noteController.text,
        );
      } else {
        await controller.createTransfer(
          sourceAccountId: source.id,
          destinationAccountId: destination.id,
          debitAmount: debit,
          creditAmount: credit,
          feeAmount: fee,
          baseCurrencyCode: baseCurrency.code,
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
