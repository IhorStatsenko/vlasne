import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vlasne/core/database/app_database.dart';
import 'package:vlasne/core/models/models.dart';
import 'package:vlasne/core/utils/decimal_utils.dart';
import 'package:vlasne/core/utils/uuid_utils.dart';
import 'package:vlasne/features/sync/models/backup_envelope.dart';
import 'package:vlasne/features/sync/services/checksum_helper.dart';
import 'package:vlasne/features/sync/services/drift_backup_service.dart';
import 'package:vlasne/features/sync/services/local_json_backup_service.dart';

void main() {
  late AppDatabase db;
  late DriftBackupService backupService;

  final DateTime now = DateTime.utc(2026, 12, 20, 10, 0);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    backupService = DriftBackupService(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seedAllCacheTables() async {
    await db.into(db.fxRatesCache).insert(
          FxRatesCacheCompanion.insert(
            id: 'nbu:USD:UAH',
            source: FxRateSource.nbu,
            baseCurrency: 'USD',
            quoteCurrency: 'UAH',
            officialRate: Value(DecimalUtils.parse('41.50')),
            lastUpdatedAt: now,
          ),
        );
    await db.into(db.depoSecuritiesCache).insert(
          DepoSecuritiesCacheCompanion.insert(
            isin: 'UA4000227193',
            isinSuffix6: '227193',
            isinSuffix4: '7193',
            issuerName: 'MinFin Ukraine',
            currencyCode: 'UAH',
            nominal: DecimalUtils.parse('1000.00'),
            couponRate: DecimalUtils.parse('16.80'),
            maturityDate: '2027-05-12',
            lastUpdatedAt: now,
          ),
        );
    await db.into(db.marketQuotesCache).insert(
          MarketQuotesCacheCompanion.insert(
            symbolKey: 'crypto:BTC',
            assetType: InvestmentAssetType.crypto,
            ticker: 'BTC',
            quoteCurrency: 'USD',
            price: DecimalUtils.parse('95000.00'),
            provider: 'coingecko',
            lastUpdatedAt: now,
          ),
        );
    await db.into(db.syncMetadata).insert(
          SyncMetadataCompanion.insert(
            id: AppDatabase.defaultSyncMetadataId,
            deviceId: 'local-device-uuid-v4',
            activeDeviceId: const Value('local-device-uuid-v4'),
            driveFileId: const Value('drive-file-1'),
            lastEtag: const Value('"etag-1"'),
            sessionStatus: const Value(SyncSessionStatus.active),
          ),
        );
  }

  VlasneBackupEnvelope buildRichEnvelope() {
    final VlasneBackupData data = VlasneBackupData(
      settings: UserSettingsModel(
        baseCurrency: BaseCurrency.usd,
        locale: AppLocale.en,
        fxRateSource: FxRateSource.monobank,
        updatedAt: now,
      ),
      accounts: <AccountModel>[
        AccountModel(
          id: '11111111-1111-4111-8111-111111111111',
          name: 'Monobank Black',
          accountType: AccountType.debitCard,
          currencyCode: 'UAH',
          balance: DecimalUtils.parse('45200.50'),
          createdAt: now,
          updatedAt: now,
        ),
      ],
      transactions: <TransactionModel>[
        TransactionModel(
          id: '33333333-3333-4333-8333-333333333331',
          accountId: '11111111-1111-4111-8111-111111111111',
          type: TransactionType.income,
          amount: DecimalUtils.parse('1000.00'),
          signedDelta: DecimalUtils.parse('1000.00'),
          currencyCode: 'UAH',
          fxRateSnapshot: DecimalUtils.parse('1'),
          baseCurrencyCode: 'UAH',
          cashFlowEventId: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
          occurredAt: now,
          createdAt: now,
          updatedAt: now,
        ),
      ],
      deposits: <DepositModel>[
        DepositModel(
          id: '55555555-5555-4555-8555-555555555555',
          name: 'Mono Deposit',
          principalAmount: DecimalUtils.parse('50000.00'),
          currencyCode: 'UAH',
          annualRate: DecimalUtils.parse('15.00'),
          startDate: '2026-09-01',
          endDate: '2027-03-01',
          payoutType: DepositPayoutType.endOfTerm,
          taxRate: DecimalUtils.parse('23.00'),
          targetAccountId: '11111111-1111-4111-8111-111111111111',
          createdAt: now,
          updatedAt: now,
        ),
      ],
      loans: <LoanModel>[
        LoanModel(
          id: '66666666-6666-4666-8666-666666666666',
          name: 'Laptop Installment',
          initialAmount: DecimalUtils.parse('36000.00'),
          currentDebt: DecimalUtils.parse('18000.00'),
          currencyCode: 'UAH',
          startDate: '2026-08-01',
          createdAt: now,
          updatedAt: now,
        ),
      ],
      ovdpPositions: <OvdpPositionModel>[
        OvdpPositionModel(
          id: '77777777-7777-4777-8777-777777777777',
          isin: 'UA4000227193',
          title: 'OVDP 2027',
          currencyCode: 'UAH',
          nominalPerUnit: DecimalUtils.parse('1000.00'),
          quantity: 10,
          purchasePricePerUnit: DecimalUtils.parse('1010.25'),
          purchaseDate: '2026-10-01',
          couponRate: DecimalUtils.parse('16.80'),
          maturityDate: '2027-05-12',
          couponSchedule: <OvdpCouponItem>[
            OvdpCouponItem(
              date: '2027-05-12',
              amountPerUnit: DecimalUtils.parse('84.00'),
            ),
          ],
          createdAt: now,
          updatedAt: now,
        ),
      ],
      investmentPositions: <InvestmentPositionModel>[
        InvestmentPositionModel(
          id: '99999999-9999-4999-8999-999999999999',
          assetType: InvestmentAssetType.crypto,
          ticker: 'BTC',
          externalId: 'bitcoin',
          name: 'Bitcoin',
          quoteCurrency: 'USD',
          quantity: DecimalUtils.parse('0.00045000'),
          averageBuyPrice: DecimalUtils.parse('80000.00'),
          createdAt: now,
          updatedAt: now,
        ),
      ],
      cashFlowEvents: <CashFlowEventModel>[
        CashFlowEventModel(
          id: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
          title: 'OVDP Coupon',
          type: CashFlowType.income,
          amount: DecimalUtils.parse('840.00'),
          currencyCode: 'UAH',
          scheduledDate: '2027-05-12',
          sourceType: CashFlowSourceType.ovdpCoupon,
          sourceEntityId: '77777777-7777-4777-8777-777777777777',
          targetAccountId: '11111111-1111-4111-8111-111111111111',
          createdAt: now,
          updatedAt: now,
        ),
      ],
    );

    return ChecksumHelper.populateChecksum(
      VlasneBackupEnvelope(
        schemaVersion: kCurrentBackupSchemaVersion,
        exportedAt: now,
        activeDeviceId: 'remote-device-uuid',
        checksum: '',
        data: data,
      ),
    );
  }

  group('DriftBackupService', () {
    test('exports empty future modules as [] with valid SHA-256 checksum',
        () async {
      await db.into(db.accounts).insert(
            AccountsCompanion.insert(
              id: UuidUtils.generateV4(),
              name: 'Cash UAH',
              accountType: AccountType.cash,
              currencyCode: 'UAH',
              balance: Value(DecimalUtils.parse('2500.00')),
              createdAt: now,
              updatedAt: now,
            ),
          );

      final VlasneBackupEnvelope envelope = await backupService.exportEnvelope(
        activeDeviceId: 'dev-1',
        exportedAt: now,
      );

      expect(envelope.schemaVersion, equals(1));
      expect(envelope.activeDeviceId, equals('dev-1'));
      expect(ChecksumHelper.verifyEnvelope(envelope), isTrue);
      expect(envelope.data.accounts, hasLength(1));
      expect(envelope.data.deposits, equals(const <DepositModel>[]));
      expect(envelope.data.loans, equals(const <LoanModel>[]));
      expect(envelope.data.ovdpPositions, equals(const <OvdpPositionModel>[]));
      expect(
        envelope.data.investmentPositions,
        equals(const <InvestmentPositionModel>[]),
      );
      expect(
        envelope.data.cashFlowEvents,
        equals(const <CashFlowEventModel>[]),
      );
    });

    test(
        'importEnvelopeAtomic replaces user tables and preserves all 4 cache/metadata tables',
        () async {
      await seedAllCacheTables();

      // Seed an existing user account that should be replaced by import.
      await db.into(db.accounts).insert(
            AccountsCompanion.insert(
              id: 'old-account-id',
              name: 'Old Account',
              accountType: AccountType.cash,
              currencyCode: 'UAH',
              createdAt: now,
              updatedAt: now,
            ),
          );

      final VlasneBackupEnvelope incoming = buildRichEnvelope();
      await backupService.importEnvelopeAtomic(incoming);

      // Verify user tables now match incoming envelope exactly.
      final VlasneBackupEnvelope exported = await backupService.exportEnvelope(
        activeDeviceId: 'remote-device-uuid',
        exportedAt: now,
      );
      expect(exported.data.accounts, hasLength(1));
      expect(exported.data.accounts.single.name, equals('Monobank Black'));
      expect(exported.data.transactions, hasLength(1));
      expect(exported.data.deposits, hasLength(1));
      expect(exported.data.loans, hasLength(1));
      expect(exported.data.ovdpPositions, hasLength(1));
      expect(exported.data.ovdpPositions.single.couponSchedule, hasLength(1));
      expect(exported.data.investmentPositions, hasLength(1));
      expect(
        exported.data.investmentPositions.single.quantity,
        equals(DecimalUtils.parse('0.00045')),
      );
      expect(exported.data.cashFlowEvents, hasLength(1));
      expect(exported.data.settings.baseCurrency, equals(BaseCurrency.usd));
      expect(exported.data.settings.locale, equals(AppLocale.en));
      expect(exported.checksum, equals(incoming.checksum));

      // Verify ALL 4 local cache & metadata tables were preserved untouched.
      expect(await db.select(db.fxRatesCache).get(), hasLength(1));
      expect(await db.select(db.depoSecuritiesCache).get(), hasLength(1));
      expect(await db.select(db.marketQuotesCache).get(), hasLength(1));
      final SyncMetadataData metadata =
          (await db.select(db.syncMetadata).get()).single;
      expect(metadata.deviceId, equals('local-device-uuid-v4'));
      expect(metadata.driveFileId, equals('drive-file-1'));
      expect(metadata.lastEtag, equals('"etag-1"'));
    });

    test('getOrCreateLocalDeviceId persists a single UUID v4 across calls',
        () async {
      final String first = await backupService.getOrCreateLocalDeviceId();
      final String second = await backupService.getOrCreateLocalDeviceId();

      expect(UuidUtils.isValidV4(first), isTrue);
      expect(second, equals(first));
    });
  });

  group('LocalJsonBackupService', () {
    test('formats filename as vlasne_backup_YYYYMMDD.json', () {
      expect(
        LocalJsonBackupService.formatFileName(DateTime.utc(2026, 1, 5)),
        equals('vlasne_backup_20260105.json'),
      );
    });

    test('validates checksum and schemaVersion before atomic import', () async {
      final LocalJsonBackupService localService = LocalJsonBackupService(
        backupService: backupService,
        clock: () => now,
      );

      final VlasneBackupEnvelope valid = buildRichEnvelope();
      final LocalImportResult okResult = await localService.importRawJsonString(
        jsonEncode(valid.toJson()),
        fileName: 'vlasne_backup_20261220.json',
      );
      expect(okResult, isA<LocalImportSuccess>());
      expect(await db.select(db.accounts).get(), hasLength(1));

      // Newer schema version must return LocalImportNeedsAppUpdate without
      // clearing existing accounts.
      final Map<String, dynamic> futureJson = valid.toJson()
        ..['schemaVersion'] = 99;
      final LocalImportResult futureResult =
          await localService.importRawJsonString(
        jsonEncode(futureJson),
        fileName: 'future.json',
      );
      expect(futureResult, isA<LocalImportNeedsAppUpdate>());
      expect(await db.select(db.accounts).get(), hasLength(1));

      // Corrupted checksum must fail without modifying Drift.
      final Map<String, dynamic> tamperedJson = valid.toJson()
        ..['checksum'] = '0000';
      final LocalImportResult badChecksumResult =
          await localService.importRawJsonString(
        jsonEncode(tamperedJson),
        fileName: 'bad.json',
      );
      expect(badChecksumResult, isA<LocalImportFailure>());
      expect(
        (badChecksumResult as LocalImportFailure).errorType,
        equals(BackupMigrationErrorType.checksumMismatch),
      );
      expect(await db.select(db.accounts).get(), hasLength(1));
    });
  });
}
