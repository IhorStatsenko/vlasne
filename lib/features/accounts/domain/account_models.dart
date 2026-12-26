import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/converters.dart';
import '../../../core/models/enums.dart';

part 'account_models.freezed.dart';
part 'account_models.g.dart';

/// Liquid account (cash, debit/credit card, bank account, or other savings).
@freezed
abstract class AccountModel with _$AccountModel {
  const factory AccountModel({
    required String id,
    required String name,
    required AccountType accountType,
    required String currencyCode,
    @DecimalStringConverter() required Decimal balance,
    @Default(true) bool includeInNetWorth,
    @Default(false) bool isArchived,
    @Default(0) int sortOrder,
    String? cardLast4,
    @NullableDecimalStringConverter() Decimal? creditLimit,
    int? gracePeriodDays,
    int? reminderDaysBefore,
    @NullableDecimalStringConverter() Decimal? targetAmount,
    String? bankName,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AccountModel;

  factory AccountModel.fromJson(Map<String, dynamic> json) =>
      _$AccountModelFromJson(json);
}

/// Actual financial transaction, balance adjustment, or linked transfer leg.
@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    required String accountId,
    required TransactionType type,
    @DecimalStringConverter() required Decimal amount,
    @DecimalStringConverter() required Decimal signedDelta,
    required String currencyCode,
    @DecimalStringConverter() required Decimal fxRateSnapshot,
    required String baseCurrencyCode,
    String? categoryKey,
    String? transferGroupId,
    String? linkedTransactionId,
    String? counterpartyAccountId,
    @NullableDecimalStringConverter() Decimal? feeAmount,
    String? cashFlowEventId,
    String? note,
    required DateTime occurredAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}
