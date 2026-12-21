import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/features/fx_rates/models/fx_rate_models.dart';
import 'package:vlasne/features/fx_rates/services/fx_converter.dart';

void main() {
  final usdToUah = Decimal.parse('41.50');
  final eurToUah = Decimal.parse('44.85');
  final converter = FxConverter(usdToUah: usdToUah, eurToUah: eurToUah);

  group('FxConverter Decimal conversions', () {
    test('returns same rounded amount when source and target match', () {
      expect(
        converter.convert(
          amount: Decimal.parse('123.456'),
          fromCurrency: 'UAH',
          toCurrency: 'UAH',
        ),
        equals(Decimal.parse('123.46')),
      );
    });

    test('converts USD <-> UAH accurately', () {
      expect(
        converter.convert(
          amount: Decimal.parse('100'),
          fromCurrency: 'USD',
          toCurrency: 'UAH',
        ),
        equals(Decimal.parse('4150.00')),
      );
      expect(
        converter.convert(
          amount: Decimal.parse('4150'),
          fromCurrency: 'UAH',
          toCurrency: 'USD',
        ),
        equals(Decimal.parse('100')),
      );
      expect(
        converter.convert(
          amount: Decimal.parse('1000'),
          fromCurrency: 'UAH',
          toCurrency: 'USD',
        ),
        equals(Decimal.parse('24.10')),
      );
    });

    test('converts EUR <-> UAH accurately', () {
      expect(
        converter.convert(
          amount: Decimal.parse('100'),
          fromCurrency: 'EUR',
          toCurrency: 'UAH',
        ),
        equals(Decimal.parse('4485.00')),
      );
      expect(
        converter.convert(
          amount: Decimal.parse('4485'),
          fromCurrency: 'UAH',
          toCurrency: 'EUR',
        ),
        equals(Decimal.parse('100')),
      );
    });

    test('converts USD <-> EUR cross-rate via UAH without double rounding', () {
      // 100 USD * 41.50 = 4150 UAH; 4150 / 44.85 = 92.5306577... -> 92.53
      expect(
        converter.convert(
          amount: Decimal.parse('100'),
          fromCurrency: 'USD',
          toCurrency: 'EUR',
        ),
        equals(Decimal.parse('92.53')),
      );
      // 100 EUR * 44.85 = 4485 UAH; 4485 / 41.50 = 108.072289... -> 108.07
      expect(
        converter.convert(
          amount: Decimal.parse('100'),
          fromCurrency: 'EUR',
          toCurrency: 'USD',
        ),
        equals(Decimal.parse('108.07')),
      );
      expect(
        converter.rate(fromCurrency: 'EUR', toCurrency: 'USD'),
        equals(Decimal.parse('1.0807')),
      );
    });

    test('builds FxConverter from quotes using midpoint for buy/sell quotes', () {
      final now = DateTime.utc(2026, 12, 21);
      final quotes = [
        FxRateQuote(
          source: FxRateSource.monobank,
          baseCurrency: 'USD',
          quoteCurrency: 'UAH',
          buyRate: Decimal.parse('41.40'),
          sellRate: Decimal.parse('41.90'),
          updatedAt: now,
        ),
        FxRateQuote(
          source: FxRateSource.monobank,
          baseCurrency: 'EUR',
          quoteCurrency: 'UAH',
          buyRate: Decimal.parse('44.75'),
          sellRate: Decimal.parse('45.35'),
          updatedAt: now,
        ),
      ];

      final fromQuotes = FxConverter.fromQuotes(quotes);
      expect(fromQuotes.usdToUah, equals(Decimal.parse('41.65')));
      expect(fromQuotes.eurToUah, equals(Decimal.parse('45.05')));
    });

    test('rejects unsupported currency codes and zero rates', () {
      expect(
        () => converter.convert(
          amount: Decimal.one,
          fromCurrency: 'GBP',
          toCurrency: 'UAH',
        ),
        throwsArgumentError,
      );
      expect(
        () => FxConverter.fromQuotes(const <FxRateQuote>[]),
        throwsArgumentError,
      );
    });
  });
}
