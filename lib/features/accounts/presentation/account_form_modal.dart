import 'package:decimal/decimal.dart';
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

class _AccountFormBody extends ConsumerStatefulWidget {
  const _AccountFormBody({this.existing});

  final AccountModel? existing;

  @override
  ConsumerState<_AccountFormBody> createState() => _AccountFormBodyState();
}

class _AccountFormBodyState extends ConsumerState<_AccountFormBody> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _balanceController;
  late AccountType _accountType;
  late String _currencyCode;
  late bool _includeInNetWorth;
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
    _nameController = TextEditingController(text: existing?.name ?? '');
    _balanceController = TextEditingController(
      text: existing == null
          ? '0.00'
          : DecimalUtils.toFixedString(existing.balance),
    );
    _accountType = existing?.accountType ?? AccountType.card;
    _currencyCode = existing?.currencyCode ?? 'UAH';
    _includeInNetWorth = existing?.includeInNetWorth ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _balanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isEditing = widget.existing != null;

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
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ),
            const SizedBox(height: VlasneSpacing.md),
          ],
          TextFormField(
            key: const ValueKey<String>('account_name_field'),
            controller: _nameController,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: l10n.accountNameLabel),
            validator: (String? value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.validationRequiredField;
              }
              return null;
            },
          ),
          const SizedBox(height: VlasneSpacing.md),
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
            onChanged: (AccountType? value) {
              if (value != null) {
                setState(() => _accountType = value);
              }
            },
          ),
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
          if (!isEditing) ...<Widget>[
            const SizedBox(height: VlasneSpacing.md),
            TextFormField(
              key: const ValueKey<String>('account_balance_field'),
              controller: _balanceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: InputDecoration(
                labelText: l10n.initialBalanceLabel,
                suffixText: _currencyCode,
              ),
              validator: (String? value) {
                if (DecimalUtils.tryParseUserInput(value) == null) {
                  return l10n.validationInvalidNumber;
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
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              OutlinedButton(
                onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
                child: Text(l10n.cancelAction),
              ),
              const SizedBox(width: VlasneSpacing.sm),
              FilledButton(
                key: const ValueKey<String>('account_save_button'),
                onPressed: _isSaving ? null : _submit,
                child: Text(l10n.saveAction),
              ),
            ],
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
        );
      } else {
        await controller.updateAccount(
          accountId: existing.id,
          name: _nameController.text,
          accountType: _accountType,
          currencyCode: _currencyCode,
          includeInNetWorth: _includeInNetWorth,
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
