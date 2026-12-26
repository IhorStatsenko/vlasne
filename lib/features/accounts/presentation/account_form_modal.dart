import 'package:decimal/decimal.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/adaptive_form_modal.dart';
import '../../../l10n/app_localizations.dart';
import '../../sync/models/backup_envelope.dart';
import '../../sync/widgets/sync_error_formatter.dart';
import '../domain/account_models.dart';
import '../domain/account_rules.dart';
import 'accounts_providers.dart';

/// Opens an adaptive modal form to create a new account or edit [existing].
Future<void> showAccountFormModal(
  BuildContext context, {
  AccountModel? existing,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showAdaptiveFormModal<void>(
    context: context,
    title: existing == null ? l10n.addAccountAction : l10n.editAccountAction,
    builder: (_) => _AccountFormBody(existing: existing),
  );
}

/// Input formatter allowing digits, a single `.` or `,` decimal separator, and
/// optionally a single leading `-` sign.
class _DecimalInputFormatter extends TextInputFormatter {
  const _DecimalInputFormatter({required this.allowNegative});

  final bool allowNegative;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    if (text.isEmpty) return newValue;

    final pattern = allowNegative
        ? RegExp(r'^-?\d*([.,]\d*)?$')
        : RegExp(r'^\d*([.,]\d*)?$');
    if (pattern.hasMatch(text)) {
      return newValue;
    }
    return oldValue;
  }
}

class _AccountFormBody extends ConsumerStatefulWidget {
  const _AccountFormBody({this.existing});

  final AccountModel? existing;

  @override
  ConsumerState<_AccountFormBody> createState() => _AccountFormBodyState();
}

class _AccountFormBodyState extends ConsumerState<_AccountFormBody> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final FocusNode _nameFocusNode;
  late final TextEditingController _bankNameController;
  late final FocusNode _bankNameFocusNode;
  late final TextEditingController _balanceController;
  late final FocusNode _balanceFocusNode;
  late final TextEditingController _cardNumberController;
  late final TextEditingController _creditLimitController;
  late final TextEditingController _gracePeriodController;
  late final TextEditingController _reminderDaysController;
  late final FocusNode _reminderDaysFocusNode;
  late final TextEditingController _targetAmountController;

  late AccountType _accountType;
  late String _currencyCode;
  late bool _includeInNetWorth;
  bool _reminderInitialized = false;
  bool _showAllBankOptions = false;
  String? _bankTextAtArrowTap;
  int _bankDropdownNonce = 0;
  bool _isSaving = false;
  String? _errorText;

  static const List<String> _supportedCurrencies = <String>[
    'UAH',
    'USD',
    'EUR',
  ];

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _accountType = existing?.accountType ?? AccountType.debitCard;
    _currencyCode = existing?.currencyCode ?? 'UAH';
    _includeInNetWorth = existing?.includeInNetWorth ?? true;

    _nameController = TextEditingController(text: existing?.name ?? '');
    _nameFocusNode = FocusNode();
    _bankNameController = TextEditingController(text: existing?.bankName ?? '');
    _bankNameFocusNode = FocusNode()..addListener(_handleBankFocusChange);
    _balanceController = TextEditingController(
      text: existing == null
          ? '0.00'
          : DecimalUtils.toFixedString(existing.balance),
    );
    _balanceFocusNode = FocusNode()..addListener(_handleBalanceFocusChange);

    _cardNumberController = TextEditingController(
      text: existing?.cardLast4 ?? '',
    );
    _creditLimitController = TextEditingController(
      text: existing?.creditLimit == null
          ? ''
          : DecimalUtils.toFixedString(existing!.creditLimit!),
    );
    _gracePeriodController = TextEditingController(
      text: existing?.gracePeriodDays?.toString() ?? '',
    );
    _reminderDaysController = TextEditingController(
      text: existing == null
          ? (_accountType == AccountType.creditCard ? '7' : '')
          : (existing.reminderDaysBefore?.toString() ?? ''),
    );
    _reminderDaysFocusNode = FocusNode()
      ..addListener(_handleReminderDaysFocusChange);
    _reminderInitialized = existing != null ||
        _accountType == AccountType.creditCard;
    _targetAmountController = TextEditingController(
      text: existing?.targetAmount == null
          ? ''
          : DecimalUtils.toFixedString(existing!.targetAmount!),
    );
  }

  void _handleBankFocusChange() {
    if (!_bankNameFocusNode.hasFocus) {
      _showAllBankOptions = false;
      _bankTextAtArrowTap = null;
    }
  }

  void _handleBalanceFocusChange() =>
      _selectAllOnFocus(_balanceFocusNode, _balanceController);

  void _handleReminderDaysFocusChange() =>
      _selectAllOnFocus(_reminderDaysFocusNode, _reminderDaysController);

  void _selectAllOnFocus(FocusNode focusNode, TextEditingController controller) {
    if (!focusNode.hasFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !focusNode.hasFocus) return;
      controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: controller.text.length,
      );
    });
  }

  void _showAllBankSuggestions() {
    setState(() {
      _showAllBankOptions = true;
      _bankTextAtArrowTap = _bankNameController.text;
      _bankDropdownNonce += 1;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _bankNameFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _bankNameFocusNode.removeListener(_handleBankFocusChange);
    _balanceFocusNode.removeListener(_handleBalanceFocusChange);
    _reminderDaysFocusNode.removeListener(_handleReminderDaysFocusChange);
    _nameController.dispose();
    _nameFocusNode.dispose();
    _bankNameController.dispose();
    _bankNameFocusNode.dispose();
    _balanceController.dispose();
    _balanceFocusNode.dispose();
    _cardNumberController.dispose();
    _creditLimitController.dispose();
    _gracePeriodController.dispose();
    _reminderDaysController.dispose();
    _reminderDaysFocusNode.dispose();
    _targetAmountController.dispose();
    super.dispose();
  }

  void _onAccountTypeChanged(AccountType? value) {
    if (value == null || value == _accountType) return;
    setState(() {
      _accountType = value;
      if (value == AccountType.creditCard && !_reminderInitialized) {
        _reminderDaysController.text = '7';
        _reminderInitialized = true;
      }
      if (value != AccountType.creditCard &&
          _balanceController.text.trim().startsWith('-')) {
        _balanceController.text = '0.00';
      }
    });
  }

  Decimal? _parseOptionalDecimal(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return DecimalUtils.tryParseUserInput(trimmed);
  }

  int? _parseOptionalInt(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return int.tryParse(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEditing = widget.existing != null;
    final isCard = AccountRules.supportsCardNumber(_accountType);
    final isBankSupported = AccountRules.supportsBankName(_accountType);
    final isCreditCard = _accountType == AccountType.creditCard;
    final isOther = _accountType == AccountType.other;
    final existingAccounts =
        ref.watch(watchAccountsProvider).value ?? const <AccountModel>[];
    final nameSuggestions = AccountRules.mergeUniqueSuggestions(
      VlasneFormatters.accountNameSuggestions(l10n, _accountType),
      existingAccounts
          .where((account) => account.accountType == _accountType)
          .map((account) => account.name),
    );
    final bankSuggestions = AccountRules.mergeUniqueSuggestions(
      AccountRules.bankServicePresets,
      existingAccounts
          .map((account) => account.bankName)
          .whereType<String>(),
    );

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
          DropdownButtonFormField<AccountType>(
            key: const ValueKey<String>('account_type_dropdown'),
            initialValue: _accountType,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.accountTypeLabel),
            items: AccountType.values
                .map(
                  (type) => DropdownMenuItem<AccountType>(
                    value: type,
                    child: Text(
                      VlasneFormatters.accountTypeLabel(l10n, type),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(growable: false),
            onChanged: _onAccountTypeChanged,
          ),
          const SizedBox(height: VlasneSpacing.md),
          _AccountNameAutocompleteField(
            controller: _nameController,
            focusNode: _nameFocusNode,
            labelText: l10n.accountNameLabel,
            requiredMessage: l10n.validationRequiredField,
            suggestions: nameSuggestions,
          ),
          if (isBankSupported) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return RawAutocomplete<String>(
                  key: ValueKey<String>(
                    'bank_service_autocomplete_$_bankDropdownNonce',
                  ),
                  textEditingController: _bankNameController,
                  focusNode: _bankNameFocusNode,
                  optionsBuilder: (TextEditingValue value) {
                    if (_showAllBankOptions &&
                        value.text == _bankTextAtArrowTap) {
                      return bankSuggestions;
                    }
                    _showAllBankOptions = false;
                    _bankTextAtArrowTap = null;
                    final query = value.text.trim().toLowerCase();
                    if (query.isEmpty) return bankSuggestions;
                    final matches = bankSuggestions
                        .where((item) => item.toLowerCase().contains(query))
                        .toList(growable: false);
                    return matches.isEmpty
                        ? const Iterable<String>.empty()
                        : matches;
                  },
                  onSelected: (String selection) {
                    _showAllBankOptions = false;
                    _bankTextAtArrowTap = null;
                    _bankNameController.text = selection;
                    _bankNameController.selection = TextSelection.collapsed(
                      offset: selection.length,
                    );
                  },
                  fieldViewBuilder: (
                    BuildContext fieldContext,
                    TextEditingController controller,
                    FocusNode focusNode,
                    VoidCallback onFieldSubmitted,
                  ) {
                    return TextFormField(
                      key: const ValueKey<String>('account_bank_name_field'),
                      controller: controller,
                      focusNode: focusNode,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: l10n.bankServiceLabel,
                        suffixIcon: IconButton(
                          key: const ValueKey<String>(
                            'account_bank_name_dropdown_button',
                          ),
                          tooltip: l10n.bankServiceLabel,
                          icon: const Icon(Icons.keyboard_arrow_down),
                          onPressed: _showAllBankSuggestions,
                        ),
                      ),
                      onFieldSubmitted: (_) => onFieldSubmitted(),
                    );
                  },
                  optionsViewBuilder: (
                    BuildContext optionsContext,
                    AutocompleteOnSelected<String> onSelected,
                    Iterable<String> options,
                  ) {
                    return _ScrollableAutocompleteOptions(
                      maxWidth: constraints.maxWidth,
                      options: options,
                      onSelected: onSelected,
                    );
                  },
                );
              },
            ),
          ],
          const SizedBox(height: VlasneSpacing.md),
          DropdownButtonFormField<String>(
            key: const ValueKey<String>('account_currency_dropdown'),
            initialValue: _currencyCode,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.currencyLabel),
            items: _supportedCurrencies
                .map(
                  (code) => DropdownMenuItem<String>(
                    value: code,
                    child: Text(code),
                  ),
                )
                .toList(growable: false),
            onChanged: (String? value) {
              if (value != null) {
                setState(() => _currencyCode = value);
              }
            },
          ),
          if (isCard) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            TextFormField(
              key: const ValueKey<String>('account_card_number_field'),
              controller: _cardNumberController,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'[\d\s]')),
              ],
              decoration: InputDecoration(
                labelText: l10n.cardNumberLabel,
                hintText: l10n.cardNumberHint,
              ),
              validator: (String? value) {
                if (!AccountRules.isValidCardNumberInput(value)) {
                  return l10n.validationCardNumberMinDigits;
                }
                return null;
              },
            ),
          ],
          if (!isEditing) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            TextFormField(
              key: const ValueKey<String>('account_balance_field'),
              controller: _balanceController,
              focusNode: _balanceFocusNode,
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
                signed: isCreditCard,
              ),
              inputFormatters: <TextInputFormatter>[
                _DecimalInputFormatter(allowNegative: isCreditCard),
              ],
              decoration: InputDecoration(
                labelText: l10n.initialBalanceLabel,
                suffixText: _currencyCode,
              ),
              validator: (String? value) {
                final parsed = DecimalUtils.tryParseUserInput(value);
                if (parsed == null) {
                  return l10n.validationInvalidNumber;
                }
                final parsedLimit = isCreditCard
                    ? _parseOptionalDecimal(_creditLimitController.text)
                    : null;
                if (!AccountRules.isBalanceValid(
                  accountType: _accountType,
                  balance: parsed,
                  creditLimit: parsedLimit,
                )) {
                  if (isCreditCard &&
                      parsedLimit != null &&
                      parsedLimit > Decimal.zero) {
                    return l10n.validationCreditLimitExceeded(
                      DecimalUtils.toFixedString(parsedLimit),
                      _currencyCode,
                    );
                  }
                  return l10n.validationBalanceNonNegative;
                }
                return null;
              },
            ),
          ],
          if (isCreditCard) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            TextFormField(
              key: const ValueKey<String>('account_credit_limit_field'),
              controller: _creditLimitController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: const <TextInputFormatter>[
                _DecimalInputFormatter(allowNegative: false),
              ],
              decoration: InputDecoration(
                labelText: l10n.creditLimitLabel,
                suffixText: _currencyCode,
              ),
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) return null;
                final parsed = DecimalUtils.tryParseUserInput(value);
                if (parsed == null) return l10n.validationInvalidNumber;
                if (parsed < Decimal.zero) {
                  return l10n.validationNonNegativeNumber;
                }
                return null;
              },
            ),
            const SizedBox(height: VlasneSpacing.md),
            TextFormField(
              key: const ValueKey<String>('account_grace_period_field'),
              controller: _gracePeriodController,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                labelText: l10n.gracePeriodDaysLabel,
                hintText: '60',
              ),
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) return null;
                final parsed = int.tryParse(value.trim());
                if (parsed == null || parsed <= 0) {
                  return l10n.validationPositiveInteger;
                }
                return null;
              },
            ),
            const SizedBox(height: VlasneSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  l10n.reminderDaysBeforePrefix,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(width: VlasneSpacing.sm),
                SizedBox(
                  width: 76,
                  child: TextFormField(
                    key: const ValueKey<String>('account_reminder_days_field'),
                    controller: _reminderDaysController,
                    focusNode: _reminderDaysFocusNode,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: const InputDecoration(
                      isDense: true,
                      hintText: '7',
                    ),
                    validator: (String? value) {
                      if (value == null || value.trim().isEmpty) return null;
                      final parsed = int.tryParse(value.trim());
                      if (parsed == null || parsed <= 0) {
                        return l10n.validationPositiveInteger;
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: VlasneSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.reminderDaysBeforeSuffix,
                    style: theme.textTheme.bodyMedium,
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ],
          if (isOther) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            TextFormField(
              key: const ValueKey<String>('account_target_amount_field'),
              controller: _targetAmountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: const <TextInputFormatter>[
                _DecimalInputFormatter(allowNegative: false),
              ],
              decoration: InputDecoration(
                labelText: l10n.targetAmountLabel,
                suffixText: _currencyCode,
              ),
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) return null;
                final parsed = DecimalUtils.tryParseUserInput(value);
                if (parsed == null) return l10n.validationInvalidNumber;
                if (parsed < Decimal.zero) {
                  return l10n.validationNonNegativeNumber;
                }
                return null;
              },
            ),
          ],
          const SizedBox(height: VlasneSpacing.sm),
          SwitchListTile(
            key: const ValueKey<String>('account_include_net_worth_switch'),
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.includeInNetWorthToggle),
            value: _includeInNetWorth,
            onChanged: (bool value) =>
                setState(() => _includeInNetWorth = value),
          ),
          const SizedBox(height: VlasneSpacing.lg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints buttonConstraints) {
              final isNarrow = buttonConstraints.maxWidth < 360;
              final buttonPadding = isNarrow
                  ? const EdgeInsets.symmetric(
                      horizontal: VlasneSpacing.md,
                      vertical: VlasneSpacing.md,
                    )
                  : null;
              final cancelButton = OutlinedButton(
                style: buttonPadding == null
                    ? null
                    : OutlinedButton.styleFrom(padding: buttonPadding),
                onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
                child: Text(
                  l10n.cancelAction,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              );
              final saveButton = FilledButton(
                key: const ValueKey<String>('account_save_button'),
                style: buttonPadding == null
                    ? null
                    : FilledButton.styleFrom(padding: buttonPadding),
                onPressed: _isSaving ? null : _submit,
                child: Text(
                  l10n.saveAction,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              );

              if (isNarrow) {
                return Row(
                  children: <Widget>[
                    Expanded(child: cancelButton),
                    const SizedBox(width: VlasneSpacing.sm),
                    Expanded(child: saveButton),
                  ],
                );
              }
              return Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  cancelButton,
                  const SizedBox(width: VlasneSpacing.sm),
                  saveButton,
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      final controller = ref.read(accountsControllerProvider.notifier);
      final existing = widget.existing;
      final isCard = AccountRules.supportsCardNumber(_accountType);
      final isBankSupported = AccountRules.supportsBankName(_accountType);
      final isCreditCard = _accountType == AccountType.creditCard;
      final isOther = _accountType == AccountType.other;

      final cardLast4 = isCard
          ? AccountRules.extractCardLast4(_cardNumberController.text)
          : null;
      final bankName = isBankSupported
          ? AccountRules.normalizeBankName(_bankNameController.text)
          : null;
      final creditLimit = isCreditCard
          ? _parseOptionalDecimal(_creditLimitController.text)
          : null;
      final gracePeriodDays = isCreditCard
          ? _parseOptionalInt(_gracePeriodController.text)
          : null;
      final reminderDaysBefore = isCreditCard
          ? _parseOptionalInt(_reminderDaysController.text)
          : null;
      final targetAmount = isOther
          ? _parseOptionalDecimal(_targetAmountController.text)
          : null;

      if (existing == null) {
        final balance =
            DecimalUtils.tryParseUserInput(_balanceController.text) ??
            Decimal.zero;
        await controller.createAccount(
          name: _nameController.text,
          accountType: _accountType,
          currencyCode: _currencyCode,
          balance: balance,
          includeInNetWorth: _includeInNetWorth,
          cardLast4: cardLast4,
          creditLimit: creditLimit,
          gracePeriodDays: gracePeriodDays,
          reminderDaysBefore: reminderDaysBefore,
          targetAmount: targetAmount,
          bankName: bankName,
        );
      } else {
        await controller.updateAccount(
          accountId: existing.id,
          name: _nameController.text,
          accountType: _accountType,
          currencyCode: _currencyCode,
          includeInNetWorth: _includeInNetWorth,
          cardLast4: cardLast4,
          creditLimit: creditLimit,
          gracePeriodDays: gracePeriodDays,
          reminderDaysBefore: reminderDaysBefore,
          targetAmount: targetAmount,
          bankName: bankName,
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

/// Deterministic autocomplete field backed by [OverlayPortal] and
/// [CompositedTransformTarget]/[CompositedTransformFollower].
///
/// Unlike [RawAutocomplete], this widget never caches stale options across
/// [AccountType] switches: the overlay always filters directly from the latest
/// [suggestions] and [controller] value.
class _AccountNameAutocompleteField extends StatefulWidget {
  const _AccountNameAutocompleteField({
    required this.controller,
    required this.focusNode,
    required this.labelText,
    required this.requiredMessage,
    required this.suggestions,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String labelText;
  final String requiredMessage;
  final List<String> suggestions;

  @override
  State<_AccountNameAutocompleteField> createState() =>
      _AccountNameAutocompleteFieldState();
}

class _AccountNameAutocompleteFieldState
    extends State<_AccountNameAutocompleteField> {
  final LayerLink _layerLink = LayerLink();
  final OverlayPortalController _overlayController = OverlayPortalController();
  bool _suppressOverlay = false;
  bool _isSelectingOption = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_handleFocusChange);
    widget.controller.addListener(_handleTextChange);
  }

  @override
  void didUpdateWidget(covariant _AccountNameAutocompleteField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_handleFocusChange);
      widget.focusNode.addListener(_handleFocusChange);
    }
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleTextChange);
      widget.controller.addListener(_handleTextChange);
    }
    if (widget.focusNode.hasFocus && !_suppressOverlay) {
      _scheduleOverlayVisibility(show: true);
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_handleFocusChange);
    widget.controller.removeListener(_handleTextChange);
    super.dispose();
  }

  void _handleFocusChange() {
    if (widget.focusNode.hasFocus) {
      _suppressOverlay = false;
      _scheduleOverlayVisibility(show: true);
    } else if (!_isSelectingOption) {
      _scheduleOverlayVisibility(show: false);
    }
    if (mounted) setState(() {});
  }

  void _handleTextChange() {
    if (widget.focusNode.hasFocus) {
      _suppressOverlay = false;
      _scheduleOverlayVisibility(show: true);
    }
    if (mounted) setState(() {});
  }

  void _scheduleOverlayVisibility({required bool show}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (show) {
        if (!_overlayController.isShowing) {
          _overlayController.show();
        }
      } else if (_overlayController.isShowing) {
        _overlayController.hide();
      }
    });
  }

  List<String> _filteredOptions() {
    final query = widget.controller.text.trim().toLowerCase();
    if (query.isEmpty) return widget.suggestions;
    return widget.suggestions
        .where((item) => item.toLowerCase().contains(query))
        .toList(growable: false);
  }

  void _selectOption(String option) {
    _isSelectingOption = false;
    _suppressOverlay = true;
    widget.controller.text = option;
    widget.controller.selection = TextSelection.collapsed(
      offset: option.length,
    );
    _scheduleOverlayVisibility(show: false);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return OverlayPortal(
          controller: _overlayController,
          overlayChildBuilder: (BuildContext overlayContext) {
            if (!widget.focusNode.hasFocus || _suppressOverlay) {
              return const SizedBox.shrink();
            }
            final options = _filteredOptions();
            if (options.isEmpty) {
              return const SizedBox.shrink();
            }
            return CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              targetAnchor: Alignment.bottomLeft,
              followerAnchor: Alignment.topLeft,
              offset: const Offset(0, 4),
              child: Align(
                alignment: Alignment.topLeft,
                child: Listener(
                  onPointerDown: (_) => _isSelectingOption = true,
                  onPointerCancel: (_) => _isSelectingOption = false,
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(VlasneRadii.input),
                    clipBehavior: Clip.antiAlias,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: 220,
                        minWidth: constraints.maxWidth,
                        maxWidth: constraints.maxWidth,
                      ),
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: options.length,
                        itemBuilder: (BuildContext itemContext, int index) {
                          final option = options[index];
                          return ListTile(
                            dense: true,
                            title: Text(option),
                            onTap: () => _selectOption(option),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          child: CompositedTransformTarget(
            link: _layerLink,
            child: TextFormField(
              key: const ValueKey<String>('account_name_field'),
              controller: widget.controller,
              focusNode: widget.focusNode,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: widget.labelText,
              ),
              onTap: () {
                _suppressOverlay = false;
                _scheduleOverlayVisibility(show: true);
                setState(() {});
              },
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) {
                  return widget.requiredMessage;
                }
                return null;
              },
            ),
          ),
        );
      },
    );
  }
}

/// Scrollable overlay list for [RawAutocomplete] fields capped at `220px` so
/// lists longer than 5 rows scroll cleanly without overflowing the viewport.
class _ScrollableAutocompleteOptions extends StatelessWidget {
  const _ScrollableAutocompleteOptions({
    required this.maxWidth,
    required this.options,
    required this.onSelected,
  });

  final double maxWidth;
  final Iterable<String> options;
  final AutocompleteOnSelected<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final items = options.toList(growable: false);
    return Align(
      alignment: Alignment.topLeft,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(VlasneRadii.input),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 220,
            maxWidth: maxWidth,
          ),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: items.length,
            itemBuilder: (BuildContext itemContext, int index) {
              final option = items[index];
              return ListTile(
                dense: true,
                title: Text(option),
                onTap: () => onSelected(option),
              );
            },
          ),
        ),
      ),
    );
  }
}
