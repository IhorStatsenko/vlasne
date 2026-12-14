import 'package:decimal/decimal.dart';

/// Helper functions for exact [Decimal] parsing, formatting, and arithmetic.
///
/// All monetary amounts, FX rates, interest rates, and asset quantities in the
/// application must use [Decimal] instead of `double` to avoid floating-point
/// precision errors.
abstract final class DecimalUtils {
  /// Default scale for monetary amounts (2 fractional digits).
  static const int moneyScale = 2;

  /// Default scale for FX rates (4 fractional digits).
  static const int fxRateScale = 4;

  /// Default scale for cryptocurrency and fractional asset quantities (8 digits).
  static const int cryptoScale = 8;

  /// Parses a strict decimal string into a [Decimal].
  ///
  /// Trims surrounding whitespace and throws a [FormatException] if [raw] is
  /// not a valid decimal literal.
  static Decimal parse(String raw) => Decimal.parse(raw.trim());

  /// Safely parses [raw] into a [Decimal], returning `null` if [raw] is `null`,
  /// empty, or invalid.
  static Decimal? tryParse(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return Decimal.tryParse(trimmed);
  }

  /// Parses user-entered numeric text, normalizing spaces and decimal commas.
  ///
  /// Returns `null` if [raw] cannot be parsed as a valid decimal number.
  static Decimal? tryParseUserInput(String? raw) {
    if (raw == null) return null;
    var normalized = raw
        .replaceAll('\u00A0', '')
        .replaceAll(' ', '')
        .trim();
    if (normalized.isEmpty) return null;

    if (normalized.contains(',') && !normalized.contains('.')) {
      normalized = normalized.replaceAll(',', '.');
    } else if (normalized.contains(',') && normalized.contains('.')) {
      // Remove thousand-separator commas when a decimal dot is present.
      normalized = normalized.replaceAll(',', '');
    }

    return Decimal.tryParse(normalized);
  }

  /// Converts [value] to its canonical string representation without
  /// scientific notation (e.g. `"12500.50"`, `"0.00045000"`, `"0"`).
  static String toCanonicalString(Decimal value) {
    final normalized = value == Decimal.zero ? Decimal.zero : value;
    return normalized.toString();
  }

  /// Formats [value] with a fixed number of [fractionDigits] (half-up).
  static String toFixedString(
    Decimal value, {
    int fractionDigits = moneyScale,
  }) {
    if (fractionDigits < 0) {
      throw ArgumentError.value(
        fractionDigits,
        'fractionDigits',
        'Must be non-negative',
      );
    }
    return value.toStringAsFixed(fractionDigits);
  }

  /// Returns the exact sum `a + b`.
  static Decimal add(Decimal a, Decimal b) => a + b;

  /// Returns the exact sum of all [values], or [Decimal.zero] if empty.
  static Decimal sum(Iterable<Decimal> values) {
    var total = Decimal.zero;
    for (final value in values) {
      total += value;
    }
    return total;
  }

  /// Returns the exact difference `a - b`.
  static Decimal subtract(Decimal a, Decimal b) => a - b;

  /// Returns the exact product `a * b`.
  static Decimal multiply(Decimal a, Decimal b) => a * b;

  /// Divides [numerator] by [denominator] without `double` intermediate values.
  ///
  /// Finite decimal quotients exceeding [scale] fractional digits and repeating
  /// decimals are rounded half-up to [scale] digits.
  static Decimal divide(
    Decimal numerator,
    Decimal denominator, {
    int scale = cryptoScale,
  }) {
    if (denominator == Decimal.zero) {
      throw ArgumentError.value(
        denominator,
        'denominator',
        'Cannot divide by zero',
      );
    }
    if (scale < 0) {
      throw ArgumentError.value(scale, 'scale', 'Must be non-negative');
    }

    final rational = numerator / denominator;
    if (rational.hasFinitePrecision) {
      final exact = rational.toDecimal();
      return exact.scale > scale ? exact.round(scale: scale) : exact;
    }
    return rational.toDecimal(
      scaleOnInfinitePrecision: scale,
      toBigInt: (r) => r.round(),
    );
  }

  /// Rounds [value] half-up to [scale] fractional digits.
  static Decimal round(Decimal value, {int scale = moneyScale}) {
    return value.round(scale: scale);
  }
}
