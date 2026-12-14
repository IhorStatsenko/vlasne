import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/converters.dart';
import '../../../core/models/enums.dart';

part 'investment_models.freezed.dart';
part 'investment_models.g.dart';

/// Investment position for foreign stocks/ETFs, Ukrainian stocks, or crypto.
@freezed
abstract class InvestmentPositionModel with _$InvestmentPositionModel {
  const factory InvestmentPositionModel({
    required String id,
    required InvestmentAssetType assetType,
    required String ticker,
    String? externalId,
    required String name,
    required String quoteCurrency,
    @DecimalStringConverter() required Decimal quantity,
    @NullableDecimalStringConverter() Decimal? averageBuyPrice,
    @NullableDecimalStringConverter() Decimal? manualCurrentPrice,
    @Default(false) bool isManualPricing,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _InvestmentPositionModel;

  factory InvestmentPositionModel.fromJson(Map<String, dynamic> json) =>
      _$InvestmentPositionModelFromJson(json);
}
