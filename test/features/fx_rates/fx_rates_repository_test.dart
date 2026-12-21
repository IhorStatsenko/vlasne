import 'dart:async';
import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/features/fx_rates/models/fx_rate_models.dart';
import 'package:vlasne/features/fx_rates/services/fx_rates_repository.dart';

void main() {
  String nbuPayload({required String usd, required String eur}) => jsonEncode([
    {'cc': 'USD', 'rate': usd},
    {'cc': 'EUR', 'rate': eur},
  ]);

  String monobankPayload({required String usdBuy, required String usdSell}) =>
      jsonEncode([
        {
          'currencyCodeA': 840,
          'currencyCodeB': 980,
          'rateBuy': usdBuy,
          'rateSell': usdSell,
        },
        {
          'currencyCodeA': 978,
          'currencyCodeB': 980,
          'rateBuy': '44.70',
          'rateSell': '45.30',
        },
      ]);

  group('FxRatesRepository TTL caching and fallback', () {
    late AppDatabase db;
    late DateTime now;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      now = DateTime.utc(2026, 12, 21, 10, 0);
    });

    tearDown(() async {
      await db.close();
    });

    test('returns cached rates within 24h TTL without calling HTTP', () async {
      var httpCalls = 0;
      final mockClient = MockClient((_) async {
        httpCalls++;
        return http.Response(
          nbuPayload(usd: httpCalls == 1 ? '41.50' : '42.00', eur: '44.80'),
          200,
        );
      });

      final repo = FxRatesRepository(
        database: db,
        httpClient: mockClient,
        clock: () => now,
        isWeb: false,
      );

      // Initial fetch populates cache.
      final first = await repo.fetchRates(FxRateSource.nbu);
      expect(httpCalls, equals(1));
      expect(first.isFromCache, isFalse);
      expect(first.usdToUah, equals(Decimal.parse('41.50')));

      // 23h59m later: still fresh, serves from cache with zero HTTP calls.
      now = now.add(const Duration(hours: 23, minutes: 59));
      final second = await repo.fetchRates(FxRateSource.nbu);
      expect(httpCalls, equals(1));
      expect(second.isFromCache, isTrue);
      expect(second.errorMessage, isNull);
      expect(second.usdToUah, equals(Decimal.parse('41.50')));

      // Exactly 24h later: TTL expired, triggers network refresh.
      now = now.add(const Duration(minutes: 1));
      final third = await repo.fetchRates(FxRateSource.nbu);
      expect(httpCalls, equals(2));
      expect(third.isFromCache, isFalse);
      expect(third.usdToUah, equals(Decimal.parse('42.00')));
    });

    test('force: true bypasses fresh cache and updates fx_rates_cache', () async {
      var httpCalls = 0;
      final mockClient = MockClient((_) async {
        httpCalls++;
        return http.Response(
          nbuPayload(usd: httpCalls == 1 ? '41.10' : '41.95', eur: '45.00'),
          200,
        );
      });

      final repo = FxRatesRepository(
        database: db,
        httpClient: mockClient,
        clock: () => now,
        isWeb: false,
      );

      await repo.fetchRates(FxRateSource.nbu);
      expect(httpCalls, equals(1));

      now = now.add(const Duration(minutes: 5));
      final forced = await repo.fetchRates(FxRateSource.nbu, force: true);
      expect(httpCalls, equals(2));
      expect(forced.isFromCache, isFalse);
      expect(forced.usdToUah, equals(Decimal.parse('41.95')));
      expect(forced.lastUpdatedAt, equals(now));

      final rows = await db.select(db.fxRatesCache).get();
      expect(rows, hasLength(2));
      final usdRow = rows.firstWhere((r) => r.baseCurrency == 'USD');
      expect(usdRow.officialRate, equals(Decimal.parse('41.95')));
    });

    test('falls back to cached rates on HTTP 429 (Monobank rate limit)', () async {
      var shouldRateLimit = false;
      final mockClient = MockClient((_) async {
        if (shouldRateLimit) {
          return http.Response('Too Many Requests', 429);
        }
        return http.Response(
          monobankPayload(usdBuy: '41.40', usdSell: '41.90'),
          200,
        );
      });

      final repo = FxRatesRepository(
        database: db,
        httpClient: mockClient,
        clock: () => now,
        isWeb: false,
      );

      final initial = await repo.fetchRates(FxRateSource.monobank);
      expect(initial.isFromCache, isFalse);
      expect(initial.usdQuote?.buyRate, equals(Decimal.parse('41.40')));

      shouldRateLimit = true;
      now = now.add(const Duration(hours: 25));

      final fallback = await repo.fetchRates(FxRateSource.monobank);
      expect(fallback.isFromCache, isTrue);
      expect(fallback.errorMessage, contains('429'));
      expect(fallback.usdQuote?.buyRate, equals(Decimal.parse('41.40')));
      expect(fallback.usdQuote?.sellRate, equals(Decimal.parse('41.90')));
    });

    test('falls back to cached rates on network error and timeout', () async {
      var mode = 0; // 0=ok, 1=ClientException, 2=TimeoutException
      final mockClient = MockClient((_) async {
        if (mode == 1) {
          throw http.ClientException('No internet connection');
        }
        if (mode == 2) {
          throw TimeoutException('Request timed out');
        }
        return http.Response(nbuPayload(usd: '41.50', eur: '44.85'), 200);
      });

      final repo = FxRatesRepository(
        database: db,
        httpClient: mockClient,
        clock: () => now,
        isWeb: false,
      );

      await repo.fetchRates(FxRateSource.nbu);

      mode = 1;
      final networkFallback = await repo.fetchRates(
        FxRateSource.nbu,
        force: true,
      );
      expect(networkFallback.isFromCache, isTrue);
      expect(networkFallback.errorMessage, isNotNull);
      expect(networkFallback.usdToUah, equals(Decimal.parse('41.50')));

      mode = 2;
      final timeoutFallback = await repo.fetchRates(
        FxRateSource.nbu,
        force: true,
      );
      expect(timeoutFallback.isFromCache, isTrue);
      expect(timeoutFallback.errorMessage, contains('timed out'));
      expect(timeoutFallback.eurToUah, equals(Decimal.parse('44.85')));
    });

    test('rethrows FxFetchException when cache is empty and request fails', () async {
      final mockClient = MockClient(
        (_) async => http.Response('Server Error', 503),
      );

      final repo = FxRatesRepository(
        database: db,
        httpClient: mockClient,
        clock: () => now,
        isWeb: false,
      );

      await expectLater(
        repo.fetchRates(FxRateSource.privatbank),
        throwsA(
          isA<FxFetchException>()
              .having((e) => e.type, 'type', FxFetchErrorType.serverError)
              .having((e) => e.statusCode, 'statusCode', 503),
        ),
      );
    });
  });
}
