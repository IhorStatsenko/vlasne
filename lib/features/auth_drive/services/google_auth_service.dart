import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;

import '../../../core/config/app_config.dart';
import '../models/drive_sync_models.dart';

/// Authentication service wrapping [GoogleSignIn] with minimal `drive.appdata`
/// scope support for Android and Flutter Web.
class GoogleAuthService {
  /// Creates a [GoogleAuthService].
  GoogleAuthService({
    GoogleSignIn? googleSignIn,
    http.Client? httpClient,
    bool? isWebOverride,
    String? webClientIdOverride,
  })  : _googleSignIn = googleSignIn ?? GoogleSignIn.instance,
        _httpClient = httpClient ?? http.Client(),
        _ownsHttpClient = httpClient == null,
        _isWeb = isWebOverride ?? kIsWeb,
        _webClientId = webClientIdOverride ?? AppConfig.googleWebClientId;

  /// Minimal OAuth 2.0 scope granting access only to Drive `appDataFolder`.
  static const String driveAppDataScope =
      'https://www.googleapis.com/auth/drive.appdata';

  /// Scope list requested from Google Sign-In.
  static const List<String> scopes = <String>[driveAppDataScope];

  final GoogleSignIn _googleSignIn;
  final http.Client _httpClient;
  final bool _ownsHttpClient;
  final bool _isWeb;
  final String _webClientId;

  Future<void>? _initFuture;
  StreamSubscription<GoogleSignInAuthenticationEvent>? _authEventsSub;
  final StreamController<GoogleAuthState> _stateEventsController =
      StreamController<GoogleAuthState>.broadcast();

  GoogleSignInAccount? _currentAccount;
  String? _cachedAccessToken;
  String? _cachedEmail;
  String? _cachedDisplayName;
  String? _cachedPhotoUrl;
  bool _isSignInInProgress = false;

  /// Stream of authentication state updates emitted by platform sign-in events
  /// (for example, the Google Identity Services button on Flutter Web).
  Stream<GoogleAuthState> get stateEvents => _stateEventsController.stream;

  /// Currently signed-in account, if known.
  GoogleSignInAccount? get currentAccount => _currentAccount;

  /// Whether the underlying platform supports programmatic [authenticate].
  bool get supportsInteractiveSignIn => _googleSignIn.supportsAuthenticate();

  /// Ensures [GoogleSignIn.initialize] has completed exactly once.
  ///
  /// On Android, `google_sign_in` v7 requires [serverClientId] set to the Web
  /// OAuth 2.0 Client ID. On Web, it requires [clientId].
  Future<void> ensureInitialized() {
    return _initFuture ??= _performInitialize();
  }

  Future<void> _performInitialize() async {
    try {
      final String? webClientId =
          _webClientId.isNotEmpty ? _webClientId : null;
      await _googleSignIn.initialize(
        clientId: _isWeb ? webClientId : null,
        serverClientId: _isWeb ? null : webClientId,
      );
      _authEventsSub ??= _googleSignIn.authenticationEvents.listen(
        _handleAuthenticationEvent,
        onError: _handleAuthenticationStreamError,
      );
    } on AssertionError catch (error) {
      throw DriveAuthException(error.message?.toString() ?? error.toString());
    } on GoogleSignInException catch (error) {
      throw DriveAuthException(_formatSignInException(error));
    } catch (error) {
      throw DriveAuthException(error.toString());
    }
  }

  void _handleAuthenticationEvent(GoogleSignInAuthenticationEvent event) {
    switch (event) {
      case GoogleSignInAuthenticationEventSignIn(:final user):
        _currentAccount = user;
        _cachedEmail = _nonEmpty(user.email) ?? _cachedEmail;
        _cachedDisplayName = _nonEmpty(user.displayName) ?? _cachedDisplayName;
        _cachedPhotoUrl = _nonEmpty(user.photoUrl) ?? _cachedPhotoUrl;
        // Do not transition to authenticated until an access token is acquired
        // from authorizeScopes(); signIn() emits the complete state once done.
        if (_isSignInInProgress || _cachedAccessToken == null) {
          return;
        }
        _stateEventsController.add(
          GoogleAuthState(
            status: GoogleAuthStatus.authenticated,
            email: _cachedEmail,
            displayName: _cachedDisplayName,
            photoUrl: _cachedPhotoUrl,
            accessToken: _cachedAccessToken,
          ),
        );
      case GoogleSignInAuthenticationEventSignOut():
        _clearLocalCache();
        _stateEventsController.add(const GoogleAuthState.unauthenticated());
    }
  }

  void _handleAuthenticationStreamError(Object error) {
    if (error is GoogleSignInException &&
        error.code == GoogleSignInExceptionCode.canceled) {
      return;
    }
    final String message = error is GoogleSignInException
        ? _formatSignInException(error)
        : error.toString();
    _stateEventsController.add(
      GoogleAuthState(
        status: GoogleAuthStatus.error,
        errorMessage: message,
      ),
    );
  }

  /// Starts an interactive sign-in and `drive.appdata` authorization flow.
  ///
  /// On non-web platforms (Android), account selection and `drive.appdata`
  /// consent execute sequentially in this single flow so callers only enter
  /// [GoogleAuthStatus.authenticated] after an access token is obtained.
  /// Returns `null` if the user cancels either prompt and clears any partial
  /// sign-in session.
  Future<GoogleAuthState?> signIn() async {
    await ensureInitialized();
    _isSignInInProgress = true;
    bool authenticatedInThisCall = false;

    try {
      final String? accessToken;
      if (!_isWeb && _googleSignIn.supportsAuthenticate()) {
        final GoogleSignInAccount account = await _googleSignIn.authenticate(
          scopeHint: scopes,
        );
        authenticatedInThisCall = true;
        _currentAccount = account;

        // Immediately request drive.appdata consent for the selected account
        // in the same sign-in flow (matching Web UX).
        final GoogleSignInClientAuthorization authorization =
            await account.authorizationClient.authorizeScopes(scopes);
        accessToken = _nonEmpty(authorization.accessToken);
      } else {
        if (_googleSignIn.supportsAuthenticate()) {
          final GoogleSignInAccount account = await _googleSignIn.authenticate(
            scopeHint: scopes,
          );
          authenticatedInThisCall = true;
          _currentAccount = account;
        }

        final GoogleSignInAuthorizationClient authClient =
            _currentAccount?.authorizationClient ??
            _googleSignIn.authorizationClient;

        final GoogleSignInClientAuthorization? silentAuth =
            await authClient.authorizationForScopes(scopes);
        final String? silentToken = _nonEmpty(silentAuth?.accessToken);
        accessToken = silentToken ??
            _nonEmpty((await authClient.authorizeScopes(scopes)).accessToken);
      }

      if (accessToken == null) {
        if (authenticatedInThisCall) {
          await _rollbackHalfAuthenticatedSession();
        }
        return null;
      }

      _cachedAccessToken = accessToken;
      return await _buildAuthenticatedState(accessToken: accessToken);
    } on GoogleSignInException catch (error) {
      if (authenticatedInThisCall) {
        await _rollbackHalfAuthenticatedSession();
      }
      if (_isCancellation(error)) {
        return null;
      }
      throw DriveAuthException(_formatSignInException(error));
    } catch (_) {
      if (authenticatedInThisCall) {
        await _rollbackHalfAuthenticatedSession();
      }
      rethrow;
    } finally {
      _isSignInInProgress = false;
    }
  }

  /// Attempts to restore an existing Google session without blocking prompts.
  ///
  /// Returns `null` when no previous session can be restored silently.
  Future<GoogleAuthState?> signInSilently() async {
    await ensureInitialized();

    try {
      final Future<GoogleSignInAccount?>? attempt =
          _googleSignIn.attemptLightweightAuthentication();
      if (attempt == null) {
        if (_currentAccount != null || _cachedAccessToken != null) {
          return await _buildAuthenticatedState(
            accessToken: _cachedAccessToken,
          );
        }
        return null;
      }

      final GoogleSignInAccount? account = await attempt;
      if (account == null) {
        return null;
      }

      _currentAccount = account;
      final GoogleSignInClientAuthorization? authorization =
          await account.authorizationClient.authorizationForScopes(scopes);
      _cachedAccessToken = authorization?.accessToken;

      return await _buildAuthenticatedState(accessToken: _cachedAccessToken);
    } on GoogleSignInException catch (error) {
      if (_isLightweightIgnorable(error)) {
        return null;
      }
      throw DriveAuthException(_formatSignInException(error));
    }
  }

  /// Returns an active OAuth 2.0 access token for `drive.appdata`.
  ///
  /// On non-web platforms (e.g. Android), if silent `authorizationForScopes`
  /// returns `null` or an empty token, calls `authorizeScopes` to trigger the
  /// consent prompt and obtain a valid bearer token. On Web, prompting occurs
  /// only when [promptIfUnauthorized] is `true` so browsers do not block popups
  /// outside user interactions. Returns `null` when unauthorized or cancelled.
  Future<String?> getAccessToken({bool promptIfUnauthorized = false}) async {
    await ensureInitialized();

    final GoogleSignInAuthorizationClient authClient =
        _currentAccount?.authorizationClient ??
        _googleSignIn.authorizationClient;

    try {
      final GoogleSignInClientAuthorization? silentAuth =
          await authClient.authorizationForScopes(scopes);
      final String? silentToken = _nonEmpty(silentAuth?.accessToken);
      if (silentToken != null) {
        _cachedAccessToken = silentToken;
        return silentToken;
      }

      if (promptIfUnauthorized || !_isWeb) {
        final GoogleSignInClientAuthorization promptedAuth =
            await authClient.authorizeScopes(scopes);
        final String? promptedToken = _nonEmpty(promptedAuth.accessToken);
        _cachedAccessToken = promptedToken;
        return promptedToken;
      }

      return _cachedAccessToken;
    } on GoogleSignInException catch (error) {
      if (_isCancellation(error)) {
        return null;
      }
      throw DriveAuthException(_formatSignInException(error));
    }
  }

  /// Fetches the user's `emailAddress`, `displayName`, and `photoLink` from
  /// Drive `about.get` when not provided by the sign-in SDK (e.g. Web
  /// `authorizeScopes`).
  ///
  /// Uses only the already-granted `drive.appdata` access token.
  Future<({String? email, String? displayName, String? photoUrl})?>
  fetchDriveUserInfo(String accessToken) async {
    if (accessToken.trim().isEmpty) {
      return null;
    }
    try {
      final Uri uri = Uri.https(
        'www.googleapis.com',
        '/drive/v3/about',
        <String, String>{'fields': 'user(emailAddress,displayName,photoLink)'},
      );
      final http.Response response = await _httpClient.get(
        uri,
        headers: <String, String>{'Authorization': 'Bearer $accessToken'},
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return null;
      }

      final Object? decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        return null;
      }
      final Object? userObj = decoded['user'];
      if (userObj is! Map<String, dynamic>) {
        return null;
      }

      final String? email = _nonEmpty(userObj['emailAddress'] as String?);
      final String? displayName = _nonEmpty(userObj['displayName'] as String?);
      final String? photoUrl = _nonEmpty(userObj['photoLink'] as String?);
      if (email != null) {
        _cachedEmail = email;
      }
      if (displayName != null) {
        _cachedDisplayName = displayName;
      }
      if (photoUrl != null) {
        _cachedPhotoUrl = photoUrl;
      }
      return (email: email, displayName: displayName, photoUrl: photoUrl);
    } catch (_) {
      // Best-effort profile enrichment: never fail auth if about.get fails.
      return null;
    }
  }

  /// Clears a stale cached access token (for example, after an HTTP 401).
  Future<void> clearCachedAccessToken([String? accessToken]) async {
    final String? tokenToClear = _nonEmpty(accessToken) ?? _cachedAccessToken;
    _cachedAccessToken = null;
    if (tokenToClear == null) {
      return;
    }
    await ensureInitialized();
    final GoogleSignInAuthorizationClient authClient =
        _currentAccount?.authorizationClient ??
        _googleSignIn.authorizationClient;
    await authClient.clearAuthorizationToken(accessToken: tokenToClear);
  }

  /// Signs out the current Google user while preserving app authorization.
  Future<void> signOut() async {
    _clearLocalCache();
    if (_initFuture != null) {
      await _initFuture;
      await _googleSignIn.signOut();
    }
  }

  /// Disconnects the current Google account and revokes granted OAuth tokens.
  Future<void> disconnect() async {
    _clearLocalCache();
    if (_initFuture != null) {
      await _initFuture;
      await _googleSignIn.disconnect();
    }
  }

  /// Releases internal stream and HTTP resources.
  Future<void> dispose() async {
    await _authEventsSub?.cancel();
    await _stateEventsController.close();
    if (_ownsHttpClient) {
      _httpClient.close();
    }
  }

  Future<GoogleAuthState> _buildAuthenticatedState({
    required String? accessToken,
  }) async {
    String? email = _nonEmpty(_currentAccount?.email) ?? _cachedEmail;
    String? displayName =
        _nonEmpty(_currentAccount?.displayName) ?? _cachedDisplayName;
    String? photoUrl =
        _nonEmpty(_currentAccount?.photoUrl) ?? _cachedPhotoUrl;

    if ((email == null || photoUrl == null) &&
        accessToken != null &&
        accessToken.isNotEmpty) {
      final profile = await fetchDriveUserInfo(accessToken);
      email = profile?.email ?? email;
      displayName = profile?.displayName ?? displayName;
      photoUrl = profile?.photoUrl ?? photoUrl;
    }

    _cachedEmail = email;
    _cachedDisplayName = displayName;
    _cachedPhotoUrl = photoUrl;

    return GoogleAuthState(
      status: GoogleAuthStatus.authenticated,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      accessToken: accessToken,
    );
  }

  Future<void> _rollbackHalfAuthenticatedSession() async {
    _clearLocalCache();
    try {
      await _googleSignIn.signOut();
    } catch (_) {
      // Best-effort cleanup so a cancelled consent leaves no partial session.
    }
  }

  void _clearLocalCache() {
    _currentAccount = null;
    _cachedAccessToken = null;
    _cachedEmail = null;
    _cachedDisplayName = null;
    _cachedPhotoUrl = null;
  }

  String? _nonEmpty(String? value) {
    if (value == null) {
      return null;
    }
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  bool _isCancellation(GoogleSignInException error) =>
      error.code == GoogleSignInExceptionCode.canceled;

  bool _isLightweightIgnorable(GoogleSignInException error) =>
      error.code == GoogleSignInExceptionCode.canceled ||
      error.code == GoogleSignInExceptionCode.interrupted ||
      error.code == GoogleSignInExceptionCode.uiUnavailable;

  String _formatSignInException(GoogleSignInException error) {
    final String? description = error.description;
    if (description != null && description.isNotEmpty) {
      return description;
    }
    return 'Google Sign-In failed (${error.code.name}).';
  }
}
