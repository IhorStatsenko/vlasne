// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cache_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FxRateCacheModel _$FxRateCacheModelFromJson(Map<String, dynamic> json) =>
    _FxRateCacheModel(
      id: json['id'] as String,
      source: $enumDecode(_$FxRateSourceEnumMap, json['source']),
      baseCurrency: json['baseCurrency'] as String,
      quoteCurrency: json['quoteCurrency'] as String,
      officialRate: const NullableDecimalStringConverter().fromJson(
        json['officialRate'] as String?,
      ),
      buyRate: const NullableDecimalStringConverter().fromJson(
        json['buyRate'] as String?,
      ),
      sellRate: const NullableDecimalStringConverter().fromJson(
        json['sellRate'] as String?,
      ),
      lastUpdatedAt: DateTime.parse(json['lastUpdatedAt'] as String),
    );

Map<String, dynamic> _$FxRateCacheModelToJson(
  _FxRateCacheModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'source': _$FxRateSourceEnumMap[instance.source]!,
  'baseCurrency': instance.baseCurrency,
  'quoteCurrency': instance.quoteCurrency,
  'officialRate': const NullableDecimalStringConverter().toJson(
    instance.officialRate,
  ),
  'buyRate': const NullableDecimalStringConverter().toJson(instance.buyRate),
  'sellRate': const NullableDecimalStringConverter().toJson(instance.sellRate),
  'lastUpdatedAt': instance.lastUpdatedAt.toIso8601String(),
};

const _$FxRateSourceEnumMap = {
  FxRateSource.nbu: 'nbu',
  FxRateSource.monobank: 'monobank',
  FxRateSource.privatbank: 'privatbank',
};

_DepoSecurityCacheModel _$DepoSecurityCacheModelFromJson(
  Map<String, dynamic> json,
) => _DepoSecurityCacheModel(
  isin: json['isin'] as String,
  isinSuffix6: json['isinSuffix6'] as String,
  isinSuffix4: json['isinSuffix4'] as String,
  issuerName: json['issuerName'] as String,
  currencyCode: json['currencyCode'] as String,
  nominal: const DecimalStringConverter().fromJson(json['nominal'] as String),
  couponRate: const DecimalStringConverter().fromJson(
    json['couponRate'] as String,
  ),
  maturityDate: json['maturityDate'] as String,
  coupons:
      (json['coupons'] as List<dynamic>?)
          ?.map((e) => OvdpCouponItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  lastUpdatedAt: DateTime.parse(json['lastUpdatedAt'] as String),
);

Map<String, dynamic> _$DepoSecurityCacheModelToJson(
  _DepoSecurityCacheModel instance,
) => <String, dynamic>{
  'isin': instance.isin,
  'isinSuffix6': instance.isinSuffix6,
  'isinSuffix4': instance.isinSuffix4,
  'issuerName': instance.issuerName,
  'currencyCode': instance.currencyCode,
  'nominal': const DecimalStringConverter().toJson(instance.nominal),
  'couponRate': const DecimalStringConverter().toJson(instance.couponRate),
  'maturityDate': instance.maturityDate,
  'coupons': instance.coupons.map((e) => e.toJson()).toList(),
  'lastUpdatedAt': instance.lastUpdatedAt.toIso8601String(),
};

_MarketQuoteCacheModel _$MarketQuoteCacheModelFromJson(
  Map<String, dynamic> json,
) => _MarketQuoteCacheModel(
  symbolKey: json['symbolKey'] as String,
  assetType: $enumDecode(_$InvestmentAssetTypeEnumMap, json['assetType']),
  ticker: json['ticker'] as String,
  quoteCurrency: json['quoteCurrency'] as String,
  price: const DecimalStringConverter().fromJson(json['price'] as String),
  provider: json['provider'] as String,
  lastUpdatedAt: DateTime.parse(json['lastUpdatedAt'] as String),
);

Map<String, dynamic> _$MarketQuoteCacheModelToJson(
  _MarketQuoteCacheModel instance,
) => <String, dynamic>{
  'symbolKey': instance.symbolKey,
  'assetType': _$InvestmentAssetTypeEnumMap[instance.assetType]!,
  'ticker': instance.ticker,
  'quoteCurrency': instance.quoteCurrency,
  'price': const DecimalStringConverter().toJson(instance.price),
  'provider': instance.provider,
  'lastUpdatedAt': instance.lastUpdatedAt.toIso8601String(),
};

const _$InvestmentAssetTypeEnumMap = {
  InvestmentAssetType.foreignStock: 'foreign_stock',
  InvestmentAssetType.ukrainianStock: 'ukrainian_stock',
  InvestmentAssetType.crypto: 'crypto',
};
