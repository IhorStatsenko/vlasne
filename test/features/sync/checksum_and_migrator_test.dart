import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:vlasne/core/models/models.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/services/checksum_helper.dart';
import 'package:vlasne/features/sync/services/json_backup_migrator.dart';

void main() {
  final DateTime fixedTime = DateTime.utc(2026, 12, 20, 12, 0);

  VlasneBackupEnvelope buildSampleEnvelope() {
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
          name: 'Monobank Black',
          accountType: AccountType.debitCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('12500.50'),
          createdAt: fixedTime,
          updatedAt: fixedTime,
        ),
        AccountModel(
          id: '22222222-2222-4222-8222-222222222222',
          name: 'Wise USD',
          accountType: AccountType.bankAccount,
          currencyCode: 'USD',
          balance: DecimalUtils.parse('1000.00'),
          createdAt: fixedTime,
          updatedAt: fixedTime,
        ),
      ],
    );

    final VlasneBackupEnvelope unsigned = VlasneBackupEnvelope(
      schemaVersion: kCurrentBackupSchemaVersion,
      exportedAt: fixedTime,
      activeDeviceId: '7b9a4c2e-5f1d-4e8a-9c3b-2a1d8e4f6b01',
      checksum: '',
      data: data,
    );
    return ChecksumHelper.populateChecksum(unsigned);
  }

  group('ChecksumHelper', () {
    test('produces deterministic 64-char lowercase SHA-256 hex digest', () {
      final VlasneBackupEnvelope envelope = buildSampleEnvelope();

      expect(envelope.checksum, hasLength(64));
      expect(envelope.checksum, matches(RegExp(r'^[0-9a-f]{64}$')));
      expect(ChecksumHelper.verifyEnvelope(envelope), isTrue);
    });

    test('is invariant to map key order and entity list ordering', () {
      final VlasneBackupEnvelope original = buildSampleEnvelope();
      final Map<String, dynamic> originalData =
          jsonDecode(jsonEncode(original.data.toJson()))
              as Map<String, dynamic>;

      // Reverse both settings key order and accounts list order.
      final Map<String, dynamic> settings =
          originalData['settings'] as Map<String, dynamic>;
      final Map<String, dynamic> reversedSettings = <String, dynamic>{
        for (final String key in settings.keys.toList().reversed)
          key: settings[key],
      };
      final List<dynamic> reversedAccounts =
          (originalData['accounts'] as List<dynamic>).reversed.toList();

      final Map<String, dynamic> reorderedData = <String, dynamic>{
        'transactions': <dynamic>[],
        'settings': reversedSettings,
        'ovdpPositions': <dynamic>[],
        'loans': <dynamic>[],
        'investmentPositions': <dynamic>[],
        'deposits': <dynamic>[],
        'cashFlowEvents': <dynamic>[],
        'accounts': reversedAccounts,
      };

      expect(
        ChecksumHelper.computeForDataMap(reorderedData),
        equals(original.checksum),
      );
    });

    test('detects tampered payload and missing checksum', () {
      final VlasneBackupEnvelope envelope = buildSampleEnvelope();
      final VlasneBackupEnvelope tampered = envelope.copyWith(
        data: envelope.data.copyWith(
          accounts: <AccountModel>[
            envelope.data.accounts.first.copyWith(
              balance: DecimalUtils.parse('999999.99'),
            ),
            envelope.data.accounts.last,
          ],
        ),
      );

      expect(ChecksumHelper.verifyEnvelope(tampered), isFalse);
      expect(
        ChecksumHelper.verifyEnvelope(envelope.copyWith(checksum: '')),
        isFalse,
      );
    });
  });

  group('JsonBackupMigrator', () {
    test('accepts valid schemaVersion 1 backup JSON', () {
      final VlasneBackupEnvelope envelope = buildSampleEnvelope();
      final String raw = jsonEncode(envelope.toJson());

      final BackupMigrationResult result =
          JsonBackupMigrator.migrateFromRawString(raw);

      expect(result, isA<BackupMigrationSuccess>());
      final BackupMigrationSuccess success = result as BackupMigrationSuccess;
      expect(success.originalSchemaVersion, equals(1));
      expect(success.wasMigrated, isFalse);
      expect(success.envelope, equals(envelope));
      expect(success.envelope.data.deposits, isEmpty);
      expect(success.envelope.data.loans, isEmpty);
      expect(success.envelope.data.ovdpPositions, isEmpty);
      expect(success.envelope.data.investmentPositions, isEmpty);
      expect(success.envelope.data.cashFlowEvents, isEmpty);
    });

    test('returns needsAppUpdate when remote schemaVersion > supported', () {
      final Map<String, dynamic> futureJson = buildSampleEnvelope().toJson()
        ..['schemaVersion'] = kCurrentBackupSchemaVersion + 1;

      final BackupMigrationResult result =
          JsonBackupMigrator.migrateToLatest(futureJson);

      expect(result, isA<BackupMigrationNeedsAppUpdate>());
      final BackupMigrationNeedsAppUpdate needsUpdate =
          result as BackupMigrationNeedsAppUpdate;
      expect(
        needsUpdate.remoteSchemaVersion,
        equals(kCurrentBackupSchemaVersion + 1),
      );
      expect(
        needsUpdate.supportedSchemaVersion,
        equals(kCurrentBackupSchemaVersion),
      );
    });

    test('returns typed checksumMismatch error when payload is modified', () {
      final Map<String, dynamic> json =
          jsonDecode(jsonEncode(buildSampleEnvelope().toJson()))
              as Map<String, dynamic>;
      final Map<String, dynamic> data = json['data'] as Map<String, dynamic>;
      final List<dynamic> accounts = data['accounts'] as List<dynamic>;
      (accounts.first as Map<String, dynamic>)['name'] = 'Tampered Card';

      final BackupMigrationResult result =
          JsonBackupMigrator.migrateToLatest(json);

      expect(result, isA<BackupMigrationFailure>());
      expect(
        (result as BackupMigrationFailure).errorType,
        equals(BackupMigrationErrorType.checksumMismatch),
      );
    });

    test('returns typed invalidJson / missingSchemaVersion errors', () {
      final BackupMigrationResult badSyntax =
          JsonBackupMigrator.migrateFromRawString('{not-json');
      expect(badSyntax, isA<BackupMigrationFailure>());
      expect(
        (badSyntax as BackupMigrationFailure).errorType,
        equals(BackupMigrationErrorType.invalidJson),
      );

      final BackupMigrationResult emptyString =
          JsonBackupMigrator.migrateFromRawString('   ');
      expect(emptyString, isA<BackupMigrationFailure>());
      expect(
        (emptyString as BackupMigrationFailure).errorType,
        equals(BackupMigrationErrorType.invalidJson),
      );

      final BackupMigrationResult listRoot =
          JsonBackupMigrator.migrateFromRawString('[]');
      expect(listRoot, isA<BackupMigrationFailure>());
      expect(
        (listRoot as BackupMigrationFailure).errorType,
        equals(BackupMigrationErrorType.invalidJson),
      );

      final BackupMigrationResult noVersion =
          JsonBackupMigrator.migrateToLatest(<String, dynamic>{
        'activeDeviceId': 'dev-1',
      });
      expect(noVersion, isA<BackupMigrationFailure>());
      expect(
        (noVersion as BackupMigrationFailure).errorType,
        equals(BackupMigrationErrorType.missingSchemaVersion),
      );
    });
  });
}
