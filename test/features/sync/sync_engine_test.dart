import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/models.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/utils/uuid_utils.dart';
import 'package:vlasne/features/auth_drive/services/google_drive_client.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/services/checksum_helper.dart';
import 'package:vlasne/features/sync/services/drift_backup_service.dart';
import 'package:vlasne/features/sync/services/sync_engine.dart';

class _FakeDriveServer {
  String? fileId;
  String etag = '"etag-1"';
  String? rawJson;
  String version = '1';
  bool omitPatchEtagHeader = false;
  bool omitPatchVersion = false;
  bool omitListEtagHeader = true;
  bool omitReadEtagHeader = false;
  int createCalls = 0;
  int updateCalls = 0;
  bool forceNextUpdate412 = false;
  bool throwNetworkErrorOnList = false;

  GoogleDriveClient buildClient() {
    return GoogleDriveClient(
      httpClient: MockClient(_handle),
      accessTokenProvider: () async => 'test-token',
    );
  }

  Future<http.Response> _handle(http.Request request) async {
    final String path = request.url.path;

    // List files in appDataFolder.
    if (request.method == 'GET' && path == '/drive/v3/files') {
      if (throwNetworkErrorOnList) {
        throw http.ClientException('No internet connection');
      }
      if (fileId == null) {
        return http.Response(jsonEncode(<String, dynamic>{'files': []}), 200);
      }
      return http.Response(
        jsonEncode(<String, dynamic>{
          'files': <Map<String, dynamic>>[
            <String, dynamic>{
              'id': fileId,
              'name': GoogleDriveClient.defaultBackupFileName,
              'modifiedTime': '2026-12-20T12:00:00.000Z',
              'version': version,
            },
          ],
        }),
        200,
        headers: omitListEtagHeader
            ? const <String, String>{}
            : <String, String>{'etag': '"list-collection-etag"'},
      );
    }

    // Read file content.
    if (request.method == 'GET' &&
        fileId != null &&
        path == '/drive/v3/files/$fileId' &&
        request.url.queryParameters['alt'] == 'media') {
      return http.Response.bytes(
        utf8.encode(rawJson ?? '{}'),
        200,
        headers: omitReadEtagHeader
            ? const <String, String>{}
            : <String, String>{'etag': etag},
      );
    }

    // Read file metadata (fallback when GET alt=media omits ETag header).
    if (request.method == 'GET' &&
        fileId != null &&
        path == '/drive/v3/files/$fileId' &&
        request.url.queryParameters['alt'] != 'media') {
      return http.Response(
        jsonEncode(<String, dynamic>{
          'id': fileId,
          'name': GoogleDriveClient.defaultBackupFileName,
          'modifiedTime': '2026-12-20T12:00:00.000Z',
          'version': version,
        }),
        200,
      );
    }

    // Create file (multipart).
    if (request.method == 'POST' && path == '/upload/drive/v3/files') {
      createCalls += 1;
      fileId = 'drive-file-1';
      etag = '"etag-1"';
      final String body = utf8.decode(request.bodyBytes);
      final int firstJsonStart = body.indexOf('{"schemaVersion"');
      if (firstJsonStart != -1) {
        final int boundaryIdx =
            body.indexOf('\r\n--vlasne_drive_multipart_boundary', firstJsonStart);
        rawJson = body.substring(firstJsonStart, boundaryIdx).trim();
      }
      return http.Response(
        jsonEncode(<String, dynamic>{
          'id': fileId,
          'name': GoogleDriveClient.defaultBackupFileName,
        }),
        200,
        headers: <String, String>{'etag': etag},
      );
    }

    // Update file (media PATCH).
    if (request.method == 'PATCH' &&
        fileId != null &&
        path == '/upload/drive/v3/files/$fileId') {
      updateCalls += 1;
      if (forceNextUpdate412) {
        forceNextUpdate412 = false;
        return http.Response(
          jsonEncode(<String, dynamic>{
            'error': <String, dynamic>{'message': 'Precondition Failed'},
          }),
          412,
          headers: <String, String>{'etag': '"etag-server-new"'},
        );
      }
      rawJson = utf8.decode(request.bodyBytes);
      version = '${(int.tryParse(version) ?? 1) + 1}';
      etag = '"etag-${updateCalls + 1}"';
      return http.Response(
        jsonEncode(<String, dynamic>{
          'id': fileId,
          'name': GoogleDriveClient.defaultBackupFileName,
          if (!omitPatchVersion) 'version': version,
        }),
        200,
        headers: omitPatchEtagHeader
            ? const <String, String>{}
            : <String, String>{'etag': etag},
      );
    }

    return http.Response('Not found: ${request.method} $path', 404);
  }
}

void main() {
  late AppDatabase db;
  late DriftBackupService backupService;
  late _FakeDriveServer server;
  late StreamController<List<ConnectivityResult>> connectivityController;

  final DateTime fixedTime = DateTime.utc(2026, 12, 20, 12, 0);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    backupService = DriftBackupService(db);
    server = _FakeDriveServer();
    connectivityController =
        StreamController<List<ConnectivityResult>>.broadcast();
  });

  tearDown(() async {
    await connectivityController.close();
    await db.close();
  });

  VlasneBackupEnvelope buildRemoteEnvelope({
    required String activeDeviceId,
    int schemaVersion = 1,
    String accountName = 'Remote Card',
  }) {
    final VlasneBackupData data = VlasneBackupData(
      settings: UserSettingsModel(
        baseCurrency: BaseCurrency.uah,
        locale: AppLocale.uk,
        fxRateSource: FxRateSource.nbu,
        updatedAt: fixedTime,
      ),
      accounts: <AccountModel>[
        AccountModel(
          id: '11111111-1111-4111-8111-111111111111',
          name: accountName,
          accountType: AccountType.debitCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('5000.00'),
          createdAt: fixedTime,
          updatedAt: fixedTime,
        ),
      ],
    );

    return ChecksumHelper.populateChecksum(
      VlasneBackupEnvelope(
        schemaVersion: schemaVersion,
        exportedAt: fixedTime,
        activeDeviceId: activeDeviceId,
        checksum: '',
        data: data,
      ),
    );
  }

  SyncEngine buildEngine({
    bool authenticated = true,
    List<ConnectivityResult> initialConnectivity = const <ConnectivityResult>[
      ConnectivityResult.wifi,
    ],
    Duration debounce = const Duration(milliseconds: 50),
  }) {
    return SyncEngine(
      backupService: backupService,
      driveClient: server.buildClient(),
      isAuthenticated: () => authenticated,
      checkConnectivity: () async => initialConnectivity,
      onConnectivityChanged: connectivityController.stream,
      debounceDuration: debounce,
      clock: () => fixedTime,
    );
  }

  group('SyncEngine', () {
    test('persists local deviceId and creates initial Drive snapshot when absent',
        () async {
      final SyncEngine engine = buildEngine();
      addTearDown(engine.dispose);

      await engine.initialize();

      expect(engine.state.deviceId, isNotNull);
      expect(UuidUtils.isValidV4(engine.state.deviceId!), isTrue);
      expect(engine.state.status, equals(SyncStatus.synced));
      expect(engine.state.activeDeviceId, equals(engine.state.deviceId));
      expect(server.createCalls, equals(1));
      expect(server.fileId, equals('drive-file-1'));
    });

    test('detects hijacked session when remote activeDeviceId != localDeviceId',
        () async {
      final SyncEngine engine = buildEngine();
      addTearDown(engine.dispose);

      final VlasneBackupEnvelope remote = buildRemoteEnvelope(
        activeDeviceId: 'other-device-9999',
      );
      server
        ..fileId = 'drive-file-1'
        ..etag = '"etag-remote"'
        ..rawJson = jsonEncode(remote.toJson());

      await engine.initialize();

      expect(engine.state.status, equals(SyncStatus.hijacked));
      expect(engine.state.isReadOnly, isTrue);
      expect(engine.state.activeDeviceId, equals('other-device-9999'));
      expect(() => engine.ensureWritable(),
          throwsA(isA<SyncWriteBlockedException>()));
      expect(server.updateCalls, equals(0));
    });

    test('detects hijacked session on unexpected ETag/version change',
        () async {
      final SyncEngine engine = buildEngine();
      addTearDown(engine.dispose);

      await engine.initialize();
      expect(engine.state.status, equals(SyncStatus.synced));

      // Remote file keeps same activeDeviceId, but ETag changed unexpectedly.
      final VlasneBackupEnvelope sameOwnerNewEtag = buildRemoteEnvelope(
        activeDeviceId: engine.state.deviceId!,
      );
      server
        ..etag = '"etag-changed-externally"'
        ..rawJson = jsonEncode(sameOwnerNewEtag.toJson());

      await engine.syncNow();

      expect(engine.state.status, equals(SyncStatus.hijacked));
      expect(engine.state.lastEtag, equals('"etag-changed-externally"'));
    });

    test('detects hijacked session when Drive returns HTTP 412', () async {
      final SyncEngine engine = buildEngine();
      addTearDown(engine.dispose);

      await engine.initialize();
      expect(engine.state.status, equals(SyncStatus.synced));

      server.forceNextUpdate412 = true;
      await engine.pushSnapshot();

      expect(engine.state.status, equals(SyncStatus.hijacked));
      expect(engine.state.isReadOnly, isTrue);
      expect(engine.state.lastEtag, equals('"etag-server-new"'));

      final SyncMetadataData? meta = await backupService.readSyncMetadata();
      expect(meta?.sessionStatus, equals(SyncSessionStatus.hijacked));
    });

    test('takeOverSession pushes local snapshot and reclaims ownership',
        () async {
      final SyncEngine engine = buildEngine();
      addTearDown(engine.dispose);

      // Seed local account.
      await db.into(db.accounts).insert(
            AccountsCompanion.insert(
              id: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
              name: 'Local Account',
              accountType: AccountType.cash,
              currencyCode: 'UAH',
              balance: Value(DecimalUtils.parse('300.00')),
              createdAt: fixedTime,
              updatedAt: fixedTime,
            ),
          );

      final VlasneBackupEnvelope remote = buildRemoteEnvelope(
        activeDeviceId: 'other-device-9999',
        accountName: 'Remote Account',
      );
      server
        ..fileId = 'drive-file-1'
        ..etag = '"etag-remote"'
        ..rawJson = jsonEncode(remote.toJson());

      await engine.initialize();
      expect(engine.state.status, equals(SyncStatus.hijacked));

      await engine.takeOverSession();

      expect(engine.state.status, equals(SyncStatus.synced));
      expect(engine.state.activeDeviceId, equals(engine.state.deviceId));
      expect(server.updateCalls, equals(1));
      final Map<String, dynamic> pushed =
          jsonDecode(server.rawJson!) as Map<String, dynamic>;
      expect(pushed['activeDeviceId'], equals(engine.state.deviceId));
      final List<dynamic> pushedAccounts =
          (pushed['data'] as Map<String, dynamic>)['accounts'] as List<dynamic>;
      expect(
        (pushedAccounts.single as Map<String, dynamic>)['name'],
        equals('Local Account'),
      );
    });

    test('pullFromDrive validates, atomically imports remote data, and claims session',
        () async {
      final SyncEngine engine = buildEngine();
      addTearDown(engine.dispose);

      // Seed a local account that should be replaced by remote pull.
      await db.into(db.accounts).insert(
            AccountsCompanion.insert(
              id: 'local-only-id',
              name: 'Old Local',
              accountType: AccountType.cash,
              currencyCode: 'UAH',
              createdAt: fixedTime,
              updatedAt: fixedTime,
            ),
          );

      final VlasneBackupEnvelope remote = buildRemoteEnvelope(
        activeDeviceId: 'other-device-9999',
        accountName: 'Synced Remote Card',
      );
      server
        ..fileId = 'drive-file-1'
        ..etag = '"etag-remote"'
        ..rawJson = jsonEncode(remote.toJson());

      await engine.initialize();
      expect(engine.state.status, equals(SyncStatus.hijacked));

      await engine.pullFromDrive();

      expect(engine.state.status, equals(SyncStatus.synced));
      expect(engine.state.activeDeviceId, equals(engine.state.deviceId));
      final List<Account> accounts = await db.select(db.accounts).get();
      expect(accounts, hasLength(1));
      expect(accounts.single.name, equals('Synced Remote Card'));
    });

    test('sets needsAppUpdate and NEVER overwrites Drive for newer schemaVersion',
        () async {
      final SyncEngine engine = buildEngine();
      addTearDown(engine.dispose);

      final Map<String, dynamic> futureEnvelope = buildRemoteEnvelope(
        activeDeviceId: 'other-device-9999',
        schemaVersion: kCurrentBackupSchemaVersion + 1,
      ).toJson();
      server
        ..fileId = 'drive-file-1'
        ..etag = '"etag-future"'
        ..rawJson = jsonEncode(futureEnvelope);

      await engine.initialize();

      expect(engine.state.status, equals(SyncStatus.needsAppUpdate));
      expect(engine.state.isReadOnly, isTrue);
      expect(
        engine.state.remoteSchemaVersion,
        equals(kCurrentBackupSchemaVersion + 1),
      );
      expect(server.updateCalls, equals(0));
      expect(server.createCalls, equals(0));

      // Attempted push and takeOver must NOT overwrite Drive.
      await engine.pushSnapshot();
      await engine.takeOverSession();
      expect(server.updateCalls, equals(0));
      expect(server.createCalls, equals(0));
    });

    test('handles offlineReadOnly mode from connectivity and network errors',
        () async {
      final SyncEngine offlineEngine = buildEngine(
        initialConnectivity: const <ConnectivityResult>[ConnectivityResult.none],
      );
      addTearDown(offlineEngine.dispose);

      await offlineEngine.initialize();

      expect(offlineEngine.state.status, equals(SyncStatus.offlineReadOnly));
      expect(offlineEngine.state.isOnline, isFalse);
      expect(offlineEngine.state.isReadOnly, isTrue);
      expect(offlineEngine.schedulePush(), isFalse);
      expect(() => offlineEngine.ensureWritable(),
          throwsA(isA<SyncWriteBlockedException>()));
      expect(server.createCalls, equals(0));

      // Transition back online -> should auto-sync and succeed.
      connectivityController.add(const <ConnectivityResult>[
        ConnectivityResult.wifi,
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 80));

      expect(offlineEngine.state.isOnline, isTrue);
      expect(offlineEngine.state.status, equals(SyncStatus.synced));
      expect(offlineEngine.state.isReadOnly, isFalse);

      // Simulate network failure during sync.
      server.throwNetworkErrorOnList = true;
      await offlineEngine.syncNow();
      expect(offlineEngine.state.status, equals(SyncStatus.offlineReadOnly));
      expect(offlineEngine.state.isReadOnly, isTrue);
    });

    test('schedulePush debounces multiple rapid mutations into one upload',
        () async {
      final SyncEngine engine = buildEngine(
        debounce: const Duration(milliseconds: 60),
      );
      addTearDown(engine.dispose);

      await engine.initialize();
      expect(server.createCalls, equals(1));
      expect(server.updateCalls, equals(0));

      expect(engine.schedulePush(), isTrue);
      expect(engine.schedulePush(), isTrue);
      expect(engine.schedulePush(), isTrue);
      expect(engine.hasActiveDebounceTimer, isTrue);
      expect(server.updateCalls, equals(0));

      await Future<void>.delayed(const Duration(milliseconds: 140));
      expect(server.updateCalls, equals(1));
      expect(engine.state.status, equals(SyncStatus.synced));
      expect(engine.state.hasPendingChanges, isFalse);
    });

    test(
      'takeOverSession followed immediately by syncNow stays synced in one try',
      () async {
        final SyncEngine engine = buildEngine();
        addTearDown(engine.dispose);

        await db.into(db.accounts).insert(
              AccountsCompanion.insert(
                id: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaa1',
                name: 'ID2 Local Card',
                accountType: AccountType.debitCard,
                currencyCode: 'UAH',
                balance: Value(DecimalUtils.parse('1200.00')),
                createdAt: fixedTime,
                updatedAt: fixedTime,
              ),
            );

        final VlasneBackupEnvelope remote = buildRemoteEnvelope(
          activeDeviceId: 'device-id-1',
          accountName: 'ID1 Remote Card',
        );
        server
          ..fileId = 'drive-file-1'
          ..etag = '"etag-id1"'
          ..version = '10'
          ..omitListEtagHeader = false
          ..rawJson = jsonEncode(remote.toJson());

        await engine.initialize();
        expect(engine.state.status, equals(SyncStatus.hijacked));

        await engine.takeOverSession();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.activeDeviceId, equals(engine.state.deviceId));
        expect(engine.state.lastEtag, equals('"etag-2"'));

        final SyncMetadataData? metaAfterTakeOver =
            await backupService.readSyncMetadata();
        expect(metaAfterTakeOver?.activeDeviceId, equals(engine.state.deviceId));
        expect(metaAfterTakeOver?.driveFileId, equals('drive-file-1'));
        expect(metaAfterTakeOver?.lastEtag, equals('"etag-2"'));
        expect(metaAfterTakeOver?.sessionStatus, equals(SyncSessionStatus.active));

        // Immediately sync again on ID2: MUST stay synced, NOT hijack.
        await engine.syncNow();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.isHijacked, isFalse);
        expect(engine.state.activeDeviceId, equals(engine.state.deviceId));
        expect(server.updateCalls, equals(1));
      },
    );

    test(
      'pullFromDrive followed immediately by syncNow stays synced on same remote version',
      () async {
        final SyncEngine engine = buildEngine();
        addTearDown(engine.dispose);

        final VlasneBackupEnvelope remote = buildRemoteEnvelope(
          activeDeviceId: 'device-id-1',
          accountName: 'ID1 Remote Card',
        );
        server
          ..fileId = 'drive-file-1'
          ..etag = '"etag-id1"'
          ..version = '5'
          ..rawJson = jsonEncode(remote.toJson());

        await engine.initialize();
        expect(engine.state.status, equals(SyncStatus.hijacked));

        await engine.pullFromDrive();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.activeDeviceId, equals(engine.state.deviceId));
        expect(engine.state.lastEtag, equals('"etag-2"'));

        final SyncMetadataData? metaAfterPull =
            await backupService.readSyncMetadata();
        expect(metaAfterPull?.activeDeviceId, equals(engine.state.deviceId));
        expect(metaAfterPull?.lastEtag, equals('"etag-2"'));
        expect(metaAfterPull?.lastSyncedAt, isNotNull);
        expect(metaAfterPull?.sessionStatus, equals(SyncSessionStatus.active));

        // Immediately sync again on ID2: MUST stay synced, NOT hijack.
        await engine.syncNow();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.isHijacked, isFalse);
        expect(server.updateCalls, equals(1));
      },
    );

    test(
      'takeOverSession stays synced when PATCH omits ETag header (version fallback) and GET returns HTTP ETag or bumped version',
      () async {
        final SyncEngine engine = buildEngine();
        addTearDown(engine.dispose);

        final VlasneBackupEnvelope remote = buildRemoteEnvelope(
          activeDeviceId: 'device-id-1',
        );
        server
          ..fileId = 'drive-file-1'
          ..etag = '"etag-id1"'
          ..version = '10'
          ..omitPatchEtagHeader = true
          ..rawJson = jsonEncode(remote.toJson());

        await engine.initialize();
        expect(engine.state.status, equals(SyncStatus.hijacked));

        await engine.takeOverSession();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.lastEtag, equals('11'));
        expect(engine.state.hasHttpEtag, isFalse);

        // Next sync gets a real HTTP ETag header for the exact same snapshot.
        await engine.syncNow();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.lastEtag, equals('"etag-2"'));
        expect(engine.state.hasHttpEtag, isTrue);

        // Simulate Web CORS where both PATCH and GET omit ETag and Drive bumps
        // `version` asynchronously after upload for the same snapshot.
        server
          ..omitReadEtagHeader = true
          ..version = '12';
        await engine.syncNow();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.lastEtag, equals('12'));
        expect(engine.state.hasHttpEtag, isFalse);
      },
    );

    test(
      'updateBackupFile without ETag or version clears stale ETag instead of reusing pre-PATCH If-Match',
      () async {
        final SyncEngine engine = buildEngine();
        addTearDown(engine.dispose);

        final VlasneBackupEnvelope remote = buildRemoteEnvelope(
          activeDeviceId: 'device-id-1',
        );
        server
          ..fileId = 'drive-file-1'
          ..etag = '"etag-stale-pre-patch"'
          ..omitPatchEtagHeader = true
          ..omitPatchVersion = true
          ..rawJson = jsonEncode(remote.toJson());

        await engine.initialize();
        expect(engine.state.status, equals(SyncStatus.hijacked));

        await engine.takeOverSession();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.lastEtag, isNull);
        expect(engine.state.hasHttpEtag, isFalse);

        final SyncMetadataData? meta = await backupService.readSyncMetadata();
        expect(meta?.lastEtag, isNull);

        await engine.syncNow();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.lastEtag, equals('"etag-2"'));
        expect(engine.state.hasHttpEtag, isTrue);
      },
    );

    test(
      'sets isFirstTimeSetup when remote backup is missing and local accounts are empty',
      () async {
        final SyncEngine engine = buildEngine();
        addTearDown(engine.dispose);

        await engine.initialize();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.isFirstTimeSetup, isTrue);

        engine.completeFirstTimeSetup();
        expect(engine.state.isFirstTimeSetup, isFalse);
      },
    );

    test(
      'syncOrCreateOnSignIn pulls and imports existing remote backup including showWelcomeModal instead of creating a new DB',
      () async {
        final SyncEngine engine = buildEngine();
        addTearDown(engine.dispose);
        final DateTime snapshotTime = DateTime.utc(2026, 12, 23, 10, 0);

        final VlasneBackupEnvelope remote = ChecksumHelper.populateChecksum(
          VlasneBackupEnvelope(
            schemaVersion: 1,
            exportedAt: snapshotTime,
            activeDeviceId: 'other-device-uuid',
            checksum: '',
            data: VlasneBackupData(
              settings: UserSettingsModel(
                baseCurrency: BaseCurrency.eur,
                locale: AppLocale.en,
                fxRateSource: FxRateSource.monobank,
                showWelcomeModal: false,
                updatedAt: snapshotTime,
              ),
              accounts: <AccountModel>[
                AccountModel(
                  id: '11111111-1111-4111-8111-111111111199',
                  name: 'Existing Drive Card',
                  accountType: AccountType.debitCard,
                  currencyCode: 'EUR',
                  balance: DecimalUtils.parse('2500.00'),
                  createdAt: snapshotTime,
                  updatedAt: snapshotTime,
                ),
              ],
            ),
          ),
        );
        server
          ..fileId = 'existing-drive-file'
          ..etag = '"etag-10"'
          ..rawJson = jsonEncode(remote.toJson());

        await engine.syncOrCreateOnSignIn();

        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.wasHijacked, isFalse);
        expect(engine.state.isFirstTimeSetup, isFalse);
        expect(server.createCalls, equals(0));
        expect(server.updateCalls, equals(1));

        final settingsRow = await (db.select(
          db.userSettings,
        )..where((t) => t.id.equals(AppDatabase.defaultSettingsId))).getSingle();
        expect(settingsRow.baseCurrency, equals(BaseCurrency.eur));
        expect(settingsRow.locale, equals(AppLocale.en));
        expect(settingsRow.showWelcomeModal, isFalse);

        final accounts = await db.select(db.accounts).get();
        expect(accounts, hasLength(1));
        expect(accounts.single.name, equals('Existing Drive Card'));
      },
    );

    test(
      'checkRemoteSession and ensureWritableAsync detect takeover by another device and set wasHijacked',
      () async {
        final SyncEngine engine = buildEngine();
        addTearDown(engine.dispose);
        final DateTime snapshotTime = DateTime.utc(2026, 12, 23, 10, 0);

        await engine.initialize();
        expect(engine.state.status, equals(SyncStatus.synced));
        expect(engine.state.wasHijacked, isFalse);

        final VlasneBackupEnvelope hijackedRemote =
            ChecksumHelper.populateChecksum(
          VlasneBackupEnvelope(
            schemaVersion: 1,
            exportedAt: snapshotTime,
            activeDeviceId: 'second-device-uuid',
            checksum: '',
            data: VlasneBackupData(
              settings: UserSettingsModel(updatedAt: snapshotTime),
            ),
          ),
        );
        server
          ..etag = '"etag-2"'
          ..rawJson = jsonEncode(hijackedRemote.toJson());

        await expectLater(
          engine.ensureWritableAsync,
          throwsA(
            isA<SyncWriteBlockedException>().having(
              (SyncWriteBlockedException e) => e.status,
              'status',
              SyncStatus.hijacked,
            ),
          ),
        );

        expect(engine.state.status, equals(SyncStatus.hijacked));
        expect(engine.state.wasHijacked, isTrue);
      },
    );
  });
}
