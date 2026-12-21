import 'package:decimal/decimal.dart';

import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../models/fx_rate_models.dart';

/// Pure [Decimal] currency converter supporting `UAH`, `USD`, and `EUR`
/// (including cross-rates via `UAH`).
class FxConverter {
  /// Creates an [FxConverter] using positive [usdToUah] and [eurToUah] rates.
  const FxConverter({
    required this.usdToUah,
    required this.eurToUah,
  });

  /// Supported ISO-4217 currency codes.
  static const Set<String> supportedCurrencies = <String>{'UAH', 'USD', 'EUR'};

  /// Builds an [FxConverter] from loaded [quotes], using optional fallbacks if
  /// either `USD/UAH` or `EUR/UAH` is absent.
  ///
  /// Throws an [ArgumentError] if a required rate cannot be resolved.
  factory FxConverter.fromQuotes(
    Iterable<FxRateQuote> quotes, {
    Decimal? fallbackUsdToUah,
    Decimal? fallbackEurToUah,
  }) {
    Decimal? usd;
    Decimal? eur;

    for (final quote in quotes) {
      if (quote.quoteCurrency.toUpperCase() != 'UAH') continue;
      final base = quote.baseCurrency.toUpperCase();
      if (base == 'USD') {
        usd = quote.effectiveRate;
      } else if (base == 'EUR') {
        eur = quote.effectiveRate;
      }
    }

    final resolvedUsd = usd ?? fallbackUsdToUah;
    final resolvedEur = eur ?? fallbackEurToUah;

    if (resolvedUsd == null || resolvedUsd <= Decimal.zero) {
      throw ArgumentError('A positive USD/UAH rate is required.');
    }
    if (resolvedEur == null || resolvedEur <= Decimal.zero) {
      throw ArgumentError('A positive EUR/UAH rate is required.');
    }

    return FxConverter(
      usdToUah: resolvedUsd,
      eurToUah: resolvedEur,
    );
  }

  /// Effective `USD -> UAH` conversion rate.
  final Decimal usdToUah;

  /// Effective `EUR -> UAH` conversion rate.
  final Decimal eurToUah;

  /// Converts [amount] from [fromCurrency] to [toCurrency] using exact
  /// [Decimal] arithmetic, routing cross-currency pairs (`USD <-> EUR`)
  /// through `UAH` without intermediate rounding.
  Decimal convert({
    required Decimal amount,
    required String fromCurrency,
    required String toCurrency,
    int scale = DecimalUtils.moneyScale,
  }) {
    final from = _normalizeAndValidate(fromCurrency);
    final to = _normalizeAndValidate(toCurrency);
    _validatePositiveRates(from, to);

    return FxConversionUtils.convert(
      amount: amount,
      fromCurrency: from,
      toCurrency: to,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
      scale: scale,
    );
  }

  /// Returns the effective conversion rate for `1 [fromCurrency]` in
  /// `[toCurrency]`, rounded half-up to [scale] fractional digits.
  Decimal rate({
    required String fromCurrency,
    required String toCurrency,
    int scale = DecimalUtils.fxRateScale,
  }) {
    return convert(
      amount: Decimal.one,
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      scale: scale,
    );
  }

  /// Returns the `UAH` value of `1 [currencyCode]`.
  Decimal rateToUah(String currencyCode) {
    final normalized = _normalizeAndValidate(currencyCode);
    _validatePositiveRates(normalized, 'UAH');
    return FxConversionUtils.rateToUah(
      currencyCode: normalized,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
    );
  }

  String _normalizeAndValidate(String currencyCode) {
    final normalized = currencyCode.trim().toUpperCase();
    if (!supportedCurrencies.contains(normalized)) {
      throw ArgumentError.value(
        currencyCode,
        'currencyCode',
        'Unsupported currency. Expected one of: UAH, USD, EUR.',
      );
    }
    return normalized;
  }

  void _validatePositiveRates(String from, String to) {
    if (from == to) return;
    if ((from == 'USD' || to == 'USD') && usdToUah <= Decimal.zero) {
      throw ArgumentError.value(usdToUah, 'usdToUah', 'Must be positive.');
    }
    if ((from == 'EUR' || to == 'EUR') && eurToUah <= Decimal.zero) {
      throw ArgumentError.value(eurToUah, 'eurToUah', 'Must be positive.');
    }
  }
}
