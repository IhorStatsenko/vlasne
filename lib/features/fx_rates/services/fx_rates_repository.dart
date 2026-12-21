import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../core/config/app_config.dart';
import '../../../core/database/app_database.dart';
import '../../../core/models/enums.dart';
import '../models/fx_rate_models.dart';
import 'fx_api_endpoints.dart';
import 'fx_parsers.dart';

/// Repository managing public FX API fetching and local Drift caching
/// (`fx_rates_cache`) with TTL and offline/rate-limit fallback.
class FxRatesRepository {
  /// Creates an [FxRatesRepository].
  FxRatesRepository({
    required this._database,
    required this._httpClient,
    DateTime Function()? clock,
    this.cacheTtl = defaultCacheTtl,
    this.requestTimeout = defaultRequestTimeout,
    this.isWeb = kIsWeb,
    this.corsProxyBaseUrl = AppConfig.corsProxyBaseUrl,
  }) : _clock = clock ?? _defaultUtcClock;

  /// Default cache freshness window (24 hours).
  static const Duration defaultCacheTtl = Duration(hours: 24);

  /// Default HTTP request timeout.
  static const Duration defaultRequestTimeout = Duration(seconds: 15);

  final AppDatabase _database;
  final http.Client _httpClient;
  final DateTime Function() _clock;

  /// Duration for which cached rates are considered fresh.
  final Duration cacheTtl;

  /// Maximum duration to wait for an HTTP response.
  final Duration requestTimeout;

  /// Whether requests should be treated as running on Flutter Web.
  final bool isWeb;

  /// Base URL of the stateless CORS proxy used when [isWeb] is `true`.
  final String corsProxyBaseUrl;

  static DateTime _defaultUtcClock() => DateTime.now().toUtc();

  /// Reads cached quotes for [source] from `fx_rates_cache`.
  Future<List<FxRateQuote>> readCachedRates(FxRateSource source) async {
    final query = _database.select(_database.fxRatesCache)
      ..where((t) => t.source.equalsValue(source))
      ..orderBy([(t) => OrderingTerm.desc(t.baseCurrency)]);

    final rows = await query.get();
    return rows
        .map(
          (row) => FxRateQuote(
            source: row.source,
            baseCurrency: row.baseCurrency,
            quoteCurrency: row.quoteCurrency,
            officialRate: row.officialRate,
            buyRate: row.buyRate,
            sellRate: row.sellRate,
            updatedAt: row.lastUpdatedAt.toUtc(),
          ),
        )
        .toList(growable: false);
  }

  /// Atomically replaces cached quotes for [source] inside `fx_rates_cache`.
  Future<void> saveCachedRates(
    FxRateSource source,
    List<FxRateQuote> quotes,
  ) async {
    await _database.transaction(() async {
      await (_database.delete(
        _database.fxRatesCache,
      )..where((t) => t.source.equalsValue(source))).go();

      if (quotes.isEmpty) {
        return;
      }

      await _database.batch((batch) {
        batch.insertAll(
          _database.fxRatesCache,
          quotes
              .map(
                (quote) => FxRatesCacheCompanion.insert(
                  id: quote.cacheId,
                  source: quote.source,
                  baseCurrency: quote.baseCurrency.toUpperCase(),
                  quoteCurrency: quote.quoteCurrency.toUpperCase(),
                  officialRate: Value(quote.officialRate),
                  buyRate: Value(quote.buyRate),
                  sellRate: Value(quote.sellRate),
                  lastUpdatedAt: quote.updatedAt.toUtc(),
                ),
              )
              .toList(growable: false),
          mode: InsertMode.insertOrReplace,
        );
      });
    });
  }

  /// Returns `true` when [cached] is non-empty and all quotes are within
  /// [cacheTtl] relative to [now].
  bool isCacheFresh(List<FxRateQuote> cached, DateTime now) {
    if (cached.isEmpty) {
      return false;
    }

    final nowUtc = now.toUtc();
    DateTime oldest = cached.first.updatedAt.toUtc();
    for (final quote in cached.skip(1)) {
      final candidate = quote.updatedAt.toUtc();
      if (candidate.isBefore(oldest)) {
        oldest = candidate;
      }
    }

    final age = nowUtc.difference(oldest);
    return !age.isNegative && age < cacheTtl;
  }

  /// Loads FX rates for [source], serving fresh cache entries unless [force]
  /// is `true`. Falls back to stale cached quotes on network errors, timeouts,
  /// HTTP 429, 5xx, or invalid upstream payloads.
  Future<FxRatesState> fetchRates(
    FxRateSource source, {
    bool force = false,
  }) async {
    final now = _clock().toUtc();
    final cached = await readCachedRates(source);

    if (!force && isCacheFresh(cached, now)) {
      return FxRatesState(
        activeSource: source,
        quotes: cached,
        lastUpdatedAt: _latestUpdatedAt(cached),
        isLoading: false,
        isFromCache: true,
      );
    }

    try {
      final freshQuotes = await _fetchFromNetwork(source, fetchedAt: now);
      await saveCachedRates(source, freshQuotes);
      return FxRatesState(
        activeSource: source,
        quotes: freshQuotes,
        lastUpdatedAt: now,
        isLoading: false,
        isFromCache: false,
      );
    } on FxFetchException catch (error) {
      if (cached.isNotEmpty) {
        return FxRatesState(
          activeSource: source,
          quotes: cached,
          lastUpdatedAt: _latestUpdatedAt(cached),
          isLoading: false,
          isFromCache: true,
          errorMessage: error.message,
        );
      }
      rethrow;
    }
  }

  Future<List<FxRateQuote>> _fetchFromNetwork(
    FxRateSource source, {
    required DateTime fetchedAt,
  }) async {
    final uri = FxApiEndpoints.buildUri(
      source,
      isWeb: isWeb,
      corsProxyBaseUrl: corsProxyBaseUrl,
    );

    final http.Response response;
    try {
      response = await _httpClient
          .get(uri, headers: const <String, String>{'Accept': 'application/json'})
          .timeout(requestTimeout);
    } on TimeoutException catch (error) {
      throw FxFetchException(
        type: FxFetchErrorType.timeout,
        source: source,
        message: 'FX request timed out for ${source.wireValue}.',
        cause: error,
      );
    } on http.ClientException catch (error) {
      throw FxFetchException(
        type: FxFetchErrorType.network,
        source: source,
        message: 'Network error fetching ${source.wireValue}: ${error.message}',
        cause: error,
      );
    } catch (error) {
      throw FxFetchException(
        type: FxFetchErrorType.network,
        source: source,
        message: 'Failed to fetch ${source.wireValue} rates: $error',
        cause: error,
      );
    }

    if (response.statusCode == 429) {
      throw FxFetchException(
        type: FxFetchErrorType.rateLimited,
        source: source,
        statusCode: 429,
        message: 'Rate limit exceeded (HTTP 429) for ${source.wireValue}.',
      );
    }
    if (response.statusCode >= 500) {
      throw FxFetchException(
        type: FxFetchErrorType.serverError,
        source: source,
        statusCode: response.statusCode,
        message:
            'Upstream server error (HTTP ${response.statusCode}) for ${source.wireValue}.',
      );
    }
    if (response.statusCode != 200) {
      throw FxFetchException(
        type: FxFetchErrorType.network,
        source: source,
        statusCode: response.statusCode,
        message:
            'Unexpected HTTP ${response.statusCode} response from ${source.wireValue}.',
      );
    }

    final String body;
    try {
      body = utf8.decode(response.bodyBytes, allowMalformed: false);
    } on FormatException catch (error) {
      throw FxFetchException(
        type: FxFetchErrorType.invalidResponse,
        source: source,
        statusCode: response.statusCode,
        message: 'Invalid UTF-8 body from ${source.wireValue}.',
        cause: error,
      );
    }

    return FxParsers.parseResponse(source, body, fetchedAt: fetchedAt);
  }

  DateTime? _latestUpdatedAt(List<FxRateQuote> quotes) {
    if (quotes.isEmpty) return null;
    DateTime latest = quotes.first.updatedAt.toUtc();
    for (final quote in quotes.skip(1)) {
      final candidate = quote.updatedAt.toUtc();
      if (candidate.isAfter(latest)) {
        latest = candidate;
      }
    }
    return latest;
  }
}
