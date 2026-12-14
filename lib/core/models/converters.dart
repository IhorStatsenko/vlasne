import 'package:decimal/decimal.dart';
import 'package:json_annotation/json_annotation.dart';

import '../utils/decimal_utils.dart';

/// Serializes [Decimal] as an exact canonical string without floating-point
/// loss or scientific notation.
class DecimalStringConverter implements JsonConverter<Decimal, String> {
  /// Creates a [DecimalStringConverter].
  const DecimalStringConverter();

  @override
  Decimal fromJson(String json) => DecimalUtils.parse(json);

  @override
  String toJson(Decimal object) => DecimalUtils.toCanonicalString(object);
}

/// Nullable variant of [DecimalStringConverter].
class NullableDecimalStringConverter
    implements JsonConverter<Decimal?, String?> {
  /// Creates a [NullableDecimalStringConverter].
  const NullableDecimalStringConverter();

  @override
  Decimal? fromJson(String? json) => DecimalUtils.tryParse(json);

  @override
  String? toJson(Decimal? object) =>
      object == null ? null : DecimalUtils.toCanonicalString(object);
}
