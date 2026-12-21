/// Application-wide compile-time configuration.
abstract final class AppConfig {
  /// Base URL of the stateless CORS proxy used on Flutter Web for public
  /// market and FX rate endpoints.
  static const String corsProxyBaseUrl = String.fromEnvironment(
    'CORS_PROXY_BASE_URL',
    defaultValue: '',
  );

  /// OAuth 2.0 Web Client ID used for Google Sign-In on Flutter Web.
  static const String googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: '',
  );
}
