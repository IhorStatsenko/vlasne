// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'investment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvestmentPositionModel _$InvestmentPositionModelFromJson(
  Map<String, dynamic> json,
) => _InvestmentPositionModel(
  id: json['id'] as String,
  assetType: $enumDecode(_$InvestmentAssetTypeEnumMap, json['assetType']),
  ticker: json['ticker'] as String,
  externalId: json['externalId'] as String?,
  name: json['name'] as String,
  quoteCurrency: json['quoteCurrency'] as String,
  quantity: const DecimalStringConverter().fromJson(json['quantity'] as String),
  averageBuyPrice: const NullableDecimalStringConverter().fromJson(
    json['averageBuyPrice'] as String?,
  ),
  manualCurrentPrice: const NullableDecimalStringConverter().fromJson(
    json['manualCurrentPrice'] as String?,
  ),
  isManualPricing: json['isManualPricing'] as bool? ?? false,
  includeInNetWorth: json['includeInNetWorth'] as bool? ?? true,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$InvestmentPositionModelToJson(
  _InvestmentPositionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'assetType': _$InvestmentAssetTypeEnumMap[instance.assetType]!,
  'ticker': instance.ticker,
  'externalId': instance.externalId,
  'name': instance.name,
  'quoteCurrency': instance.quoteCurrency,
  'quantity': const DecimalStringConverter().toJson(instance.quantity),
  'averageBuyPrice': const NullableDecimalStringConverter().toJson(
    instance.averageBuyPrice,
  ),
  'manualCurrentPrice': const NullableDecimalStringConverter().toJson(
    instance.manualCurrentPrice,
  ),
  'isManualPricing': instance.isManualPricing,
  'includeInNetWorth': instance.includeInNetWorth,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$InvestmentAssetTypeEnumMap = {
  InvestmentAssetType.foreignStock: 'foreign_stock',
  InvestmentAssetType.ukrainianStock: 'ukrainian_stock',
  InvestmentAssetType.crypto: 'crypto',
};
