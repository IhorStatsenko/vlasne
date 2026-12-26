import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/utils/uuid_utils.dart';
import '../models/backup_envelope.dart';
import 'checksum_helper.dart';

/// Atomically exports and imports user-scoped tables between [AppDatabase] and
/// [VlasneBackupEnvelope] while preserving all local cache and sync metadata
/// tables (`fx_rates_cache`, `depo_securities_cache`, `market_quotes_cache`,
/// `sync_metadata`).
class DriftBackupService {
  /// Creates a [DriftBackupService] backed by [database].
  DriftBackupService(this._db);

  final AppDatabase _db;

  /// Reads all user-scoped tables from [AppDatabase], constructs a versioned
  /// [VlasneBackupEnvelope], and populates its deterministic SHA-256 checksum.
  Future<VlasneBackupEnvelope> exportEnvelope({
    required String activeDeviceId,
    DateTime? exportedAt,
  }) async {
    await _db.ensureDefaultUserSettings();

    final UserSetting? settingsRow = await (_db.select(_db.userSettings)
          ..where((t) => t.id.equals(AppDatabase.defaultSettingsId)))
        .getSingleOrNull();
    final List<Account> accountRows = await _db.select(_db.accounts).get();
    final List<Transaction> txRows = await _db.select(_db.transactions).get();
    final List<Deposit> depositRows = await _db.select(_db.deposits).get();
    final List<Loan> loanRows = await _db.select(_db.loans).get();
    final List<OvdpPosition> ovdpRows =
        await _db.select(_db.ovdpPositions).get();
    final List<InvestmentPosition> investmentRows =
        await _db.select(_db.investmentPositions).get();
    final List<CashFlowEvent> cashFlowRows =
        await _db.select(_db.cashFlowEvents).get();

    final DateTime timestamp = (exportedAt ?? DateTime.now()).toUtc();
    final UserSettingsModel settings = settingsRow == null
        ? UserSettingsModel(updatedAt: timestamp)
        : UserSettingsModel(
            baseCurrency: settingsRow.baseCurrency,
            locale: settingsRow.locale,
            fxRateSource: settingsRow.fxRateSource,
            showWelcomeModal: settingsRow.showWelcomeModal,
            updatedAt: settingsRow.updatedAt.toUtc(),
          );

    final VlasneBackupData data = VlasneBackupData(
      settings: settings,
      accounts: accountRows.map(_accountFromRow).toList(growable: false),
      transactions: txRows.map(_transactionFromRow).toList(growable: false),
      deposits: depositRows.map(_depositFromRow).toList(growable: false),
      loans: loanRows.map(_loanFromRow).toList(growable: false),
      ovdpPositions: ovdpRows.map(_ovdpFromRow).toList(growable: false),
      investmentPositions:
          investmentRows.map(_investmentFromRow).toList(growable: false),
      cashFlowEvents:
          cashFlowRows.map(_cashFlowFromRow).toList(growable: false),
    );

    final String checksum = ChecksumHelper.computeForData(data);
    return VlasneBackupEnvelope(
      schemaVersion: kCurrentBackupSchemaVersion,
      exportedAt: timestamp,
      activeDeviceId: activeDeviceId,
      checksum: checksum,
      data: data,
    );
  }

  /// Atomically replaces all user-scoped tables inside a single SQLite
  /// transaction.
  ///
  /// Local cache tables (`fx_rates_cache`, `depo_securities_cache`,
  /// `market_quotes_cache`) and `sync_metadata` are NEVER cleared or modified.
  Future<void> importEnvelopeAtomic(VlasneBackupEnvelope envelope) async {
    final VlasneBackupData data = envelope.data;

    await _db.transaction(() async {
      // Delete children before parents to satisfy PRAGMA foreign_keys = ON.
      await _db.delete(_db.transactions).go();
      await _db.delete(_db.cashFlowEvents).go();
      await _db.delete(_db.deposits).go();
      await _db.delete(_db.loans).go();
      await _db.delete(_db.ovdpPositions).go();
      await _db.delete(_db.investmentPositions).go();
      await _db.delete(_db.accounts).go();
      await _db.delete(_db.userSettings).go();

      // Insert singleton settings.
      await _db.into(_db.userSettings).insert(
            UserSettingsCompanion.insert(
              id: AppDatabase.defaultSettingsId,
              baseCurrency: Value(data.settings.baseCurrency),
              locale: Value(data.settings.locale),
              fxRateSource: Value(data.settings.fxRateSource),
              showWelcomeModal: Value(data.settings.showWelcomeModal),
              updatedAt: data.settings.updatedAt.toUtc(),
            ),
          );

      // Insert parents before children to satisfy foreign keys.
      await _db.batch((Batch batch) {
        if (data.accounts.isNotEmpty) {
          batch.insertAll(
            _db.accounts,
            data.accounts.map(_accountToCompanion).toList(growable: false),
          );
        }
        if (data.deposits.isNotEmpty) {
          batch.insertAll(
            _db.deposits,
            data.deposits.map(_depositToCompanion).toList(growable: false),
          );
        }
        if (data.loans.isNotEmpty) {
          batch.insertAll(
            _db.loans,
            data.loans.map(_loanToCompanion).toList(growable: false),
          );
        }
        if (data.ovdpPositions.isNotEmpty) {
          batch.insertAll(
            _db.ovdpPositions,
            data.ovdpPositions.map(_ovdpToCompanion).toList(growable: false),
          );
        }
        if (data.investmentPositions.isNotEmpty) {
          batch.insertAll(
            _db.investmentPositions,
            data.investmentPositions
                .map(_investmentToCompanion)
                .toList(growable: false),
          );
        }
        if (data.cashFlowEvents.isNotEmpty) {
          batch.insertAll(
            _db.cashFlowEvents,
            data.cashFlowEvents
                .map(_cashFlowToCompanion)
                .toList(growable: false),
          );
        }
        if (data.transactions.isNotEmpty) {
          batch.insertAll(
            _db.transactions,
            data.transactions
                .map(_transactionToCompanion)
                .toList(growable: false),
          );
        }
      });
    });
  }

  /// Reads the singleton `sync_metadata` record, or `null` if not initialized.
  Future<SyncMetadataData?> readSyncMetadata() {
    return (_db.select(_db.syncMetadata)
          ..where((t) => t.id.equals(AppDatabase.defaultSyncMetadataId)))
        .getSingleOrNull();
  }

  /// Returns the persisted local `deviceId`, generating and saving a new UUID
  /// v4 inside `sync_metadata` on first run.
  Future<String> getOrCreateLocalDeviceId() async {
    final SyncMetadataData? existing = await readSyncMetadata();
    if (existing != null && existing.deviceId.trim().isNotEmpty) {
      return existing.deviceId;
    }

    final String newDeviceId = UuidUtils.generateV4();
    await _db.into(_db.syncMetadata).insert(
          SyncMetadataCompanion.insert(
            id: AppDatabase.defaultSyncMetadataId,
            deviceId: newDeviceId,
            sessionStatus: const Value(SyncSessionStatus.unauthenticated),
          ),
          mode: InsertMode.insertOrIgnore,
        );

    final SyncMetadataData ensured = await (_db.select(_db.syncMetadata)
          ..where((t) => t.id.equals(AppDatabase.defaultSyncMetadataId)))
        .getSingle();
    return ensured.deviceId;
  }

  /// Updates the persisted `sync_metadata` row without affecting `deviceId`.
  Future<void> updateSyncMetadata({
    String? activeDeviceId,
    bool clearActiveDeviceId = false,
    String? driveFileId,
    bool clearDriveFileId = false,
    String? lastEtag,
    bool clearLastEtag = false,
    String? lastChecksum,
    bool clearLastChecksum = false,
    DateTime? lastSyncedAt,
    bool clearLastSyncedAt = false,
    SyncSessionStatus? sessionStatus,
  }) async {
    await getOrCreateLocalDeviceId();
    await (_db.update(_db.syncMetadata)
          ..where((t) => t.id.equals(AppDatabase.defaultSyncMetadataId)))
        .write(
      SyncMetadataCompanion(
        activeDeviceId: clearActiveDeviceId
            ? const Value<String?>(null)
            : activeDeviceId == null
                ? const Value<String?>.absent()
                : Value<String?>(activeDeviceId),
        driveFileId: clearDriveFileId
            ? const Value<String?>(null)
            : driveFileId == null
                ? const Value<String?>.absent()
                : Value<String?>(driveFileId),
        lastEtag: clearLastEtag
            ? const Value<String?>(null)
            : lastEtag == null
                ? const Value<String?>.absent()
                : Value<String?>(lastEtag),
        lastChecksum: clearLastChecksum
            ? const Value<String?>(null)
            : lastChecksum == null
                ? const Value<String?>.absent()
                : Value<String?>(lastChecksum),
        lastSyncedAt: clearLastSyncedAt
            ? const Value<DateTime?>(null)
            : lastSyncedAt == null
                ? const Value<DateTime?>.absent()
                : Value<DateTime?>(lastSyncedAt.toUtc()),
        sessionStatus: sessionStatus == null
            ? const Value<SyncSessionStatus>.absent()
            : Value<SyncSessionStatus>(sessionStatus),
      ),
    );
  }

  AccountModel _accountFromRow(Account row) => AccountModel(
        id: row.id,
        name: row.name,
        accountType: row.accountType,
        currencyCode: row.currencyCode,
        balance: row.balance,
        includeInNetWorth: row.includeInNetWorth,
        isArchived: row.isArchived,
        sortOrder: row.sortOrder,
        cardLast4: row.cardLast4,
        creditLimit: row.creditLimit,
        gracePeriodDays: row.gracePeriodDays,
        reminderDaysBefore: row.reminderDaysBefore,
        targetAmount: row.targetAmount,
        bankName: row.bankName,
        createdAt: row.createdAt.toUtc(),
        updatedAt: row.updatedAt.toUtc(),
      );

  AccountsCompanion _accountToCompanion(AccountModel model) =>
      AccountsCompanion.insert(
        id: model.id,
        name: model.name,
        accountType: model.accountType,
        currencyCode: model.currencyCode,
        balance: Value(model.balance),
        includeInNetWorth: Value(model.includeInNetWorth),
        isArchived: Value(model.isArchived),
        sortOrder: Value(model.sortOrder),
        cardLast4: Value(model.cardLast4),
        creditLimit: Value(model.creditLimit),
        gracePeriodDays: Value(model.gracePeriodDays),
        reminderDaysBefore: Value(model.reminderDaysBefore),
        targetAmount: Value(model.targetAmount),
        bankName: Value(model.bankName),
        createdAt: model.createdAt.toUtc(),
        updatedAt: model.updatedAt.toUtc(),
      );

  TransactionModel _transactionFromRow(Transaction row) => TransactionModel(
        id: row.id,
        accountId: row.accountId,
        type: row.type,
        amount: row.amount,
        signedDelta: row.signedDelta,
        currencyCode: row.currencyCode,
        fxRateSnapshot: row.fxRateSnapshot,
        baseCurrencyCode: row.baseCurrencyCode,
        categoryKey: row.categoryKey,
        transferGroupId: row.transferGroupId,
        linkedTransactionId: row.linkedTransactionId,
        counterpartyAccountId: row.counterpartyAccountId,
        feeAmount: row.feeAmount,
        cashFlowEventId: row.cashFlowEventId,
        note: row.note,
        occurredAt: row.occurredAt.toUtc(),
        createdAt: row.createdAt.toUtc(),
        updatedAt: row.updatedAt.toUtc(),
      );

  TransactionsCompanion _transactionToCompanion(TransactionModel model) =>
      TransactionsCompanion.insert(
        id: model.id,
        accountId: model.accountId,
        type: model.type,
        amount: model.amount,
        signedDelta: model.signedDelta,
        currencyCode: model.currencyCode,
        fxRateSnapshot: model.fxRateSnapshot,
        baseCurrencyCode: model.baseCurrencyCode,
        categoryKey: Value(model.categoryKey),
        transferGroupId: Value(model.transferGroupId),
        linkedTransactionId: Value(model.linkedTransactionId),
        counterpartyAccountId: Value(model.counterpartyAccountId),
        feeAmount: Value(model.feeAmount),
        cashFlowEventId: Value(model.cashFlowEventId),
        note: Value(model.note),
        occurredAt: model.occurredAt.toUtc(),
        createdAt: model.createdAt.toUtc(),
        updatedAt: model.updatedAt.toUtc(),
      );

  DepositModel _depositFromRow(Deposit row) => DepositModel(
        id: row.id,
        name: row.name,
        principalAmount: row.principalAmount,
        currencyCode: row.currencyCode,
        annualRate: row.annualRate,
        startDate: row.startDate,
        endDate: row.endDate,
        payoutType: row.payoutType,
        taxMode: row.taxMode,
        taxRate: row.taxRate,
        status: row.status,
        targetAccountId: row.targetAccountId,
        closedAt: row.closedAt,
        includeInNetWorth: row.includeInNetWorth,
        createdAt: row.createdAt.toUtc(),
        updatedAt: row.updatedAt.toUtc(),
      );

  DepositsCompanion _depositToCompanion(DepositModel model) =>
      DepositsCompanion.insert(
        id: model.id,
        name: model.name,
        principalAmount: model.principalAmount,
        currencyCode: model.currencyCode,
        annualRate: model.annualRate,
        startDate: model.startDate,
        endDate: model.endDate,
        payoutType: model.payoutType,
        taxMode: Value(model.taxMode),
        taxRate: Value(model.taxRate),
        status: Value(model.status),
        targetAccountId: Value(model.targetAccountId),
        closedAt: Value(model.closedAt),
        includeInNetWorth: Value(model.includeInNetWorth),
        createdAt: model.createdAt.toUtc(),
        updatedAt: model.updatedAt.toUtc(),
      );

  LoanModel _loanFromRow(Loan row) => LoanModel(
        id: row.id,
        name: row.name,
        initialAmount: row.initialAmount,
        currentDebt: row.currentDebt,
        currencyCode: row.currencyCode,
        startDate: row.startDate,
        estimatedEndDate: row.estimatedEndDate,
        monthlyPayment: row.monthlyPayment,
        paymentDay: row.paymentDay,
        status: row.status,
        includeInNetWorth: row.includeInNetWorth,
        createdAt: row.createdAt.toUtc(),
        updatedAt: row.updatedAt.toUtc(),
      );

  LoansCompanion _loanToCompanion(LoanModel model) => LoansCompanion.insert(
        id: model.id,
        name: model.name,
        initialAmount: model.initialAmount,
        currentDebt: model.currentDebt,
        currencyCode: model.currencyCode,
        startDate: model.startDate,
        estimatedEndDate: Value(model.estimatedEndDate),
        monthlyPayment: Value(model.monthlyPayment),
        paymentDay: Value(model.paymentDay),
        status: Value(model.status),
        includeInNetWorth: Value(model.includeInNetWorth),
        createdAt: model.createdAt.toUtc(),
        updatedAt: model.updatedAt.toUtc(),
      );

  OvdpPositionModel _ovdpFromRow(OvdpPosition row) {
    final List<OvdpCouponItem> schedule = _decodeCoupons(row.couponScheduleJson);
    return OvdpPositionModel(
      id: row.id,
      isin: row.isin,
      title: row.title,
      currencyCode: row.currencyCode,
      nominalPerUnit: row.nominalPerUnit,
      quantity: row.quantity,
      purchasePricePerUnit: row.purchasePricePerUnit,
      purchaseDate: row.purchaseDate,
      couponRate: row.couponRate,
      maturityDate: row.maturityDate,
      couponSchedule: schedule,
      includeInNetWorth: row.includeInNetWorth,
      createdAt: row.createdAt.toUtc(),
      updatedAt: row.updatedAt.toUtc(),
    );
  }

  OvdpPositionsCompanion _ovdpToCompanion(OvdpPositionModel model) =>
      OvdpPositionsCompanion.insert(
        id: model.id,
        isin: model.isin,
        title: model.title,
        currencyCode: model.currencyCode,
        nominalPerUnit: model.nominalPerUnit,
        quantity: model.quantity,
        purchasePricePerUnit: model.purchasePricePerUnit,
        purchaseDate: model.purchaseDate,
        couponRate: model.couponRate,
        maturityDate: model.maturityDate,
        couponScheduleJson: Value(
          jsonEncode(
            model.couponSchedule
                .map((OvdpCouponItem item) => item.toJson())
                .toList(growable: false),
          ),
        ),
        includeInNetWorth: Value(model.includeInNetWorth),
        createdAt: model.createdAt.toUtc(),
        updatedAt: model.updatedAt.toUtc(),
      );

  InvestmentPositionModel _investmentFromRow(InvestmentPosition row) =>
      InvestmentPositionModel(
        id: row.id,
        assetType: row.assetType,
        ticker: row.ticker,
        externalId: row.externalId,
        name: row.name,
        quoteCurrency: row.quoteCurrency,
        quantity: row.quantity,
        averageBuyPrice: row.averageBuyPrice,
        manualCurrentPrice: row.manualCurrentPrice,
        isManualPricing: row.isManualPricing,
        includeInNetWorth: row.includeInNetWorth,
        createdAt: row.createdAt.toUtc(),
        updatedAt: row.updatedAt.toUtc(),
      );

  InvestmentPositionsCompanion _investmentToCompanion(
    InvestmentPositionModel model,
  ) =>
      InvestmentPositionsCompanion.insert(
        id: model.id,
        assetType: model.assetType,
        ticker: model.ticker,
        externalId: Value(model.externalId),
        name: model.name,
        quoteCurrency: model.quoteCurrency,
        quantity: model.quantity,
        averageBuyPrice: Value(model.averageBuyPrice),
        manualCurrentPrice: Value(model.manualCurrentPrice),
        isManualPricing: Value(model.isManualPricing),
        includeInNetWorth: Value(model.includeInNetWorth),
        createdAt: model.createdAt.toUtc(),
        updatedAt: model.updatedAt.toUtc(),
      );

  CashFlowEventModel _cashFlowFromRow(CashFlowEvent row) => CashFlowEventModel(
        id: row.id,
        title: row.title,
        type: row.type,
        amount: row.amount,
        currencyCode: row.currencyCode,
        scheduledDate: row.scheduledDate,
        recurrence: row.recurrence,
        status: row.status,
        sourceType: row.sourceType,
        sourceEntityId: row.sourceEntityId,
        targetAccountId: row.targetAccountId,
        referenceTaxAmount: row.referenceTaxAmount,
        actualAmount: row.actualAmount,
        actualDate: row.actualDate,
        actualAccountId: row.actualAccountId,
        linkedTransactionId: row.linkedTransactionId,
        note: row.note,
        createdAt: row.createdAt.toUtc(),
        updatedAt: row.updatedAt.toUtc(),
      );

  CashFlowEventsCompanion _cashFlowToCompanion(CashFlowEventModel model) =>
      CashFlowEventsCompanion.insert(
        id: model.id,
        title: model.title,
        type: model.type,
        amount: model.amount,
        currencyCode: model.currencyCode,
        scheduledDate: model.scheduledDate,
        recurrence: Value(model.recurrence),
        status: Value(model.status),
        sourceType: Value(model.sourceType),
        sourceEntityId: Value(model.sourceEntityId),
        targetAccountId: Value(model.targetAccountId),
        referenceTaxAmount: Value(model.referenceTaxAmount),
        actualAmount: Value(model.actualAmount),
        actualDate: Value(model.actualDate),
        actualAccountId: Value(model.actualAccountId),
        linkedTransactionId: Value(model.linkedTransactionId),
        note: Value(model.note),
        createdAt: model.createdAt.toUtc(),
        updatedAt: model.updatedAt.toUtc(),
      );

  List<OvdpCouponItem> _decodeCoupons(String rawJson) {
    final String trimmed = rawJson.trim();
    if (trimmed.isEmpty || trimmed == '[]') {
      return const <OvdpCouponItem>[];
    }
    final Object? decoded = jsonDecode(trimmed);
    if (decoded is! List<dynamic>) {
      return const <OvdpCouponItem>[];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(OvdpCouponItem.fromJson)
        .toList(growable: false);
  }
}
