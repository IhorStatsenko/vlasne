import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/enums.dart';
import 'package:vlasne/features/fx_rates/models/fx_rate_models.dart';
import 'package:vlasne/features/fx_rates/services/fx_api_endpoints.dart';
import 'package:vlasne/features/fx_rates/services/fx_parsers.dart';
import 'package:vlasne/features/fx_rates/services/fx_rates_repository.dart';

void main() {
  final fetchedAt = DateTime.utc(2026, 12, 21, 10, 0);

  const nbuValidJson = '''
[
  {"r030": 36, "txt": "Австралійський долар", "rate": 26.1234, "cc": "AUD"},
  {"r030": 840, "txt": "Долар США", "rate": 41.5234, "cc": "USD"},
  {"r030": 978, "txt": "Євро", "rate": 44.8567, "cc": "EUR"}
]
''';

  const monobankValidJson = '''
[
  {"currencyCodeA": 840, "currencyCodeB": 980, "date": 1734770000, "rateBuy": 41.4, "rateSell": 41.9},
  {"currencyCodeA": 978, "currencyCodeB": 980, "date": 1734770000, "rateBuy": 44.75, "rateSell": 45.35},
  {"currencyCodeA": 978, "currencyCodeB": 840, "date": 1734770000, "rateBuy": 1.08, "rateSell": 1.09}
]
''';

  const monobankCrossFallbackJson = '''
[
  {"currencyCodeA": 840, "currencyCodeB": 980, "date": 1734770000, "rateCross": 41.65},
  {"currencyCodeA": 978, "currencyCodeB": 980, "date": 1734770000, "rateBuy": 44.7, "rateSell": 45.3}
]
''';

  const privatBankValidJson = '''
[
  {"ccy": "EUR", "base_ccy": "UAH", "buy": "44.65000", "sale": "45.35000"},
  {"ccy": "USD", "base_ccy": "UAH", "buy": "41.30000", "sale": "41.90000"},
  {"ccy": "BTC", "base_ccy": "USD", "buy": "95000.00", "sale": "99000.00"}
]
''';

  group('FxApiEndpoints URL routing', () {
    test('returns direct URLs when not on Web', () {
      expect(
        FxApiEndpoints.buildUri(
          FxRateSource.nbu,
          isWeb: false,
          corsProxyBaseUrl: 'https://vlasne-cors-proxy.ihorstatsenko.workers.dev',
        ).toString(),
        equals(FxApiEndpoints.nbuDirectUrl),
      );
      expect(
        FxApiEndpoints.buildUri(
          FxRateSource.monobank,
          isWeb: false,
          corsProxyBaseUrl: 'https://vlasne-cors-proxy.ihorstatsenko.workers.dev',
        ).toString(),
        equals(FxApiEndpoints.monobankDirectUrl),
      );
      expect(
        FxApiEndpoints.buildUri(
          FxRateSource.privatbank,
          isWeb: false,
          corsProxyBaseUrl: 'https://vlasne-cors-proxy.ihorstatsenko.workers.dev',
        ).toString(),
        equals(FxApiEndpoints.privatBankDirectUrl),
      );
    });

    test('routes through CORS proxy matching worker.js contract on Web', () {
      const proxyBase = 'https://vlasne-cors-proxy.ihorstatsenko.workers.dev/';

      final nbuUri = FxApiEndpoints.buildUri(
        FxRateSource.nbu,
        isWeb: true,
        corsProxyBaseUrl: proxyBase,
      );
      expect(nbuUri.host, equals('vlasne-cors-proxy.ihorstatsenko.workers.dev'));
      expect(nbuUri.queryParameters, equals(<String, String>{'source': 'nbu_rates'}));

      final monoUri = FxApiEndpoints.buildUri(
        FxRateSource.monobank,
        isWeb: true,
        corsProxyBaseUrl: proxyBase,
      );
      expect(monoUri.queryParameters, equals(<String, String>{'source': 'monobank'}));

      final pbUri = FxApiEndpoints.buildUri(
        FxRateSource.privatbank,
        isWeb: true,
        corsProxyBaseUrl: proxyBase,
      );
      expect(
        pbUri.queryParameters,
        equals(<String, String>{'source': 'privatbank', 'coursid': '5'}),
      );
    });

    test('falls back to direct URL on Web when proxy base URL is empty', () {
      final uri = FxApiEndpoints.buildUri(
        FxRateSource.nbu,
        isWeb: true,
        corsProxyBaseUrl: '   ',
      );
      expect(uri.toString(), equals(FxApiEndpoints.nbuDirectUrl));
    });
  });

  group('FxParsers with direct unit calls', () {
    test('parses valid NBU payload using Decimal', () {
      final quotes = FxParsers.parseNbu(nbuValidJson, fetchedAt: fetchedAt);
      expect(quotes, hasLength(2));

      expect(quotes[0].baseCurrency, equals('USD'));
      expect(quotes[0].quoteCurrency, equals('UAH'));
      expect(quotes[0].officialRate, equals(Decimal.parse('41.5234')));
      expect(quotes[0].buyRate, isNull);
      expect(quotes[0].sellRate, isNull);

      expect(quotes[1].baseCurrency, equals('EUR'));
      expect(quotes[1].officialRate, equals(Decimal.parse('44.8567')));
    });

    test('parses valid Monobank payload filtering ISO 840/978 -> 980', () {
      final quotes = FxParsers.parseMonobank(
        monobankValidJson,
        fetchedAt: fetchedAt,
      );
      expect(quotes, hasLength(2));

      expect(quotes[0].baseCurrency, equals('USD'));
      expect(quotes[0].buyRate, equals(Decimal.parse('41.4')));
      expect(quotes[0].sellRate, equals(Decimal.parse('41.9')));
      expect(quotes[0].officialRate, isNull);

      expect(quotes[1].baseCurrency, equals('EUR'));
      expect(quotes[1].buyRate, equals(Decimal.parse('44.75')));
      expect(quotes[1].sellRate, equals(Decimal.parse('45.35')));
    });

    test('falls back to rateCross when Monobank buy/sell are absent', () {
      final quotes = FxParsers.parseMonobank(
        monobankCrossFallbackJson,
        fetchedAt: fetchedAt,
      );
      expect(quotes, hasLength(2));

      expect(quotes[0].baseCurrency, equals('USD'));
      expect(quotes[0].officialRate, equals(Decimal.parse('41.65')));
      expect(quotes[0].hasBuySell, isFalse);

      expect(quotes[1].baseCurrency, equals('EUR'));
      expect(quotes[1].hasBuySell, isTrue);
      expect(quotes[1].buyRate, equals(Decimal.parse('44.7')));
      expect(quotes[1].sellRate, equals(Decimal.parse('45.3')));
    });

    test('parses valid PrivatBank payload filtering USD/EUR -> UAH', () {
      final quotes = FxParsers.parsePrivatBank(
        privatBankValidJson,
        fetchedAt: fetchedAt,
      );
      expect(quotes, hasLength(2));

      expect(quotes[0].baseCurrency, equals('USD'));
      expect(quotes[0].buyRate, equals(Decimal.parse('41.30000')));
      expect(quotes[0].sellRate, equals(Decimal.parse('41.90000')));

      expect(quotes[1].baseCurrency, equals('EUR'));
      expect(quotes[1].buyRate, equals(Decimal.parse('44.65000')));
      expect(quotes[1].sellRate, equals(Decimal.parse('45.35000')));
    });

    test('throws FxFetchException for malformed JSON or missing pairs', () {
      expect(
        () => FxParsers.parseNbu('{not-json}', fetchedAt: fetchedAt),
        throwsA(
          isA<FxFetchException>().having(
            (e) => e.type,
            'type',
            FxFetchErrorType.invalidResponse,
          ),
        ),
      );
      expect(
        () => FxParsers.parseNbu('{"rate": 41.5}', fetchedAt: fetchedAt),
        throwsA(isA<FxFetchException>()),
      );
      expect(
        () => FxParsers.parseMonobank(
          jsonEncode([
            {'currencyCodeA': 840, 'currencyCodeB': 980, 'rateBuy': 0, 'rateSell': -1},
          ]),
          fetchedAt: fetchedAt,
        ),
        throwsA(isA<FxFetchException>()),
      );
      expect(
        () => FxParsers.parsePrivatBank(
          jsonEncode([
            {'ccy': 'USD', 'base_ccy': 'UAH', 'buy': 'invalid', 'sale': '41.9'},
          ]),
          fetchedAt: fetchedAt,
        ),
        throwsA(isA<FxFetchException>()),
      );
    });
  });

  group('FxRatesRepository HTTP integration with MockClient', () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });

    test('fetches and parses all 3 providers via CORS proxy when isWeb=true', () async {
      final requestedUrls = <String>[];
      final mockClient = MockClient((http.Request request) async {
        requestedUrls.add(request.url.toString());
        final source = request.url.queryParameters['source'];
        return switch (source) {
          'nbu_rates' => http.Response.bytes(
            utf8.encode(nbuValidJson),
            200,
            headers: const {'content-type': 'application/json; charset=utf-8'},
          ),
          'monobank' => http.Response.bytes(
            utf8.encode(monobankValidJson),
            200,
            headers: const {'content-type': 'application/json; charset=utf-8'},
          ),
          'privatbank' => http.Response.bytes(
            utf8.encode(privatBankValidJson),
            200,
            headers: const {'content-type': 'application/json; charset=utf-8'},
          ),
          _ => http.Response('Unexpected', 404),
        };
      });

      final repo = FxRatesRepository(
        database: db,
        httpClient: mockClient,
        clock: () => fetchedAt,
        isWeb: true,
        corsProxyBaseUrl: 'https://vlasne-cors-proxy.ihorstatsenko.workers.dev',
      );

      final nbu = await repo.fetchRates(FxRateSource.nbu);
      final mono = await repo.fetchRates(FxRateSource.monobank);
      final pb = await repo.fetchRates(FxRateSource.privatbank);

      expect(nbu.usdToUah, equals(Decimal.parse('41.5234')));
      expect(mono.usdQuote?.buyRate, equals(Decimal.parse('41.4')));
      expect(pb.eurQuote?.sellRate, equals(Decimal.parse('45.35000')));

      expect(
        requestedUrls,
        equals([
          'https://vlasne-cors-proxy.ihorstatsenko.workers.dev?source=nbu_rates',
          'https://vlasne-cors-proxy.ihorstatsenko.workers.dev?source=monobank',
          'https://vlasne-cors-proxy.ihorstatsenko.workers.dev?source=privatbank&coursid=5',
        ]),
      );
    });
  });
}
