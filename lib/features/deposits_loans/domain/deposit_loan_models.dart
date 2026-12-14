import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/converters.dart';
import '../../../core/models/enums.dart';

part 'deposit_loan_models.freezed.dart';
part 'deposit_loan_models.g.dart';

/// Bank deposit contract with tax mode and payout schedule.
@freezed
abstract class DepositModel with _$DepositModel {
  const factory DepositModel({
    required String id,
    required String name,
    @DecimalStringConverter() required Decimal principalAmount,
    required String currencyCode,
    @DecimalStringConverter() required Decimal annualRate,
    required String startDate,
    required String endDate,
    required DepositPayoutType payoutType,
    @Default(DepositTaxMode.bankTaxAgent) DepositTaxMode taxMode,
    @DecimalStringConverter() required Decimal taxRate,
    @Default(ContractStatus.active) ContractStatus status,
    String? targetAccountId,
    String? closedAt,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DepositModel;

  factory DepositModel.fromJson(Map<String, dynamic> json) =>
      _$DepositModelFromJson(json);
}

/// Loan or installment liability tracked against Net Worth.
@freezed
abstract class LoanModel with _$LoanModel {
  const factory LoanModel({
    required String id,
    required String name,
    @DecimalStringConverter() required Decimal initialAmount,
    @DecimalStringConverter() required Decimal currentDebt,
    required String currencyCode,
    required String startDate,
    String? estimatedEndDate,
    @NullableDecimalStringConverter() Decimal? monthlyPayment,
    int? paymentDay,
    @Default(ContractStatus.active) ContractStatus status,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LoanModel;

  factory LoanModel.fromJson(Map<String, dynamic> json) =>
      _$LoanModelFromJson(json);
}
