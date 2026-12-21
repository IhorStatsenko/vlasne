import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/drive_sync_models.dart';

/// Asynchronous callback providing the current OAuth 2.0 bearer access token.
typedef AccessTokenProvider = Future<String?> Function();

/// Optional callback invoked when the Drive API responds with HTTP 401 so a
/// stale or revoked OAuth token can be cleared from local caches.
typedef UnauthorizedCallback = Future<void> Function(String staleToken);

/// Lightweight REST client for reading and writing `vlasne_backup_v1.json`
/// inside Google Drive's hidden `appDataFolder`.
class GoogleDriveClient {
  /// Creates a [GoogleDriveClient].
  GoogleDriveClient({
    required http.Client httpClient,
    required AccessTokenProvider accessTokenProvider,
    UnauthorizedCallback? onUnauthorized,
    this.backupFileName = defaultBackupFileName,
  })  : _client = httpClient,
        _tokenProvider = accessTokenProvider,
        _unauthorizedCallback = onUnauthorized;

  /// Canonical backup file name stored in Google Drive `appDataFolder`.
  static const String defaultBackupFileName = 'vlasne_backup_v1.json';

  static const String _driveHost = 'www.googleapis.com';
  static const String _appDataSpace = 'appDataFolder';
  static const String _metadataFields =
      'id,name,modifiedTime,version,headRevisionId';
  static const String _listFields = 'files($_metadataFields)';

  final http.Client _client;
  final AccessTokenProvider _tokenProvider;
  final UnauthorizedCallback? _unauthorizedCallback;

  /// Target file name inside `appDataFolder`.
  final String backupFileName;

  /// Searches for [backupFileName] in Google Drive `appDataFolder`.
  ///
  /// Returns `null` when no matching non-trashed file exists.
  Future<DriveFileMetadata?> findBackupFile() async {
    final Uri uri = Uri.https(_driveHost, '/drive/v3/files', <String, String>{
      'spaces': _appDataSpace,
      'q': "name='$backupFileName' and trashed=false",
      'fields': _listFields,
    });

    final (:http.Response response, token: _) = await _sendWithAuthRetry(
      (Map<String, String> headers) => _client.get(uri, headers: headers),
    );

    final Map<String, dynamic> payload = _decodeJsonMap(response);
    final List<dynamic>? files = payload['files'] as List<dynamic>?;
    if (files == null || files.isEmpty) {
      return null;
    }

    final Map<String, dynamic> firstFile = files.first as Map<String, dynamic>;
    // Do NOT pass the `files.list` collection response's HTTP `ETag` header
    // here: it identifies the list payload, not the individual backup file.
    return _parseMetadata(firstFile);
  }

  /// Downloads the raw JSON content and metadata of [fileId].
  ///
  /// If the `etag` response header is hidden (e.g. by browser CORS on Web),
  /// fetches file metadata with `version` / `headRevisionId` as a fallback.
  Future<DriveFileContent> readBackupFile(String fileId) async {
    final Uri mediaUri = Uri.https(
      _driveHost,
      '/drive/v3/files/$fileId',
      <String, String>{'alt': 'media'},
    );

    final (:http.Response response, :String token) = await _sendWithAuthRetry(
      (Map<String, String> headers) => _client.get(mediaUri, headers: headers),
    );

    final String rawJson = utf8.decode(response.bodyBytes);
    final String? headerEtag = _readHeaderCaseInsensitive(
      response.headers,
      'etag',
    );
    if (headerEtag != null && headerEtag.trim().isNotEmpty) {
      return DriveFileContent(
        metadata: DriveFileMetadata(
          fileId: fileId,
          name: backupFileName,
          etag: headerEtag,
          hasHttpEtag: true,
        ),
        rawJson: rawJson,
      );
    }

    final DriveFileMetadata metadata = await _fetchFileMetadata(
      fileId: fileId,
      token: token,
    );
    return DriveFileContent(metadata: metadata, rawJson: rawJson);
  }

  /// Creates [backupFileName] in `appDataFolder` via multipart/related upload.
  Future<DriveFileMetadata> createBackupFile(String jsonContent) async {
    final Uri uri = Uri.https(
      _driveHost,
      '/upload/drive/v3/files',
      <String, String>{
        'uploadType': 'multipart',
        'fields': _metadataFields,
      },
    );

    const String boundary = 'vlasne_drive_multipart_boundary';
    final String metadataJson = jsonEncode(<String, dynamic>{
      'name': backupFileName,
      'parents': <String>[_appDataSpace],
      'mimeType': 'application/json',
    });

    final StringBuffer multipartBody = StringBuffer()
      ..write('--$boundary\r\n')
      ..write('Content-Type: application/json; charset=UTF-8\r\n\r\n')
      ..write('$metadataJson\r\n')
      ..write('--$boundary\r\n')
      ..write('Content-Type: application/json; charset=UTF-8\r\n\r\n')
      ..write('$jsonContent\r\n')
      ..write('--$boundary--\r\n');
    final List<int> bodyBytes = utf8.encode(multipartBody.toString());

    final (:http.Response response, token: _) = await _sendWithAuthRetry(
      (Map<String, String> headers) => _client.post(
        uri,
        headers: <String, String>{
          ...headers,
          'Content-Type': 'multipart/related; boundary=$boundary',
        },
        body: bodyBytes,
      ),
    );

    final Map<String, dynamic> payload = _decodeJsonMap(response);
    return _parseMetadata(
      payload,
      headerEtag: _readHeaderCaseInsensitive(response.headers, 'etag'),
    );
  }

  /// Updates [fileId] with [jsonContent], sending `If-Match` only when a real
  /// HTTP [ifMatchEtag] is provided.
  ///
  /// Throws [DriveConflictException] on HTTP 412 Precondition Failed.
  Future<DriveFileMetadata> updateBackupFile({
    required String fileId,
    required String jsonContent,
    String? ifMatchEtag,
  }) async {
    final Uri uri = Uri.https(
      _driveHost,
      '/upload/drive/v3/files/$fileId',
      <String, String>{
        'uploadType': 'media',
        'fields': _metadataFields,
      },
    );
    final List<int> bodyBytes = utf8.encode(jsonContent);

    final (:http.Response response, token: _) = await _sendWithAuthRetry(
      (Map<String, String> headers) => _client.patch(
        uri,
        headers: <String, String>{
          ...headers,
          'Content-Type': 'application/json; charset=UTF-8',
          if (ifMatchEtag != null && ifMatchEtag.trim().isNotEmpty)
            'If-Match': ifMatchEtag,
        },
        body: bodyBytes,
      ),
    );

    final String? headerEtag = _readHeaderCaseInsensitive(
      response.headers,
      'etag',
    );
    final String decoded = utf8.decode(response.bodyBytes).trim();
    if (decoded.isEmpty) {
      return DriveFileMetadata(
        fileId: fileId,
        name: backupFileName,
        etag: headerEtag,
        hasHttpEtag: headerEtag != null && headerEtag.trim().isNotEmpty,
      );
    }

    final Map<String, dynamic> payload =
        jsonDecode(decoded) as Map<String, dynamic>;
    return _parseMetadata(
      payload,
      fallbackFileId: fileId,
      headerEtag: headerEtag,
    );
  }

  Future<DriveFileMetadata> _fetchFileMetadata({
    required String fileId,
    required String token,
  }) async {
    final Uri metadataUri = Uri.https(
      _driveHost,
      '/drive/v3/files/$fileId',
      <String, String>{'fields': _metadataFields},
    );
    final http.Response response = await _client.get(
      metadataUri,
      headers: _bearerHeaders(token),
    );
    await _throwIfError(response, usedToken: token);

    final Map<String, dynamic> payload = _decodeJsonMap(response);
    return _parseMetadata(
      payload,
      fallbackFileId: fileId,
      headerEtag: _readHeaderCaseInsensitive(response.headers, 'etag'),
    );
  }

  /// Sends an authenticated Drive API request and retries exactly once on HTTP
  /// 401 after clearing the stale token and fetching a fresh one.
  Future<({http.Response response, String token})> _sendWithAuthRetry(
    Future<http.Response> Function(Map<String, String> headers) send,
  ) async {
    String token = await _requireAccessToken();
    http.Response response = await send(_bearerHeaders(token));
    bool alreadyClearedToken = false;

    if (response.statusCode == 401 && _unauthorizedCallback != null) {
      await _unauthorizedCallback(token);
      alreadyClearedToken = true;
      final String? freshToken = _nonEmpty(await _tokenProvider());
      if (freshToken != null) {
        token = freshToken;
        alreadyClearedToken = false;
        response = await send(_bearerHeaders(token));
      }
    }

    await _throwIfError(
      response,
      usedToken: token,
      skipUnauthorizedCallback: alreadyClearedToken,
    );
    return (response: response, token: token);
  }

  Future<String> _requireAccessToken() async {
    final String? token = _nonEmpty(await _tokenProvider());
    if (token == null) {
      throw const DriveAuthException('Missing Google Drive access token.');
    }
    return token;
  }

  Map<String, String> _bearerHeaders(String token) {
    return <String, String>{'Authorization': 'Bearer $token'};
  }

  Future<void> _throwIfError(
    http.Response response, {
    required String usedToken,
    bool skipUnauthorizedCallback = false,
  }) async {
    final int status = response.statusCode;
    if (status >= 200 && status < 300) {
      return;
    }

    if (status == 401) {
      if (!skipUnauthorizedCallback && _unauthorizedCallback != null) {
        await _unauthorizedCallback(usedToken);
      }
      throw DriveAuthException(
        _extractErrorMessage(response, 'Unauthorized (HTTP 401).'),
      );
    }

    if (status == 412) {
      throw DriveConflictException(
        _extractErrorMessage(
          response,
          'ETag precondition failed (HTTP 412).',
        ),
        _readHeaderCaseInsensitive(response.headers, 'etag'),
      );
    }

    throw DriveApiException(
      statusCode: status,
      message: _extractErrorMessage(
        response,
        'Google Drive API error (HTTP $status).',
      ),
    );
  }

  Map<String, dynamic> _decodeJsonMap(http.Response response) {
    final String decoded = utf8.decode(response.bodyBytes);
    final Object? parsed = jsonDecode(decoded);
    if (parsed is Map<String, dynamic>) {
      return parsed;
    }
    throw DriveApiException(
      statusCode: response.statusCode,
      message: 'Unexpected Google Drive JSON response format.',
    );
  }

  DriveFileMetadata _parseMetadata(
    Map<String, dynamic> json, {
    String? fallbackFileId,
    String? headerEtag,
  }) {
    final String? id = (json['id'] as String?) ?? fallbackFileId;
    if (id == null || id.isEmpty) {
      throw const DriveApiException(
        statusCode: 200,
        message: 'Google Drive metadata response missing file id.',
      );
    }

    final String? realEtag =
        _nonEmpty(headerEtag) ?? _nonEmpty(json['etag'] as String?);
    final String? fallbackVersion =
        _nonEmpty(json['version']?.toString()) ??
        _nonEmpty(json['headRevisionId'] as String?);

    final String? rawModifiedTime = json['modifiedTime'] as String?;
    return DriveFileMetadata(
      fileId: id,
      name: (json['name'] as String?) ?? backupFileName,
      etag: realEtag ?? fallbackVersion,
      modifiedTime:
          rawModifiedTime == null ? null : DateTime.tryParse(rawModifiedTime),
      hasHttpEtag: realEtag != null,
    );
  }

  String? _nonEmpty(String? value) {
    if (value == null) {
      return null;
    }
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  String? _readHeaderCaseInsensitive(
    Map<String, String> headers,
    String targetKey,
  ) {
    final String lowerTarget = targetKey.toLowerCase();
    for (final MapEntry<String, String> entry in headers.entries) {
      if (entry.key.toLowerCase() == lowerTarget) {
        return entry.value;
      }
    }
    return null;
  }

  String _extractErrorMessage(http.Response response, String fallback) {
    final String body = utf8.decode(response.bodyBytes).trim();
    if (body.isEmpty) {
      return fallback;
    }
    try {
      final Object? parsed = jsonDecode(body);
      if (parsed is Map<String, dynamic>) {
        final Object? errorObj = parsed['error'];
        if (errorObj is Map<String, dynamic>) {
          final Object? message = errorObj['message'];
          if (message is String && message.isNotEmpty) {
            return message;
          }
        }
        final Object? topMessage = parsed['message'];
        if (topMessage is String && topMessage.isNotEmpty) {
          return topMessage;
        }
      }
    } catch (_) {
      // Fall back to raw response body below when response is not JSON.
    }
    return body;
  }
}
