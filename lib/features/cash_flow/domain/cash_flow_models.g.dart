// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_flow_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CashFlowEventModel _$CashFlowEventModelFromJson(
  Map<String, dynamic> json,
) => _CashFlowEventModel(
  id: json['id'] as String,
  title: json['title'] as String,
  type: $enumDecode(_$CashFlowTypeEnumMap, json['type']),
  amount: const DecimalStringConverter().fromJson(json['amount'] as String),
  currencyCode: json['currencyCode'] as String,
  scheduledDate: json['scheduledDate'] as String,
  recurrence:
      $enumDecodeNullable(_$CashFlowRecurrenceEnumMap, json['recurrence']) ??
      CashFlowRecurrence.once,
  status:
      $enumDecodeNullable(_$CashFlowStatusEnumMap, json['status']) ??
      CashFlowStatus.planned,
  sourceType:
      $enumDecodeNullable(_$CashFlowSourceTypeEnumMap, json['sourceType']) ??
      CashFlowSourceType.manual,
  sourceEntityId: json['sourceEntityId'] as String?,
  targetAccountId: json['targetAccountId'] as String?,
  referenceTaxAmount: const NullableDecimalStringConverter().fromJson(
    json['referenceTaxAmount'] as String?,
  ),
  actualAmount: const NullableDecimalStringConverter().fromJson(
    json['actualAmount'] as String?,
  ),
  actualDate: json['actualDate'] as String?,
  actualAccountId: json['actualAccountId'] as String?,
  linkedTransactionId: json['linkedTransactionId'] as String?,
  note: json['note'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$CashFlowEventModelToJson(_CashFlowEventModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': _$CashFlowTypeEnumMap[instance.type]!,
      'amount': const DecimalStringConverter().toJson(instance.amount),
      'currencyCode': instance.currencyCode,
      'scheduledDate': instance.scheduledDate,
      'recurrence': _$CashFlowRecurrenceEnumMap[instance.recurrence]!,
      'status': _$CashFlowStatusEnumMap[instance.status]!,
      'sourceType': _$CashFlowSourceTypeEnumMap[instance.sourceType]!,
      'sourceEntityId': instance.sourceEntityId,
      'targetAccountId': instance.targetAccountId,
      'referenceTaxAmount': const NullableDecimalStringConverter().toJson(
        instance.referenceTaxAmount,
      ),
      'actualAmount': const NullableDecimalStringConverter().toJson(
        instance.actualAmount,
      ),
      'actualDate': instance.actualDate,
      'actualAccountId': instance.actualAccountId,
      'linkedTransactionId': instance.linkedTransactionId,
      'note': instance.note,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$CashFlowTypeEnumMap = {
  CashFlowType.income: 'income',
  CashFlowType.expense: 'expense',
};

const _$CashFlowRecurrenceEnumMap = {
  CashFlowRecurrence.once: 'once',
  CashFlowRecurrence.weekly: 'weekly',
  CashFlowRecurrence.monthly: 'monthly',
  CashFlowRecurrence.yearly: 'yearly',
};

const _$CashFlowStatusEnumMap = {
  CashFlowStatus.planned: 'planned',
  CashFlowStatus.pendingConfirmation: 'pending_confirmation',
  CashFlowStatus.completed: 'completed',
  CashFlowStatus.skipped: 'skipped',
  CashFlowStatus.cancelled: 'cancelled',
};

const _$CashFlowSourceTypeEnumMap = {
  CashFlowSourceType.manual: 'manual',
  CashFlowSourceType.depositInterest: 'deposit_interest',
  CashFlowSourceType.depositPrincipal: 'deposit_principal',
  CashFlowSourceType.ovdpCoupon: 'ovdp_coupon',
  CashFlowSourceType.ovdpMaturity: 'ovdp_maturity',
  CashFlowSourceType.loanPayment: 'loan_payment',
  CashFlowSourceType.dividend: 'dividend',
};
