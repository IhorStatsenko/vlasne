import 'package:decimal/decimal.dart';

import '../models/enums.dart';
import 'decimal_utils.dart';

/// Pure [Decimal] currency conversion helpers for `UAH`, `USD`, and `EUR`.
abstract final class FxConversionUtils {
  /// Converts [amount] from [fromCurrency] to [toCurrency] using [usdToUah]
  /// and [eurToUah] reference rates, rounded half-up to [scale] digits.
  static Decimal convert({
    required Decimal amount,
    required String fromCurrency,
    required String toCurrency,
    required Decimal usdToUah,
    required Decimal eurToUah,
    int scale = DecimalUtils.moneyScale,
  }) {
    final from = fromCurrency.toUpperCase();
    final to = toCurrency.toUpperCase();
    if (from == to) {
      return DecimalUtils.round(amount, scale: scale);
    }

    final uahAmount = switch (from) {
      'UAH' => amount,
      'USD' => DecimalUtils.multiply(amount, usdToUah),
      'EUR' => DecimalUtils.multiply(amount, eurToUah),
      _ => amount,
    };

    final converted = switch (to) {
      'UAH' => uahAmount,
      'USD' => DecimalUtils.divide(uahAmount, usdToUah, scale: scale),
      'EUR' => DecimalUtils.divide(uahAmount, eurToUah, scale: scale),
      _ => uahAmount,
    };

    return DecimalUtils.round(converted, scale: scale);
  }

  /// Returns the UAH conversion rate for [currencyCode] given [usdToUah] and
  /// [eurToUah].
  static Decimal rateToUah({
    required String currencyCode,
    required Decimal usdToUah,
    required Decimal eurToUah,
  }) {
    return switch (currencyCode.toUpperCase()) {
      'USD' => usdToUah,
      'EUR' => eurToUah,
      _ => Decimal.one,
    };
  }

  /// Returns the secondary reference currency code to show underneath a
  /// primary amount in [primaryCurrency] given the user's [baseCurrency].
  static String secondaryCurrencyFor({
    required String primaryCurrency,
    required BaseCurrency baseCurrency,
  }) {
    if (primaryCurrency.toUpperCase() != baseCurrency.code) {
      return baseCurrency.code;
    }
    return baseCurrency == BaseCurrency.uah ? 'USD' : 'UAH';
  }
}
