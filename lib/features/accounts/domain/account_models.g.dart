// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountModel _$AccountModelFromJson(Map<String, dynamic> json) =>
    _AccountModel(
      id: json['id'] as String,
      name: json['name'] as String,
      accountType: $enumDecode(_$AccountTypeEnumMap, json['accountType']),
      currencyCode: json['currencyCode'] as String,
      balance: const DecimalStringConverter().fromJson(
        json['balance'] as String,
      ),
      includeInNetWorth: json['includeInNetWorth'] as bool? ?? true,
      isArchived: json['isArchived'] as bool? ?? false,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
      cardLast4: json['cardLast4'] as String?,
      creditLimit: const NullableDecimalStringConverter().fromJson(
        json['creditLimit'] as String?,
      ),
      gracePeriodDays: (json['gracePeriodDays'] as num?)?.toInt(),
      reminderDaysBefore: (json['reminderDaysBefore'] as num?)?.toInt(),
      targetAmount: const NullableDecimalStringConverter().fromJson(
        json['targetAmount'] as String?,
      ),
      bankName: json['bankName'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$AccountModelToJson(_AccountModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'accountType': _$AccountTypeEnumMap[instance.accountType]!,
      'currencyCode': instance.currencyCode,
      'balance': const DecimalStringConverter().toJson(instance.balance),
      'includeInNetWorth': instance.includeInNetWorth,
      'isArchived': instance.isArchived,
      'sortOrder': instance.sortOrder,
      'cardLast4': instance.cardLast4,
      'creditLimit': const NullableDecimalStringConverter().toJson(
        instance.creditLimit,
      ),
      'gracePeriodDays': instance.gracePeriodDays,
      'reminderDaysBefore': instance.reminderDaysBefore,
      'targetAmount': const NullableDecimalStringConverter().toJson(
        instance.targetAmount,
      ),
      'bankName': instance.bankName,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$AccountTypeEnumMap = {
  AccountType.cash: 'cash',
  AccountType.debitCard: 'debit_card',
  AccountType.creditCard: 'credit_card',
  AccountType.bankAccount: 'bank_account',
  AccountType.other: 'other',
};

_TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) =>
    _TransactionModel(
      id: json['id'] as String,
      accountId: json['accountId'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      amount: const DecimalStringConverter().fromJson(json['amount'] as String),
      signedDelta: const DecimalStringConverter().fromJson(
        json['signedDelta'] as String,
      ),
      currencyCode: json['currencyCode'] as String,
      fxRateSnapshot: const DecimalStringConverter().fromJson(
        json['fxRateSnapshot'] as String,
      ),
      baseCurrencyCode: json['baseCurrencyCode'] as String,
      categoryKey: json['categoryKey'] as String?,
      transferGroupId: json['transferGroupId'] as String?,
      linkedTransactionId: json['linkedTransactionId'] as String?,
      counterpartyAccountId: json['counterpartyAccountId'] as String?,
      feeAmount: const NullableDecimalStringConverter().fromJson(
        json['feeAmount'] as String?,
      ),
      cashFlowEventId: json['cashFlowEventId'] as String?,
      note: json['note'] as String?,
      occurredAt: DateTime.parse(json['occurredAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$TransactionModelToJson(
  _TransactionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'accountId': instance.accountId,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'amount': const DecimalStringConverter().toJson(instance.amount),
  'signedDelta': const DecimalStringConverter().toJson(instance.signedDelta),
  'currencyCode': instance.currencyCode,
  'fxRateSnapshot': const DecimalStringConverter().toJson(
    instance.fxRateSnapshot,
  ),
  'baseCurrencyCode': instance.baseCurrencyCode,
  'categoryKey': instance.categoryKey,
  'transferGroupId': instance.transferGroupId,
  'linkedTransactionId': instance.linkedTransactionId,
  'counterpartyAccountId': instance.counterpartyAccountId,
  'feeAmount': const NullableDecimalStringConverter().toJson(
    instance.feeAmount,
  ),
  'cashFlowEventId': instance.cashFlowEventId,
  'note': instance.note,
  'occurredAt': instance.occurredAt.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'income',
  TransactionType.expense: 'expense',
  TransactionType.balanceAdjustment: 'balance_adjustment',
  TransactionType.transferOut: 'transfer_out',
  TransactionType.transferIn: 'transfer_in',
};
