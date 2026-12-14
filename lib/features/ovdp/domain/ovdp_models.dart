import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/converters.dart';

part 'ovdp_models.freezed.dart';
part 'ovdp_models.g.dart';

/// Single coupon payout entry per bond unit.
@freezed
abstract class OvdpCouponItem with _$OvdpCouponItem {
  const factory OvdpCouponItem({
    required String date,
    @DecimalStringConverter() required Decimal amountPerUnit,
  }) = _OvdpCouponItem;

  factory OvdpCouponItem.fromJson(Map<String, dynamic> json) =>
      _$OvdpCouponItemFromJson(json);
}

/// Ukrainian government bond (OVDP) holding.
@freezed
abstract class OvdpPositionModel with _$OvdpPositionModel {
  const factory OvdpPositionModel({
    required String id,
    required String isin,
    required String title,
    required String currencyCode,
    @DecimalStringConverter() required Decimal nominalPerUnit,
    required int quantity,
    @DecimalStringConverter() required Decimal purchasePricePerUnit,
    required String purchaseDate,
    @DecimalStringConverter() required Decimal couponRate,
    required String maturityDate,
    @Default([]) List<OvdpCouponItem> couponSchedule,
    @Default(true) bool includeInNetWorth,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OvdpPositionModel;

  factory OvdpPositionModel.fromJson(Map<String, dynamic> json) =>
      _$OvdpPositionModelFromJson(json);
}
