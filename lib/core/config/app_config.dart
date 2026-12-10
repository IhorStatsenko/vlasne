/// Application-wide compile-time configuration.
abstract final class AppConfig {
  /// Base URL of the stateless CORS proxy used on Flutter Web for public
  /// market and FX rate endpoints.
  static const String corsProxyBaseUrl = String.fromEnvironment(
    'CORS_PROXY_BASE_URL',
    defaultValue: '',
  );
}
