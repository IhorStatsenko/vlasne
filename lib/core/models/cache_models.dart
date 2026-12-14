import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../features/ovdp/domain/ovdp_models.dart';
import 'converters.dart';
import 'enums.dart';

part 'cache_models.freezed.dart';
part 'cache_models.g.dart';

/// Locally cached FX rate quote from NBU, Monobank, or PrivatBank.
@freezed
abstract class FxRateCacheModel with _$FxRateCacheModel {
  const factory FxRateCacheModel({
    required String id,
    required FxRateSource source,
    required String baseCurrency,
    required String quoteCurrency,
    @NullableDecimalStringConverter() Decimal? officialRate,
    @NullableDecimalStringConverter() Decimal? buyRate,
    @NullableDecimalStringConverter() Decimal? sellRate,
    required DateTime lastUpdatedAt,
  }) = _FxRateCacheModel;

  factory FxRateCacheModel.fromJson(Map<String, dynamic> json) =>
      _$FxRateCacheModelFromJson(json);
}

/// Locally cached NBU OVDP security reference entry (`depo_securities`).
@freezed
abstract class DepoSecurityCacheModel with _$DepoSecurityCacheModel {
  const factory DepoSecurityCacheModel({
    required String isin,
    required String isinSuffix6,
    required String isinSuffix4,
    required String issuerName,
    required String currencyCode,
    @DecimalStringConverter() required Decimal nominal,
    @DecimalStringConverter() required Decimal couponRate,
    required String maturityDate,
    @Default([]) List<OvdpCouponItem> coupons,
    required DateTime lastUpdatedAt,
  }) = _DepoSecurityCacheModel;

  factory DepoSecurityCacheModel.fromJson(Map<String, dynamic> json) =>
      _$DepoSecurityCacheModelFromJson(json);
}

/// Locally cached market quote for foreign stocks, ETFs, or crypto assets.
@freezed
abstract class MarketQuoteCacheModel with _$MarketQuoteCacheModel {
  const factory MarketQuoteCacheModel({
    required String symbolKey,
    required InvestmentAssetType assetType,
    required String ticker,
    required String quoteCurrency,
    @DecimalStringConverter() required Decimal price,
    required String provider,
    required DateTime lastUpdatedAt,
  }) = _MarketQuoteCacheModel;

  factory MarketQuoteCacheModel.fromJson(Map<String, dynamic> json) =>
      _$MarketQuoteCacheModelFromJson(json);
}
