import 'package:flutter/foundation.dart';

import '../../../core/config/app_config.dart';
import '../../../core/models/enums.dart';

/// Builds direct and CORS-proxy URIs for public Ukrainian FX rate APIs.
abstract final class FxApiEndpoints {
  /// Direct NBU official exchange rate JSON endpoint.
  static const String nbuDirectUrl =
      'https://bank.gov.ua/NBUStatService/v1/statdirectory/exchange?json';

  /// Direct Monobank currency endpoint.
  static const String monobankDirectUrl =
      'https://api.monobank.ua/bank/currency';

  /// Direct PrivatBank cash exchange rate endpoint (`coursid=5`).
  static const String privatBankDirectUrl =
      'https://api.privatbank.ua/p24api/pubinfo?exchange&coursid=5';

  /// PrivatBank `coursid` value for cash rates (`5`).
  static const String privatBankCoursId = '5';

  /// Returns the direct upstream [Uri] for [source].
  static Uri directUri(FxRateSource source) {
    return switch (source) {
      FxRateSource.nbu => Uri.parse(nbuDirectUrl),
      FxRateSource.monobank => Uri.parse(monobankDirectUrl),
      FxRateSource.privatbank => Uri.parse(privatBankDirectUrl),
    };
  }

  /// Returns the Cloudflare Worker CORS proxy [Uri] matching
  /// `infra/cors_proxy/worker.js` query parameter contracts.
  static Uri proxyUri(FxRateSource source, String corsProxyBaseUrl) {
    final normalizedBase = corsProxyBaseUrl.trim().replaceAll(
      RegExp(r'/+$'),
      '',
    );
    final baseUri = Uri.parse(normalizedBase);
    final queryParameters = switch (source) {
      FxRateSource.nbu => const <String, String>{'source': 'nbu_rates'},
      FxRateSource.monobank => const <String, String>{'source': 'monobank'},
      FxRateSource.privatbank => const <String, String>{
        'source': 'privatbank',
        'coursid': privatBankCoursId,
      },
    };
    return baseUri.replace(queryParameters: queryParameters);
  }

  /// Builds the appropriate request [Uri] for the active platform.
  ///
  /// Routes requests through [corsProxyBaseUrl] when [isWeb] is `true` and
  /// [corsProxyBaseUrl] is non-empty; otherwise calls the direct upstream URL.
  static Uri buildUri(
    FxRateSource source, {
    bool isWeb = kIsWeb,
    String corsProxyBaseUrl = AppConfig.corsProxyBaseUrl,
  }) {
    if (isWeb && corsProxyBaseUrl.trim().isNotEmpty) {
      return proxyUri(source, corsProxyBaseUrl);
    }
    return directUri(source);
  }
}
