// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ovdp_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OvdpCouponItem _$OvdpCouponItemFromJson(Map<String, dynamic> json) =>
    _OvdpCouponItem(
      date: json['date'] as String,
      amountPerUnit: const DecimalStringConverter().fromJson(
        json['amountPerUnit'] as String,
      ),
    );

Map<String, dynamic> _$OvdpCouponItemToJson(_OvdpCouponItem instance) =>
    <String, dynamic>{
      'date': instance.date,
      'amountPerUnit': const DecimalStringConverter().toJson(
        instance.amountPerUnit,
      ),
    };

_OvdpPositionModel _$OvdpPositionModelFromJson(Map<String, dynamic> json) =>
    _OvdpPositionModel(
      id: json['id'] as String,
      isin: json['isin'] as String,
      title: json['title'] as String,
      currencyCode: json['currencyCode'] as String,
      nominalPerUnit: const DecimalStringConverter().fromJson(
        json['nominalPerUnit'] as String,
      ),
      quantity: (json['quantity'] as num).toInt(),
      purchasePricePerUnit: const DecimalStringConverter().fromJson(
        json['purchasePricePerUnit'] as String,
      ),
      purchaseDate: json['purchaseDate'] as String,
      couponRate: const DecimalStringConverter().fromJson(
        json['couponRate'] as String,
      ),
      maturityDate: json['maturityDate'] as String,
      couponSchedule:
          (json['couponSchedule'] as List<dynamic>?)
              ?.map((e) => OvdpCouponItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      includeInNetWorth: json['includeInNetWorth'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$OvdpPositionModelToJson(_OvdpPositionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'isin': instance.isin,
      'title': instance.title,
      'currencyCode': instance.currencyCode,
      'nominalPerUnit': const DecimalStringConverter().toJson(
        instance.nominalPerUnit,
      ),
      'quantity': instance.quantity,
      'purchasePricePerUnit': const DecimalStringConverter().toJson(
        instance.purchasePricePerUnit,
      ),
      'purchaseDate': instance.purchaseDate,
      'couponRate': const DecimalStringConverter().toJson(instance.couponRate),
      'maturityDate': instance.maturityDate,
      'couponSchedule': instance.couponSchedule.map((e) => e.toJson()).toList(),
      'includeInNetWorth': instance.includeInNetWorth,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
