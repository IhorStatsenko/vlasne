// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_loan_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DepositModel _$DepositModelFromJson(Map<String, dynamic> json) =>
    _DepositModel(
      id: json['id'] as String,
      name: json['name'] as String,
      principalAmount: const DecimalStringConverter().fromJson(
        json['principalAmount'] as String,
      ),
      currencyCode: json['currencyCode'] as String,
      annualRate: const DecimalStringConverter().fromJson(
        json['annualRate'] as String,
      ),
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      payoutType: $enumDecode(_$DepositPayoutTypeEnumMap, json['payoutType']),
      taxMode:
          $enumDecodeNullable(_$DepositTaxModeEnumMap, json['taxMode']) ??
          DepositTaxMode.bankTaxAgent,
      taxRate: const DecimalStringConverter().fromJson(
        json['taxRate'] as String,
      ),
      status:
          $enumDecodeNullable(_$ContractStatusEnumMap, json['status']) ??
          ContractStatus.active,
      targetAccountId: json['targetAccountId'] as String?,
      closedAt: json['closedAt'] as String?,
      includeInNetWorth: json['includeInNetWorth'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$DepositModelToJson(_DepositModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'principalAmount': const DecimalStringConverter().toJson(
        instance.principalAmount,
      ),
      'currencyCode': instance.currencyCode,
      'annualRate': const DecimalStringConverter().toJson(instance.annualRate),
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'payoutType': _$DepositPayoutTypeEnumMap[instance.payoutType]!,
      'taxMode': _$DepositTaxModeEnumMap[instance.taxMode]!,
      'taxRate': const DecimalStringConverter().toJson(instance.taxRate),
      'status': _$ContractStatusEnumMap[instance.status]!,
      'targetAccountId': instance.targetAccountId,
      'closedAt': instance.closedAt,
      'includeInNetWorth': instance.includeInNetWorth,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$DepositPayoutTypeEnumMap = {
  DepositPayoutType.endOfTerm: 'end_of_term',
  DepositPayoutType.monthlyToAccount: 'monthly_to_account',
  DepositPayoutType.monthlyCapitalization: 'monthly_capitalization',
};

const _$DepositTaxModeEnumMap = {
  DepositTaxMode.bankTaxAgent: 'bank_tax_agent',
  DepositTaxMode.selfCalculated: 'self_calculated',
};

const _$ContractStatusEnumMap = {
  ContractStatus.active: 'active',
  ContractStatus.closed: 'closed',
};

_LoanModel _$LoanModelFromJson(Map<String, dynamic> json) => _LoanModel(
  id: json['id'] as String,
  name: json['name'] as String,
  initialAmount: const DecimalStringConverter().fromJson(
    json['initialAmount'] as String,
  ),
  currentDebt: const DecimalStringConverter().fromJson(
    json['currentDebt'] as String,
  ),
  currencyCode: json['currencyCode'] as String,
  startDate: json['startDate'] as String,
  estimatedEndDate: json['estimatedEndDate'] as String?,
  monthlyPayment: const NullableDecimalStringConverter().fromJson(
    json['monthlyPayment'] as String?,
  ),
  paymentDay: (json['paymentDay'] as num?)?.toInt(),
  status:
      $enumDecodeNullable(_$ContractStatusEnumMap, json['status']) ??
      ContractStatus.active,
  includeInNetWorth: json['includeInNetWorth'] as bool? ?? true,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$LoanModelToJson(
  _LoanModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'initialAmount': const DecimalStringConverter().toJson(
    instance.initialAmount,
  ),
  'currentDebt': const DecimalStringConverter().toJson(instance.currentDebt),
  'currencyCode': instance.currencyCode,
  'startDate': instance.startDate,
  'estimatedEndDate': instance.estimatedEndDate,
  'monthlyPayment': const NullableDecimalStringConverter().toJson(
    instance.monthlyPayment,
  ),
  'paymentDay': instance.paymentDay,
  'status': _$ContractStatusEnumMap[instance.status]!,
  'includeInNetWorth': instance.includeInNetWorth,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
