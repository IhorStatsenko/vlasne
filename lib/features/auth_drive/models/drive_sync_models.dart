import 'package:flutter/foundation.dart';

/// Authentication lifecycle state for Google Sign-In and Drive access.
enum GoogleAuthStatus {
  /// User is not currently authenticated.
  unauthenticated,

  /// Authentication or authorization operation is in progress.
  loading,

  /// User is authenticated and ready for Drive operations.
  authenticated,

  /// Last authentication or authorization operation failed.
  error,
}

/// Immutable authentication state exposed by `googleAuthControllerProvider`.
@immutable
class GoogleAuthState {
  /// Creates a [GoogleAuthState].
  const GoogleAuthState({
    required this.status,
    this.email,
    this.displayName,
    this.photoUrl,
    this.accessToken,
    this.errorMessage,
  });

  /// Creates an initial unauthenticated [GoogleAuthState].
  const GoogleAuthState.unauthenticated()
      : status = GoogleAuthStatus.unauthenticated,
        email = null,
        displayName = null,
        photoUrl = null,
        accessToken = null,
        errorMessage = null;

  /// Current authentication status.
  final GoogleAuthStatus status;

  /// Signed-in Google account email address, if available.
  final String? email;

  /// Signed-in Google account display name, if available.
  final String? displayName;

  /// Signed-in Google account profile photo URL, if available.
  final String? photoUrl;

  /// Active OAuth 2.0 bearer access token for `drive.appdata`.
  final String? accessToken;

  /// Error description when [status] is [GoogleAuthStatus.error].
  final String? errorMessage;

  /// Whether the user currently holds an authenticated session.
  bool get isAuthenticated => status == GoogleAuthStatus.authenticated;

  /// Returns a copy of this state with updated fields.
  GoogleAuthState copyWith({
    GoogleAuthStatus? status,
    String? email,
    bool clearEmail = false,
    String? displayName,
    bool clearDisplayName = false,
    String? photoUrl,
    bool clearPhotoUrl = false,
    String? accessToken,
    bool clearAccessToken = false,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return GoogleAuthState(
      status: status ?? this.status,
      email: clearEmail ? null : (email ?? this.email),
      displayName: clearDisplayName ? null : (displayName ?? this.displayName),
      photoUrl: clearPhotoUrl ? null : (photoUrl ?? this.photoUrl),
      accessToken: clearAccessToken ? null : (accessToken ?? this.accessToken),
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is GoogleAuthState &&
        other.status == status &&
        other.email == email &&
        other.displayName == displayName &&
        other.photoUrl == photoUrl &&
        other.accessToken == accessToken &&
        other.errorMessage == errorMessage;
  }

  @override
  int get hashCode => Object.hash(
    status,
    email,
    displayName,
    photoUrl,
    accessToken,
    errorMessage,
  );

  @override
  String toString() =>
      'GoogleAuthState(status: $status, email: $email, '
      'displayName: $displayName, hasPhotoUrl: ${photoUrl != null}, '
      'hasAccessToken: ${accessToken != null}, errorMessage: $errorMessage)';
}

/// Metadata for a backup file stored in Google Drive `appDataFolder`.
@immutable
class DriveFileMetadata {
  /// Creates a [DriveFileMetadata].
  const DriveFileMetadata({
    required this.fileId,
    required this.name,
    this.etag,
    this.modifiedTime,
    this.hasHttpEtag = false,
  });

  /// Google Drive file identifier.
  final String fileId;

  /// File name inside `appDataFolder` (e.g. `vlasne_backup_v1.json`).
  final String name;

  /// HTTP `ETag` (or Drive `version` / `headRevisionId` fallback when CORS
  /// hides the `etag` response header on Web).
  final String? etag;

  /// Server-reported last modification timestamp (UTC).
  final DateTime? modifiedTime;

  /// Whether [etag] came from a real HTTP `ETag` header (safe for `If-Match`).
  final bool hasHttpEtag;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is DriveFileMetadata &&
        other.fileId == fileId &&
        other.name == name &&
        other.etag == etag &&
        other.modifiedTime == modifiedTime &&
        other.hasHttpEtag == hasHttpEtag;
  }

  @override
  int get hashCode =>
      Object.hash(fileId, name, etag, modifiedTime, hasHttpEtag);

  @override
  String toString() =>
      'DriveFileMetadata(fileId: $fileId, name: $name, etag: $etag, '
      'hasHttpEtag: $hasHttpEtag, modifiedTime: $modifiedTime)';
}

/// Combined metadata and raw JSON payload downloaded from Google Drive.
@immutable
class DriveFileContent {
  /// Creates a [DriveFileContent].
  const DriveFileContent({
    required this.metadata,
    required this.rawJson,
  });

  /// Metadata including `fileId` and response `etag`.
  final DriveFileMetadata metadata;

  /// Raw JSON text stored inside the backup file.
  final String rawJson;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is DriveFileContent &&
        other.metadata == metadata &&
        other.rawJson == rawJson;
  }

  @override
  int get hashCode => Object.hash(metadata, rawJson);
}

/// Thrown when Google Sign-In or Drive authorization fails (including HTTP 401).
class DriveAuthException implements Exception {
  /// Creates a [DriveAuthException].
  const DriveAuthException([
    this.message = 'Google Drive authentication or authorization failed.',
  ]);

  /// Human-readable error message.
  final String message;

  @override
  String toString() => 'DriveAuthException: $message';
}

/// Thrown on HTTP 412 Precondition Failed due to an `If-Match` ETag mismatch.
class DriveConflictException implements Exception {
  /// Creates a [DriveConflictException].
  const DriveConflictException([
    this.message = 'Google Drive file was modified by another session (HTTP 412).',
    this.currentEtag,
  ]);

  /// Human-readable conflict description.
  final String message;

  /// Optional current ETag returned by the server, if present.
  final String? currentEtag;

  @override
  String toString() => 'DriveConflictException: $message';
}

/// Thrown for non-2xx Google Drive API responses other than 401 and 412.
class DriveApiException implements Exception {
  /// Creates a [DriveApiException].
  const DriveApiException({
    required this.statusCode,
    required this.message,
  });

  /// HTTP status code returned by Google Drive API.
  final int statusCode;

  /// Error message extracted from the response body or status.
  final String message;

  @override
  String toString() => 'DriveApiException($statusCode): $message';
}
