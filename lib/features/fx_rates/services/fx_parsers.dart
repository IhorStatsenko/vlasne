import 'dart:convert';

import 'package:decimal/decimal.dart';

import '../../../core/models/enums.dart';
import '../models/fx_rate_models.dart';

/// Pure Dart JSON parsers for NBU, Monobank, and PrivatBank FX API payloads.
///
/// Extracts `USD/UAH` and `EUR/UAH` quotes using exact [Decimal] parsing.
abstract final class FxParsers {
  static const String _uahCode = 'UAH';
  static const String _usdCode = 'USD';
  static const String _eurCode = 'EUR';
  static const Set<String> _supportedBaseCodes = <String>{_usdCode, _eurCode};

  static const int _isoUah = 980;
  static const int _isoUsd = 840;
  static const int _isoEur = 978;
  static const Map<int, String> _isoToCode = <int, String>{
    _isoUsd: _usdCode,
    _isoEur: _eurCode,
  };

  /// Dispatches parsing for [source] from the raw JSON response [body].
  static List<FxRateQuote> parseResponse(
    FxRateSource source,
    String body, {
    required DateTime fetchedAt,
  }) {
    return switch (source) {
      FxRateSource.nbu => parseNbu(body, fetchedAt: fetchedAt),
      FxRateSource.monobank => parseMonobank(body, fetchedAt: fetchedAt),
      FxRateSource.privatbank => parsePrivatBank(body, fetchedAt: fetchedAt),
    };
  }

  /// Parses NBU `/statdirectory/exchange?json` payloads.
  ///
  /// Filters `cc == 'USD'` / `'EUR'` and reads `rate`.
  static List<FxRateQuote> parseNbu(
    String body, {
    required DateTime fetchedAt,
  }) {
    final items = _decodeList(body, FxRateSource.nbu);
    final timestamp = fetchedAt.toUtc();
    final quotesByBase = <String, FxRateQuote>{};

    for (final item in items) {
      if (item is! Map<String, dynamic>) continue;
      final cc = _normalizedString(item['cc']);
      if (cc == null || !_supportedBaseCodes.contains(cc)) continue;
      if (quotesByBase.containsKey(cc)) continue;

      final rate = _parsePositiveDecimal(item['rate']);
      if (rate == null) continue;

      quotesByBase[cc] = FxRateQuote(
        source: FxRateSource.nbu,
        baseCurrency: cc,
        quoteCurrency: _uahCode,
        officialRate: rate,
        updatedAt: timestamp,
      );
    }

    return _finalizeQuotes(quotesByBase, FxRateSource.nbu);
  }

  /// Parses Monobank `/bank/currency` payloads.
  ///
  /// Filters ISO numeric codes `840` (USD) / `978` (EUR) with
  /// `currencyCodeB == 980` (UAH). Uses `rateBuy` / `rateSell`, falling back
  /// to `rateCross` when buy/sell are absent.
  static List<FxRateQuote> parseMonobank(
    String body, {
    required DateTime fetchedAt,
  }) {
    final items = _decodeList(body, FxRateSource.monobank);
    final timestamp = fetchedAt.toUtc();
    final quotesByBase = <String, FxRateQuote>{};

    for (final item in items) {
      if (item is! Map<String, dynamic>) continue;
      final codeA = _parseInt(item['currencyCodeA']);
      final codeB = _parseInt(item['currencyCodeB']);
      if (codeB != _isoUah || codeA == null) continue;

      final baseCurrency = _isoToCode[codeA];
      if (baseCurrency == null || quotesByBase.containsKey(baseCurrency)) {
        continue;
      }

      final rateBuy = _parsePositiveDecimal(item['rateBuy']);
      final rateSell = _parsePositiveDecimal(item['rateSell']);
      final rateCross = _parsePositiveDecimal(item['rateCross']);

      if (rateBuy != null && rateSell != null) {
        quotesByBase[baseCurrency] = FxRateQuote(
          source: FxRateSource.monobank,
          baseCurrency: baseCurrency,
          quoteCurrency: _uahCode,
          buyRate: rateBuy,
          sellRate: rateSell,
          updatedAt: timestamp,
        );
      } else if (rateCross != null) {
        quotesByBase[baseCurrency] = FxRateQuote(
          source: FxRateSource.monobank,
          baseCurrency: baseCurrency,
          quoteCurrency: _uahCode,
          officialRate: rateCross,
          updatedAt: timestamp,
        );
      }
    }

    return _finalizeQuotes(quotesByBase, FxRateSource.monobank);
  }

  /// Parses PrivatBank `/p24api/pubinfo?exchange&coursid=5` payloads.
  ///
  /// Filters `ccy == 'USD'` / `'EUR'` with `base_ccy == 'UAH'` and parses
  /// `buy` / `sale`.
  static List<FxRateQuote> parsePrivatBank(
    String body, {
    required DateTime fetchedAt,
  }) {
    final items = _decodeList(body, FxRateSource.privatbank);
    final timestamp = fetchedAt.toUtc();
    final quotesByBase = <String, FxRateQuote>{};

    for (final item in items) {
      if (item is! Map<String, dynamic>) continue;
      final ccy = _normalizedString(item['ccy']);
      final baseCcy = _normalizedString(item['base_ccy']);
      if (baseCcy != _uahCode ||
          ccy == null ||
          !_supportedBaseCodes.contains(ccy)) {
        continue;
      }
      if (quotesByBase.containsKey(ccy)) continue;

      final buy = _parsePositiveDecimal(item['buy']);
      final sale = _parsePositiveDecimal(item['sale']);
      if (buy == null || sale == null) continue;

      quotesByBase[ccy] = FxRateQuote(
        source: FxRateSource.privatbank,
        baseCurrency: ccy,
        quoteCurrency: _uahCode,
        buyRate: buy,
        sellRate: sale,
        updatedAt: timestamp,
      );
    }

    return _finalizeQuotes(quotesByBase, FxRateSource.privatbank);
  }

  static List<dynamic> _decodeList(String body, FxRateSource source) {
    final Object? decoded;
    try {
      decoded = jsonDecode(body);
    } on FormatException catch (error) {
      throw FxFetchException(
        type: FxFetchErrorType.invalidResponse,
        source: source,
        message: 'Failed to decode ${source.wireValue} JSON payload.',
        cause: error,
      );
    }

    if (decoded is! List<dynamic>) {
      throw FxFetchException(
        type: FxFetchErrorType.invalidResponse,
        source: source,
        message:
            'Expected JSON array from ${source.wireValue}, got ${decoded.runtimeType}.',
      );
    }

    return decoded;
  }

  static List<FxRateQuote> _finalizeQuotes(
    Map<String, FxRateQuote> quotesByBase,
    FxRateSource source,
  ) {
    if (quotesByBase.isEmpty) {
      throw FxFetchException(
        type: FxFetchErrorType.invalidResponse,
        source: source,
        message: 'No valid USD/EUR quotes found in ${source.wireValue} response.',
      );
    }

    final ordered = <FxRateQuote>[
      if (quotesByBase.containsKey(_usdCode)) quotesByBase[_usdCode]!,
      if (quotesByBase.containsKey(_eurCode)) quotesByBase[_eurCode]!,
    ];
    return List<FxRateQuote>.unmodifiable(ordered);
  }

  static String? _normalizedString(Object? raw) {
    if (raw is! String) return null;
    final trimmed = raw.trim().toUpperCase();
    return trimmed.isEmpty ? null : trimmed;
  }

  static int? _parseInt(Object? raw) {
    if (raw is int) return raw;
    if (raw is String) return int.tryParse(raw.trim());
    return null;
  }

  static Decimal? _parsePositiveDecimal(Object? raw) {
    if (raw == null) return null;
    final String text;
    if (raw is String) {
      text = raw.trim();
    } else if (raw is num) {
      if (!raw.isFinite) return null;
      text = raw.toString();
    } else {
      return null;
    }

    if (text.isEmpty) return null;
    final parsed = Decimal.tryParse(text);
    if (parsed == null || parsed <= Decimal.zero) return null;
    return parsed;
  }
}
