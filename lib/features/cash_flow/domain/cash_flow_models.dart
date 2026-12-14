import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/converters.dart';
import '../../../core/models/enums.dart';

part 'cash_flow_models.freezed.dart';
part 'cash_flow_models.g.dart';

/// Scheduled or confirmed cash flow event in the planner.
@freezed
abstract class CashFlowEventModel with _$CashFlowEventModel {
  const factory CashFlowEventModel({
    required String id,
    required String title,
    required CashFlowType type,
    @DecimalStringConverter() required Decimal amount,
    required String currencyCode,
    required String scheduledDate,
    @Default(CashFlowRecurrence.once) CashFlowRecurrence recurrence,
    @Default(CashFlowStatus.planned) CashFlowStatus status,
    @Default(CashFlowSourceType.manual) CashFlowSourceType sourceType,
    String? sourceEntityId,
    String? targetAccountId,
    @NullableDecimalStringConverter() Decimal? referenceTaxAmount,
    @NullableDecimalStringConverter() Decimal? actualAmount,
    String? actualDate,
    String? actualAccountId,
    String? linkedTransactionId,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CashFlowEventModel;

  factory CashFlowEventModel.fromJson(Map<String, dynamic> json) =>
      _$CashFlowEventModelFromJson(json);
}
