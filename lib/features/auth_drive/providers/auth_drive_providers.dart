import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../models/drive_sync_models.dart';
import '../services/google_auth_service.dart';
import '../services/google_drive_client.dart';

/// Provides a shared [http.Client] closed automatically on provider disposal.
final httpClientProvider = Provider<http.Client>((Ref ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

/// Provides the [GoogleAuthService] wrapping `GoogleSignIn`.
final googleAuthServiceProvider = Provider<GoogleAuthService>((Ref ref) {
  final http.Client httpClient = ref.watch(httpClientProvider);
  final service = GoogleAuthService(httpClient: httpClient);
  ref.onDispose(() {
    unawaited(service.dispose());
  });
  return service;
});

/// Manages Google Sign-In authentication and `drive.appdata` token state.
class GoogleAuthController extends Notifier<GoogleAuthState> {
  StreamSubscription<GoogleAuthState>? _eventsSub;

  GoogleAuthService get _authService => ref.read(googleAuthServiceProvider);

  @override
  GoogleAuthState build() {
    _eventsSub?.cancel();
    _eventsSub = _authService.stateEvents.listen(_onPlatformStateEvent);
    ref.onDispose(() {
      _eventsSub?.cancel();
      _eventsSub = null;
    });
    return const GoogleAuthState.unauthenticated();
  }

  void _onPlatformStateEvent(GoogleAuthState eventState) {
    if (eventState.status == GoogleAuthStatus.unauthenticated) {
      state = const GoogleAuthState.unauthenticated();
      return;
    }

    if (eventState.status == GoogleAuthStatus.authenticated) {
      final String? effectiveToken = eventState.accessToken ?? state.accessToken;
      // Never mark the session as authenticated without an access token.
      if (effectiveToken == null || effectiveToken.isEmpty) {
        return;
      }
      state = state.copyWith(
        status: GoogleAuthStatus.authenticated,
        email: eventState.email,
        displayName: eventState.displayName,
        photoUrl: eventState.photoUrl,
        accessToken: effectiveToken,
        clearErrorMessage: true,
      );
      return;
    }

    if (eventState.status == GoogleAuthStatus.error) {
      state = state.copyWith(
        status: GoogleAuthStatus.error,
        errorMessage: eventState.errorMessage,
      );
    }
  }

  /// Ensures `GoogleSignIn` is initialized (safe to call from Web UI hooks).
  Future<void> ensureInitialized() async {
    try {
      await _authService.ensureInitialized();
    } on DriveAuthException catch (error) {
      state = state.copyWith(
        status: GoogleAuthStatus.error,
        errorMessage: error.message,
      );
    } catch (error) {
      state = state.copyWith(
        status: GoogleAuthStatus.error,
        errorMessage: error.toString(),
      );
    }
  }

  /// Triggers interactive Google Sign-In and `drive.appdata` scope consent.
  Future<void> signIn() async {
    state = state.copyWith(
      status: GoogleAuthStatus.loading,
      clearErrorMessage: true,
    );

    try {
      final GoogleAuthState? nextState = await _authService.signIn();
      if (nextState == null ||
          nextState.accessToken == null ||
          nextState.accessToken!.isEmpty) {
        // User cancelled either account picker or consent dialog: return cleanly
        // to unauthenticated without leaving a half-authenticated session.
        state = const GoogleAuthState.unauthenticated();
        return;
      }
      state = nextState;
    } on DriveAuthException catch (error) {
      state = GoogleAuthState(
        status: GoogleAuthStatus.error,
        errorMessage: error.message,
      );
    } catch (error) {
      state = GoogleAuthState(
        status: GoogleAuthStatus.error,
        errorMessage: error.toString(),
      );
    }
  }

  /// Attempts silent/lightweight session restoration without blocking UI.
  Future<void> signInSilently() async {
    try {
      final GoogleAuthState? restored = await _authService.signInSilently();
      if (restored != null) {
        state = restored;
      }
    } on DriveAuthException catch (error) {
      state = state.copyWith(
        status: GoogleAuthStatus.error,
        errorMessage: error.message,
      );
    }
  }

  /// Returns a valid OAuth 2.0 bearer access token when available.
  Future<String?> getValidAccessToken({
    bool promptIfUnauthorized = false,
  }) async {
    final String? token = await _authService.getAccessToken(
      promptIfUnauthorized: promptIfUnauthorized,
    );
    final String? resolvedToken = token ?? state.accessToken;
    if (resolvedToken != null && resolvedToken.isNotEmpty) {
      String? email = state.email;
      String? displayName = state.displayName;
      String? photoUrl = state.photoUrl;

      if (email == null ||
          email.isEmpty ||
          photoUrl == null ||
          photoUrl.isEmpty) {
        final profile = await _authService.fetchDriveUserInfo(resolvedToken);
        email = profile?.email ?? email;
        displayName = profile?.displayName ?? displayName;
        photoUrl = profile?.photoUrl ?? photoUrl;
      }

      if (resolvedToken != state.accessToken ||
          email != state.email ||
          displayName != state.displayName ||
          photoUrl != state.photoUrl) {
        state = state.copyWith(
          status: GoogleAuthStatus.authenticated,
          email: email,
          displayName: displayName,
          photoUrl: photoUrl,
          accessToken: resolvedToken,
          clearErrorMessage: true,
        );
      }
    }
    return resolvedToken;
  }

  /// Clears a stale cached access token from memory and the platform SDK.
  Future<void> clearCachedAccessToken([String? accessToken]) async {
    final String? staleToken = accessToken ?? state.accessToken;
    state = state.copyWith(clearAccessToken: true);
    try {
      await _authService.clearCachedAccessToken(staleToken);
    } catch (_) {
      // Best-effort cache invalidation; callers still surface the 401 error.
    }
  }

  /// Signs out the active Google user and clears local session state.
  Future<void> signOut() async {
    state = state.copyWith(
      status: GoogleAuthStatus.loading,
      clearErrorMessage: true,
    );
    try {
      await _authService.signOut();
      state = const GoogleAuthState.unauthenticated();
    } catch (error) {
      state = state.copyWith(
        status: GoogleAuthStatus.error,
        errorMessage: error.toString(),
      );
    }
  }

  /// Revokes OAuth consent and signs out the active Google user.
  Future<void> disconnect() async {
    state = state.copyWith(
      status: GoogleAuthStatus.loading,
      clearErrorMessage: true,
    );
    try {
      await _authService.disconnect();
      state = const GoogleAuthState.unauthenticated();
    } catch (error) {
      state = state.copyWith(
        status: GoogleAuthStatus.error,
        errorMessage: error.toString(),
      );
    }
  }
}

/// Provides [GoogleAuthController] managing [GoogleAuthState].
final googleAuthControllerProvider =
    NotifierProvider<GoogleAuthController, GoogleAuthState>(
      GoogleAuthController.new,
    );

/// Provides [GoogleDriveClient] wired to the active auth token getter.
final googleDriveClientProvider = Provider<GoogleDriveClient>((Ref ref) {
  final http.Client httpClient = ref.watch(httpClientProvider);
  return GoogleDriveClient(
    httpClient: httpClient,
    accessTokenProvider: () =>
        ref.read(googleAuthControllerProvider.notifier).getValidAccessToken(),
    onUnauthorized: (String staleToken) => ref
        .read(googleAuthControllerProvider.notifier)
        .clearCachedAccessToken(staleToken),
  );
});
