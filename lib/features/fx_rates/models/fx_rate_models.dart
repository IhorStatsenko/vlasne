import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';

import '../../../core/models/enums.dart';
import '../../../core/utils/decimal_utils.dart';

/// Categorized failure reasons for public FX rate requests.
enum FxFetchErrorType {
  network,
  timeout,
  rateLimited,
  serverError,
  invalidResponse,
  unsupportedSource,
}

/// Typed exception thrown when fetching or parsing FX rates fails.
class FxFetchException implements Exception {
  /// Creates an [FxFetchException].
  const FxFetchException({
    required this.type,
    required this.message,
    this.statusCode,
    this.source,
    this.cause,
  });

  /// Machine-readable error category.
  final FxFetchErrorType type;

  /// Human-readable error message intended for diagnostics and logs.
  final String message;

  /// Optional HTTP status code returned by the upstream API or proxy.
  final int? statusCode;

  /// Optional FX source associated with the failed request.
  final FxRateSource? source;

  /// Optional underlying exception object.
  final Object? cause;

  @override
  String toString() {
    final buffer = StringBuffer('FxFetchException(${type.name}');
    if (source != null) {
      buffer.write(', source: ${source!.wireValue}');
    }
    if (statusCode != null) {
      buffer.write(', status: $statusCode');
    }
    buffer.write('): $message');
    return buffer.toString();
  }
}

/// Immutable FX rate quote using exact [Decimal] values.
@immutable
class FxRateQuote {
  /// Creates an [FxRateQuote].
  const FxRateQuote({
    required this.source,
    required this.baseCurrency,
    required this.quoteCurrency,
    this.officialRate,
    this.buyRate,
    this.sellRate,
    required this.updatedAt,
  });

  /// Provider that supplied this quote (`nbu`, `monobank`, `privatbank`).
  final FxRateSource source;

  /// ISO-4217 base currency code (e.g. `USD`, `EUR`).
  final String baseCurrency;

  /// ISO-4217 quote currency code (e.g. `UAH`).
  final String quoteCurrency;

  /// Official or cross reference rate (used by NBU or Monobank cross fallback).
  final Decimal? officialRate;

  /// Bank buy rate (when available).
  final Decimal? buyRate;

  /// Bank sell rate (when available).
  final Decimal? sellRate;

  /// UTC timestamp when the quote was fetched.
  final DateTime updatedAt;

  /// Deterministic primary key for `fx_rates_cache`.
  String get cacheId =>
      '${source.wireValue}_${baseCurrency.toUpperCase()}_${quoteCurrency.toUpperCase()}';

  /// Whether both [buyRate] and [sellRate] are populated.
  bool get hasBuySell => buyRate != null && sellRate != null;

  /// Effective single rate used for portfolio conversion.
  ///
  /// Uses [officialRate] when available, otherwise the exact midpoint of
  /// [buyRate] and [sellRate] rounded to [DecimalUtils.fxRateScale] digits.
  Decimal get effectiveRate {
    if (officialRate != null) {
      return officialRate!;
    }
    if (buyRate != null && sellRate != null) {
      return DecimalUtils.divide(
        DecimalUtils.add(buyRate!, sellRate!),
        Decimal.fromInt(2),
        scale: DecimalUtils.fxRateScale,
      );
    }
    if (buyRate != null) {
      return buyRate!;
    }
    if (sellRate != null) {
      return sellRate!;
    }
    throw StateError('FxRateQuote $cacheId has no rate values.');
  }

  /// Returns a copy with selectively updated fields.
  FxRateQuote copyWith({
    FxRateSource? source,
    String? baseCurrency,
    String? quoteCurrency,
    Decimal? officialRate,
    Decimal? buyRate,
    Decimal? sellRate,
    DateTime? updatedAt,
  }) {
    return FxRateQuote(
      source: source ?? this.source,
      baseCurrency: baseCurrency ?? this.baseCurrency,
      quoteCurrency: quoteCurrency ?? this.quoteCurrency,
      officialRate: officialRate ?? this.officialRate,
      buyRate: buyRate ?? this.buyRate,
      sellRate: sellRate ?? this.sellRate,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FxRateQuote &&
        other.source == source &&
        other.baseCurrency == baseCurrency &&
        other.quoteCurrency == quoteCurrency &&
        other.officialRate == officialRate &&
        other.buyRate == buyRate &&
        other.sellRate == sellRate &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hash(
    source,
    baseCurrency,
    quoteCurrency,
    officialRate,
    buyRate,
    sellRate,
    updatedAt,
  );

  @override
  String toString() {
    return 'FxRateQuote($cacheId, official: $officialRate, '
        'buy: $buyRate, sell: $sellRate, updatedAt: ${updatedAt.toIso8601String()})';
  }
}

/// Immutable state snapshot exposed by FX rates repository and providers.
@immutable
class FxRatesState {
  /// Creates an [FxRatesState].
  const FxRatesState({
    required this.activeSource,
    this.quotes = const <FxRateQuote>[],
    this.lastUpdatedAt,
    this.isLoading = false,
    this.isFromCache = false,
    this.errorMessage,
  });

  /// Active FX rate source (`nbu`, `monobank`, or `privatbank`).
  final FxRateSource activeSource;

  /// Loaded FX quotes for [activeSource].
  final List<FxRateQuote> quotes;

  /// UTC timestamp of the newest quote in [quotes], if any.
  final DateTime? lastUpdatedAt;

  /// Whether a network or cache load is currently in progress.
  final bool isLoading;

  /// Whether [quotes] were served from local Drift cache (fresh TTL or fallback).
  final bool isFromCache;

  /// Optional diagnostic error message when refresh failed.
  final String? errorMessage;

  /// Whether at least one quote is available.
  bool get hasQuotes => quotes.isNotEmpty;

  /// Returns the quote matching [baseCurrency] and [quoteCurrency], if present.
  FxRateQuote? quoteFor(String baseCurrency, {String quoteCurrency = 'UAH'}) {
    final normalizedBase = baseCurrency.toUpperCase();
    final normalizedQuote = quoteCurrency.toUpperCase();
    for (final quote in quotes) {
      if (quote.baseCurrency.toUpperCase() == normalizedBase &&
          quote.quoteCurrency.toUpperCase() == normalizedQuote) {
        return quote;
      }
    }
    return null;
  }

  /// USD/UAH quote if present.
  FxRateQuote? get usdQuote => quoteFor('USD');

  /// EUR/UAH quote if present.
  FxRateQuote? get eurQuote => quoteFor('EUR');

  /// Effective USD/UAH rate if present.
  Decimal? get usdToUah => usdQuote?.effectiveRate;

  /// Effective EUR/UAH rate if present.
  Decimal? get eurToUah => eurQuote?.effectiveRate;

  /// Returns a copy with selectively updated fields.
  FxRatesState copyWith({
    FxRateSource? activeSource,
    List<FxRateQuote>? quotes,
    DateTime? lastUpdatedAt,
    bool clearLastUpdatedAt = false,
    bool? isLoading,
    bool? isFromCache,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return FxRatesState(
      activeSource: activeSource ?? this.activeSource,
      quotes: quotes ?? this.quotes,
      lastUpdatedAt: clearLastUpdatedAt
          ? null
          : (lastUpdatedAt ?? this.lastUpdatedAt),
      isLoading: isLoading ?? this.isLoading,
      isFromCache: isFromCache ?? this.isFromCache,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FxRatesState &&
        other.activeSource == activeSource &&
        listEquals(other.quotes, quotes) &&
        other.lastUpdatedAt == lastUpdatedAt &&
        other.isLoading == isLoading &&
        other.isFromCache == isFromCache &&
        other.errorMessage == errorMessage;
  }

  @override
  int get hashCode => Object.hash(
    activeSource,
    Object.hashAll(quotes),
    lastUpdatedAt,
    isLoading,
    isFromCache,
    errorMessage,
  );
}
