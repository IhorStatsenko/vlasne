import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../core/theme/vlasne_typography.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../../core/widgets/adaptive_form_modal.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/presentation/dashboard_state_provider.dart';
import '../domain/account_models.dart';
import 'accounts_state_provider.dart';

/// Opens an adaptive modal form for creating a paired (same-currency or
/// multicurrency) transfer between two active accounts.
Future<void> showTransferFormModal(
  BuildContext context, {
  String? initialSourceAccountId,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showAdaptiveFormModal<void>(
    context: context,
    title: l10n.multicurrencyTransferTitle,
    builder: (_) => _TransferFormBody(
      initialSourceAccountId: initialSourceAccountId,
    ),
  );
}

class _TransferFormBody extends ConsumerStatefulWidget {
  const _TransferFormBody({this.initialSourceAccountId});

  final String? initialSourceAccountId;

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

  @override
  void initState() {
    super.initState();
    final activeAccounts = ref.read(accountsStateProvider).activeAccounts;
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

  @override
  void dispose() {
    _debitController.dispose();
    _creditController.dispose();
    _feeController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _syncCreditFromDebit() {
    final accountsState = ref.read(accountsStateProvider);
    final source = accountsState.findAccountById(_sourceId);
    final destination = accountsState.findAccountById(_destinationId);
    if (source == null || destination == null) return;

    final debit = DecimalUtils.tryParseUserInput(_debitController.text);
    if (debit == null || debit <= Decimal.zero) return;

    if (source.currencyCode == destination.currencyCode) {
      _creditController.text = DecimalUtils.toFixedString(debit);
      return;
    }

    if (!_creditManuallyEdited) {
      final dashboard = ref.read(dashboardStateProvider);
      final converted = FxConversionUtils.convert(
        amount: debit,
        fromCurrency: source.currencyCode,
        toCurrency: destination.currencyCode,
        usdToUah: dashboard.usdToUah,
        eurToUah: dashboard.eurToUah,
      );
      _creditController.text = DecimalUtils.toFixedString(converted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final accountsState = ref.watch(accountsStateProvider);
    final activeAccounts = accountsState.activeAccounts;
    final source = accountsState.findAccountById(_sourceId);
    final destination = accountsState.findAccountById(_destinationId);

    if (activeAccounts.length < 2 || source == null || destination == null) {
      return Text(l10n.noActiveAccounts);
    }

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
            items: activeAccounts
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
            items: activeAccounts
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
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.cancelAction),
              ),
              const SizedBox(width: VlasneSpacing.sm),
              FilledButton(
                key: const ValueKey<String>('transfer_save_button'),
                onPressed: () => _submit(source, destination),
                child: Text(l10n.saveAction),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _submit(AccountModel source, AccountModel destination) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final debit = DecimalUtils.tryParseUserInput(_debitController.text)!;
    final credit = DecimalUtils.tryParseUserInput(_creditController.text)!;
    final fee = _feeController.text.trim().isEmpty
        ? null
        : DecimalUtils.tryParseUserInput(_feeController.text);

    final dashboard = ref.read(dashboardStateProvider);
    final sourceFx = FxConversionUtils.rateToUah(
      currencyCode: source.currencyCode,
      usdToUah: dashboard.usdToUah,
      eurToUah: dashboard.eurToUah,
    );
    final destFx = FxConversionUtils.rateToUah(
      currencyCode: destination.currencyCode,
      usdToUah: dashboard.usdToUah,
      eurToUah: dashboard.eurToUah,
    );

    ref
        .read(accountsStateProvider.notifier)
        .createTransfer(
          sourceAccountId: source.id,
          destinationAccountId: destination.id,
          debitAmount: debit,
          creditAmount: credit,
          feeAmount: fee,
          sourceFxRateSnapshot: sourceFx,
          destinationFxRateSnapshot: destFx,
          baseCurrencyCode: dashboard.baseCurrency.code,
          note: _noteController.text,
        );

    Navigator.of(context).pop();
  }
}
