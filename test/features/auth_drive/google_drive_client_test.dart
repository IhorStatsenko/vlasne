import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:vlasne/features/auth_drive/models/drive_sync_models.dart';
import 'package:vlasne/features/auth_drive/services/google_auth_service.dart';
import 'package:vlasne/features/auth_drive/services/google_drive_client.dart';

void main() {
  const expectedFields = 'id,name,modifiedTime,version,headRevisionId';

  group('GoogleDriveClient', () {
    test('findBackupFile returns metadata with version fallback when ETag header is missing', () async {
      late http.Request capturedRequest;

      final mockClient = MockClient((http.Request request) async {
        capturedRequest = request;
        return http.Response(
          jsonEncode(<String, dynamic>{
            'files': <Map<String, dynamic>>[
              <String, dynamic>{
                'id': 'drive-file-123',
                'name': 'vlasne_backup_v1.json',
                'modifiedTime': '2026-12-20T10:15:30.000Z',
                'version': '7',
                'headRevisionId': 'rev-abc',
              },
            ],
          }),
          200,
          headers: <String, String>{'content-type': 'application/json'},
        );
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async => 'test-token-abc',
      );

      final DriveFileMetadata? metadata = await client.findBackupFile();

      expect(capturedRequest.method, equals('GET'));
      expect(capturedRequest.url.host, equals('www.googleapis.com'));
      expect(capturedRequest.url.path, equals('/drive/v3/files'));
      expect(
        capturedRequest.url.queryParameters['spaces'],
        equals('appDataFolder'),
      );
      expect(
        capturedRequest.url.queryParameters['q'],
        equals("name='vlasne_backup_v1.json' and trashed=false"),
      );
      expect(
        capturedRequest.url.queryParameters['fields'],
        equals('files($expectedFields)'),
      );
      expect(
        capturedRequest.headers['Authorization'],
        equals('Bearer test-token-abc'),
      );

      expect(metadata, isNotNull);
      expect(metadata!.fileId, equals('drive-file-123'));
      expect(metadata.name, equals('vlasne_backup_v1.json'));
      expect(metadata.etag, equals('7'));
      expect(metadata.hasHttpEtag, isFalse);
      expect(
        metadata.modifiedTime,
        equals(DateTime.utc(2026, 12, 20, 10, 15, 30)),
      );
    });

    test('findBackupFile returns null when files list is empty', () async {
      final mockClient = MockClient((http.Request request) async {
        return http.Response(
          jsonEncode(<String, dynamic>{'files': <dynamic>[]}),
          200,
          headers: <String, String>{'content-type': 'application/json'},
        );
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async => 'test-token-abc',
      );

      final DriveFileMetadata? metadata = await client.findBackupFile();
      expect(metadata, isNull);
    });

    test('readBackupFile returns UTF-8 JSON body and ETag header when present', () async {
      late http.Request capturedRequest;
      const String sampleJson = '{"title":"Власне²","schemaVersion":1}';

      final mockClient = MockClient((http.Request request) async {
        capturedRequest = request;
        return http.Response.bytes(
          utf8.encode(sampleJson),
          200,
          headers: <String, String>{
            'content-type': 'application/json',
            'etag': '"etag-read-v1"',
          },
        );
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async => 'test-token-abc',
      );

      final DriveFileContent content = await client.readBackupFile('file-456');

      expect(capturedRequest.method, equals('GET'));
      expect(capturedRequest.url.path, equals('/drive/v3/files/file-456'));
      expect(capturedRequest.url.queryParameters['alt'], equals('media'));
      expect(
        capturedRequest.headers['Authorization'],
        equals('Bearer test-token-abc'),
      );

      expect(content.metadata.fileId, equals('file-456'));
      expect(content.metadata.etag, equals('"etag-read-v1"'));
      expect(content.metadata.hasHttpEtag, isTrue);
      expect(content.rawJson, equals(sampleJson));
    });

    test(
      'readBackupFile fetches metadata version fallback when ETag header is omitted (Web CORS)',
      () async {
        final List<http.Request> capturedRequests = <http.Request>[];
        const String sampleJson = '{"schemaVersion":1}';

        final mockClient = MockClient((http.Request request) async {
          capturedRequests.add(request);
          if (request.url.queryParameters['alt'] == 'media') {
            return http.Response.bytes(
              utf8.encode(sampleJson),
              200,
              headers: <String, String>{'content-type': 'application/json'},
            );
          }
          return http.Response(
            jsonEncode(<String, dynamic>{
              'id': 'file-456',
              'name': 'vlasne_backup_v1.json',
              'modifiedTime': '2026-12-20T12:15:00.000Z',
              'version': '11',
              'headRevisionId': 'rev-11',
            }),
            200,
            headers: <String, String>{'content-type': 'application/json'},
          );
        });

        final client = GoogleDriveClient(
          httpClient: mockClient,
          accessTokenProvider: () async => 'test-token-abc',
        );

        final DriveFileContent content = await client.readBackupFile('file-456');

        expect(capturedRequests, hasLength(2));
        expect(
          capturedRequests[1].url.path,
          equals('/drive/v3/files/file-456'),
        );
        expect(
          capturedRequests[1].url.queryParameters['fields'],
          equals(expectedFields),
        );
        expect(content.rawJson, equals(sampleJson));
        expect(content.metadata.fileId, equals('file-456'));
        expect(content.metadata.etag, equals('11'));
        expect(content.metadata.hasHttpEtag, isFalse);
      },
    );

    test(
      'createBackupFile sends multipart POST with fields and falls back to version',
      () async {
        late http.Request capturedRequest;
        const String payloadJson = '{"accounts":[]}';

        final mockClient = MockClient((http.Request request) async {
          capturedRequest = request;
          return http.Response(
            jsonEncode(<String, dynamic>{
              'id': 'created-file-789',
              'name': 'vlasne_backup_v1.json',
              'modifiedTime': '2026-12-20T12:00:00.000Z',
              'version': '1',
            }),
            200,
            headers: <String, String>{'content-type': 'application/json'},
          );
        });

        final client = GoogleDriveClient(
          httpClient: mockClient,
          accessTokenProvider: () async => 'test-token-abc',
        );

        final DriveFileMetadata created = await client.createBackupFile(
          payloadJson,
        );

        expect(capturedRequest.method, equals('POST'));
        expect(capturedRequest.url.path, equals('/upload/drive/v3/files'));
        expect(
          capturedRequest.url.queryParameters['uploadType'],
          equals('multipart'),
        );
        expect(
          capturedRequest.url.queryParameters['fields'],
          equals(expectedFields),
        );
        expect(
          capturedRequest.headers['Content-Type'],
          startsWith('multipart/related; boundary='),
        );
        expect(
          capturedRequest.headers['Authorization'],
          equals('Bearer test-token-abc'),
        );

        final String requestBody = utf8.decode(capturedRequest.bodyBytes);
        expect(requestBody, contains('"name":"vlasne_backup_v1.json"'));
        expect(requestBody, contains('"parents":["appDataFolder"]'));
        expect(requestBody, contains(payloadJson));

        expect(created.fileId, equals('created-file-789'));
        expect(created.name, equals('vlasne_backup_v1.json'));
        expect(created.etag, equals('1'));
        expect(created.hasHttpEtag, isFalse);
        expect(
          created.modifiedTime,
          equals(DateTime.utc(2026, 12, 20, 12, 0, 0)),
        );
      },
    );

    test(
      'updateBackupFile sends If-Match header when ETag is provided and returns updated ETag',
      () async {
        late http.Request capturedRequest;
        const String updatedJson = '{"accounts":[{"id":"1"}]}';

        final mockClient = MockClient((http.Request request) async {
          capturedRequest = request;
          return http.Response(
            jsonEncode(<String, dynamic>{
              'id': 'file-456',
              'name': 'vlasne_backup_v1.json',
              'modifiedTime': '2026-12-20T12:30:00.000Z',
              'version': '2',
            }),
            200,
            headers: <String, String>{
              'content-type': 'application/json',
              'etag': '"etag-v2"',
            },
          );
        });

        final client = GoogleDriveClient(
          httpClient: mockClient,
          accessTokenProvider: () async => 'test-token-abc',
        );

        final DriveFileMetadata updated = await client.updateBackupFile(
          fileId: 'file-456',
          jsonContent: updatedJson,
          ifMatchEtag: '"etag-v1"',
        );

        expect(capturedRequest.method, equals('PATCH'));
        expect(
          capturedRequest.url.path,
          equals('/upload/drive/v3/files/file-456'),
        );
        expect(
          capturedRequest.url.queryParameters['uploadType'],
          equals('media'),
        );
        expect(
          capturedRequest.url.queryParameters['fields'],
          equals(expectedFields),
        );
        expect(capturedRequest.headers['If-Match'], equals('"etag-v1"'));
        expect(
          capturedRequest.headers['Authorization'],
          equals('Bearer test-token-abc'),
        );
        expect(utf8.decode(capturedRequest.bodyBytes), equals(updatedJson));

        expect(updated.fileId, equals('file-456'));
        expect(updated.etag, equals('"etag-v2"'));
        expect(updated.hasHttpEtag, isTrue);
      },
    );

    test(
      'updateBackupFile omits If-Match and returns version fallback when ETag is absent on Web',
      () async {
        late http.Request capturedRequest;
        const String updatedJson = '{"schemaVersion":1,"updated":true}';

        final mockClient = MockClient((http.Request request) async {
          capturedRequest = request;
          return http.Response(
            jsonEncode(<String, dynamic>{
              'id': 'file-456',
              'name': 'vlasne_backup_v1.json',
              'modifiedTime': '2026-12-20T12:45:00.000Z',
              'version': '12',
              'headRevisionId': 'rev-12',
            }),
            200,
            headers: <String, String>{'content-type': 'application/json'},
          );
        });

        final client = GoogleDriveClient(
          httpClient: mockClient,
          accessTokenProvider: () async => 'test-token-abc',
        );

        final DriveFileMetadata updated = await client.updateBackupFile(
          fileId: 'file-456',
          jsonContent: updatedJson,
        );

        expect(capturedRequest.method, equals('PATCH'));
        expect(capturedRequest.headers.containsKey('If-Match'), isFalse);
        expect(
          capturedRequest.url.queryParameters['fields'],
          equals(expectedFields),
        );
        expect(updated.fileId, equals('file-456'));
        expect(updated.etag, equals('12'));
        expect(updated.hasHttpEtag, isFalse);
      },
    );

    test('HTTP 412 throws DriveConflictException', () async {
      final mockClient = MockClient((http.Request request) async {
        return http.Response(
          jsonEncode(<String, dynamic>{
            'error': <String, dynamic>{
              'code': 412,
              'message': 'Precondition Failed',
            },
          }),
          412,
          headers: <String, String>{
            'content-type': 'application/json',
            'etag': '"etag-newer"',
          },
        );
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async => 'test-token-abc',
      );

      await expectLater(
        () => client.updateBackupFile(
          fileId: 'file-456',
          jsonContent: '{}',
          ifMatchEtag: '"etag-stale"',
        ),
        throwsA(
          isA<DriveConflictException>()
              .having(
                (DriveConflictException e) => e.message,
                'message',
                'Precondition Failed',
              )
              .having(
                (DriveConflictException e) => e.currentEtag,
                'currentEtag',
                '"etag-newer"',
              ),
        ),
      );
    });

    test('HTTP 401 clears cached token, retries once with fresh token, and succeeds', () async {
      final List<String?> authHeaders = <String?>[];
      final List<String> clearedTokens = <String>[];
      int tokenCallCount = 0;

      final mockClient = MockClient((http.Request request) async {
        authHeaders.add(request.headers['Authorization']);
        if (authHeaders.length == 1) {
          return http.Response(
            jsonEncode(<String, dynamic>{
              'error': <String, dynamic>{
                'code': 401,
                'message': 'Invalid Credentials',
              },
            }),
            401,
            headers: <String, String>{'content-type': 'application/json'},
          );
        }
        return http.Response(
          jsonEncode(<String, dynamic>{
            'files': <Map<String, dynamic>>[
              <String, dynamic>{
                'id': 'recovered-file',
                'name': 'vlasne_backup_v1.json',
                'version': '3',
              },
            ],
          }),
          200,
          headers: <String, String>{'content-type': 'application/json'},
        );
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async {
          tokenCallCount++;
          return tokenCallCount == 1 ? 'stale-token' : 'fresh-token';
        },
        onUnauthorized: (String token) async {
          clearedTokens.add(token);
        },
      );

      final DriveFileMetadata? metadata = await client.findBackupFile();

      expect(authHeaders, equals(<String>['Bearer stale-token', 'Bearer fresh-token']));
      expect(clearedTokens, equals(<String>['stale-token']));
      expect(metadata, isNotNull);
      expect(metadata!.fileId, equals('recovered-file'));
      expect(metadata.etag, equals('3'));
    });

    test('HTTP 401 retries at most once and throws DriveAuthException on second 401', () async {
      int httpCalls = 0;
      final List<String> clearedTokens = <String>[];
      int tokenCallCount = 0;

      final mockClient = MockClient((http.Request request) async {
        httpCalls++;
        return http.Response(
          jsonEncode(<String, dynamic>{
            'error': <String, dynamic>{
              'code': 401,
              'message': 'Invalid Credentials',
            },
          }),
          401,
          headers: <String, String>{'content-type': 'application/json'},
        );
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async {
          tokenCallCount++;
          return 'expired-token-$tokenCallCount';
        },
        onUnauthorized: (String token) async {
          clearedTokens.add(token);
        },
      );

      await expectLater(
        client.findBackupFile,
        throwsA(
          isA<DriveAuthException>().having(
            (DriveAuthException e) => e.message,
            'message',
            'Invalid Credentials',
          ),
        ),
      );
      expect(httpCalls, equals(2));
      expect(
        clearedTokens,
        equals(<String>['expired-token-1', 'expired-token-2']),
      );
    });

    test('missing access token throws DriveAuthException without HTTP call', () async {
      bool called = false;
      final mockClient = MockClient((http.Request request) async {
        called = true;
        return http.Response('{}', 200);
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async => null,
      );

      await expectLater(client.findBackupFile, throwsA(isA<DriveAuthException>()));
      expect(called, isFalse);
    });

    test('non-2xx response (e.g. 500) throws DriveApiException', () async {
      final mockClient = MockClient((http.Request request) async {
        return http.Response(
          jsonEncode(<String, dynamic>{
            'error': <String, dynamic>{
              'code': 500,
              'message': 'Backend Error',
            },
          }),
          500,
        );
      });

      final client = GoogleDriveClient(
        httpClient: mockClient,
        accessTokenProvider: () async => 'test-token-abc',
      );

      await expectLater(
        () => client.readBackupFile('file-456'),
        throwsA(
          isA<DriveApiException>()
              .having((DriveApiException e) => e.statusCode, 'statusCode', 500)
              .having((DriveApiException e) => e.message, 'message', 'Backend Error'),
        ),
      );
    });
  });

  group('GoogleAuthService', () {
    test('fetchDriveUserInfo reads emailAddress, displayName, and photoLink from Drive about.get', () async {
      late http.Request capturedRequest;
      final mockClient = MockClient((http.Request request) async {
        capturedRequest = request;
        return http.Response.bytes(
          utf8.encode(
            jsonEncode(<String, dynamic>{
              'user': <String, dynamic>{
                'emailAddress': 'vlasne.qa@gmail.com',
                'displayName': 'Ігор QA',
                'photoLink': 'https://lh3.googleusercontent.com/a/photo-123',
              },
            }),
          ),
          200,
          headers: <String, String>{'content-type': 'application/json'},
        );
      });

      final authService = GoogleAuthService(httpClient: mockClient);
      final profile = await authService.fetchDriveUserInfo('token-xyz');

      expect(capturedRequest.method, equals('GET'));
      expect(capturedRequest.url.host, equals('www.googleapis.com'));
      expect(capturedRequest.url.path, equals('/drive/v3/about'));
      expect(
        capturedRequest.url.queryParameters['fields'],
        equals('user(emailAddress,displayName,photoLink)'),
      );
      expect(
        capturedRequest.headers['Authorization'],
        equals('Bearer token-xyz'),
      );
      expect(profile, isNotNull);
      expect(profile!.email, equals('vlasne.qa@gmail.com'));
      expect(profile.displayName, equals('Ігор QA'));
      expect(
        profile.photoUrl,
        equals('https://lh3.googleusercontent.com/a/photo-123'),
      );
    });
  });
}
