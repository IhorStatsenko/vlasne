import 'package:drift/drift.dart';

import 'converters.dart';

/// User liquid accounts (cash, debit/credit cards, bank accounts, other savings).
@TableIndex(
  name: 'idx_accounts_active_sort',
  columns: {#isArchived, #sortOrder},
)
class Accounts extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get accountType => text().map(const AccountTypeConverter())();

  TextColumn get currencyCode => text()();

  TextColumn get balance =>
      text().withDefault(const Constant('0')).map(const DecimalTextConverter())();

  BoolColumn get includeInNetWorth =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  /// Optional last 4 digits of a card number (for debit/credit cards).
  TextColumn get cardLast4 => text().nullable()();

  /// Optional credit limit stored as exact decimal text (for credit cards).
  TextColumn get creditLimit =>
      text().nullable().map(const NullableDecimalTextConverter())();

  /// Optional grace period length in days (for credit cards).
  IntColumn get gracePeriodDays => integer().nullable()();

  /// Optional days before grace period ends to remind the user (`null` = off).
  IntColumn get reminderDaysBefore => integer().nullable()();

  /// Optional savings goal target amount as exact decimal text (for `other`).
  TextColumn get targetAmount =>
      text().nullable().map(const NullableDecimalTextConverter())();

  /// Optional bank or financial service name (for cards and bank accounts).
  TextColumn get bankName => text().nullable()();

  TextColumn get createdAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Actual financial transactions, balance adjustments, and linked transfers.
@TableIndex(
  name: 'idx_transactions_recent',
  columns: {
    IndexedColumn(#occurredAt, orderBy: OrderingMode.desc),
    IndexedColumn(#createdAt, orderBy: OrderingMode.desc),
  },
)
@TableIndex(
  name: 'idx_transactions_account_date',
  columns: {
    #accountId,
    IndexedColumn(#occurredAt, orderBy: OrderingMode.desc),
  },
)
@TableIndex(
  name: 'idx_transactions_transfer_group',
  columns: {#transferGroupId},
)
class Transactions extends Table {
  TextColumn get id => text()();

  @ReferenceName('transactions')
  TextColumn get accountId =>
      text().references(Accounts, #id, onDelete: KeyAction.restrict)();

  TextColumn get type => text().map(const TransactionTypeConverter())();

  TextColumn get amount => text().map(const DecimalTextConverter())();

  TextColumn get signedDelta => text().map(const DecimalTextConverter())();

  TextColumn get currencyCode => text()();

  TextColumn get fxRateSnapshot =>
      text().map(const DecimalTextConverter())();

  TextColumn get baseCurrencyCode => text()();

  TextColumn get categoryKey => text().nullable()();

  TextColumn get transferGroupId => text().nullable()();

  TextColumn get linkedTransactionId => text().nullable()();

  @ReferenceName('counterpartyTransactions')
  TextColumn get counterpartyAccountId =>
      text().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();

  TextColumn get feeAmount =>
      text().nullable().map(const NullableDecimalTextConverter())();

  TextColumn get cashFlowEventId => text().nullable().references(
    CashFlowEvents,
    #id,
    onDelete: KeyAction.setNull,
  )();

  TextColumn get note => text().nullable()();

  TextColumn get occurredAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get createdAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Bank deposit contracts.
@TableIndex(
  name: 'idx_deposits_status',
  columns: {#status, #endDate},
)
class Deposits extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get principalAmount =>
      text().map(const DecimalTextConverter())();

  TextColumn get currencyCode => text()();

  TextColumn get annualRate => text().map(const DecimalTextConverter())();

  TextColumn get startDate => text()();

  TextColumn get endDate => text()();

  TextColumn get payoutType =>
      text().map(const DepositPayoutTypeConverter())();

  TextColumn get taxMode => text()
      .withDefault(const Constant('bank_tax_agent'))
      .map(const DepositTaxModeConverter())();

  TextColumn get taxRate => text()
      .withDefault(const Constant('23.00'))
      .map(const DecimalTextConverter())();

  TextColumn get status => text()
      .withDefault(const Constant('active'))
      .map(const ContractStatusConverter())();

  TextColumn get targetAccountId =>
      text().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();

  TextColumn get closedAt => text().nullable()();

  BoolColumn get includeInNetWorth =>
      boolean().withDefault(const Constant(true))();

  TextColumn get createdAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Loans and installment liabilities.
@TableIndex(
  name: 'idx_loans_status',
  columns: {#status},
)
class Loans extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get initialAmount => text().map(const DecimalTextConverter())();

  TextColumn get currentDebt => text().map(const DecimalTextConverter())();

  TextColumn get currencyCode => text()();

  TextColumn get startDate => text()();

  TextColumn get estimatedEndDate => text().nullable()();

  TextColumn get monthlyPayment =>
      text().nullable().map(const NullableDecimalTextConverter())();

  IntColumn get paymentDay => integer().nullable()();

  TextColumn get status => text()
      .withDefault(const Constant('active'))
      .map(const ContractStatusConverter())();

  BoolColumn get includeInNetWorth =>
      boolean().withDefault(const Constant(true))();

  TextColumn get createdAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Ukrainian government bond (OVDP) positions.
@TableIndex(
  name: 'idx_ovdp_isin',
  columns: {#isin},
)
@TableIndex(
  name: 'idx_ovdp_maturity',
  columns: {#maturityDate},
)
class OvdpPositions extends Table {
  TextColumn get id => text()();

  TextColumn get isin => text()();

  TextColumn get title => text()();

  TextColumn get currencyCode => text()();

  TextColumn get nominalPerUnit =>
      text().map(const DecimalTextConverter())();

  IntColumn get quantity => integer()();

  TextColumn get purchasePricePerUnit =>
      text().map(const DecimalTextConverter())();

  TextColumn get purchaseDate => text()();

  TextColumn get couponRate => text().map(const DecimalTextConverter())();

  TextColumn get maturityDate => text()();

  TextColumn get couponScheduleJson =>
      text().withDefault(const Constant('[]'))();

  BoolColumn get includeInNetWorth =>
      boolean().withDefault(const Constant(true))();

  TextColumn get createdAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Stock, ETF, and cryptocurrency holdings.
@TableIndex(
  name: 'idx_investments_type_ticker',
  columns: {#assetType, #ticker},
)
class InvestmentPositions extends Table {
  TextColumn get id => text()();

  TextColumn get assetType =>
      text().map(const InvestmentAssetTypeConverter())();

  TextColumn get ticker => text()();

  TextColumn get externalId => text().nullable()();

  TextColumn get name => text()();

  TextColumn get quoteCurrency => text()();

  TextColumn get quantity => text().map(const DecimalTextConverter())();

  TextColumn get averageBuyPrice =>
      text().nullable().map(const NullableDecimalTextConverter())();

  TextColumn get manualCurrentPrice =>
      text().nullable().map(const NullableDecimalTextConverter())();

  BoolColumn get isManualPricing =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get includeInNetWorth =>
      boolean().withDefault(const Constant(true))();

  TextColumn get createdAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Planned and confirmed cash flow events.
@TableIndex(
  name: 'idx_cash_flow_upcoming',
  columns: {
    #status,
    IndexedColumn(#scheduledDate, orderBy: OrderingMode.asc),
  },
)
@TableIndex(
  name: 'idx_cash_flow_source',
  columns: {#sourceType, #sourceEntityId, #status},
)
class CashFlowEvents extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  TextColumn get type => text().map(const CashFlowTypeConverter())();

  TextColumn get amount => text().map(const DecimalTextConverter())();

  TextColumn get currencyCode => text()();

  TextColumn get scheduledDate => text()();

  TextColumn get recurrence => text()
      .withDefault(const Constant('once'))
      .map(const CashFlowRecurrenceConverter())();

  TextColumn get status => text()
      .withDefault(const Constant('planned'))
      .map(const CashFlowStatusConverter())();

  TextColumn get sourceType => text()
      .withDefault(const Constant('manual'))
      .map(const CashFlowSourceTypeConverter())();

  TextColumn get sourceEntityId => text().nullable()();

  @ReferenceName('targetCashFlowEvents')
  TextColumn get targetAccountId =>
      text().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();

  TextColumn get referenceTaxAmount =>
      text().nullable().map(const NullableDecimalTextConverter())();

  TextColumn get actualAmount =>
      text().nullable().map(const NullableDecimalTextConverter())();

  TextColumn get actualDate => text().nullable()();

  @ReferenceName('actualCashFlowEvents')
  TextColumn get actualAccountId =>
      text().nullable().references(Accounts, #id, onDelete: KeyAction.setNull)();

  TextColumn get linkedTransactionId => text().nullable()();

  TextColumn get note => text().nullable()();

  TextColumn get createdAt =>
      text().map(const UtcDateTimeTextConverter())();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Singleton user preferences persisted locally and synced in backups.
class UserSettings extends Table {
  TextColumn get id => text()();

  TextColumn get baseCurrency => text()
      .withDefault(const Constant('UAH'))
      .map(const BaseCurrencyConverter())();

  TextColumn get locale => text()
      .withDefault(const Constant('uk'))
      .map(const AppLocaleConverter())();

  TextColumn get fxRateSource => text()
      .withDefault(const Constant('nbu'))
      .map(const FxRateSourceConverter())();

  BoolColumn get showWelcomeModal =>
      boolean().withDefault(const Constant(true))();

  TextColumn get updatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local-only cache for FX rates (excluded from JSON backups).
@TableIndex(
  name: 'idx_fx_rates_source',
  columns: {#source, #baseCurrency, #quoteCurrency},
)
class FxRatesCache extends Table {
  TextColumn get id => text()();

  TextColumn get source => text().map(const FxRateSourceConverter())();

  TextColumn get baseCurrency => text()();

  TextColumn get quoteCurrency => text()();

  TextColumn get officialRate =>
      text().nullable().map(const NullableDecimalTextConverter())();

  TextColumn get buyRate =>
      text().nullable().map(const NullableDecimalTextConverter())();

  TextColumn get sellRate =>
      text().nullable().map(const NullableDecimalTextConverter())();

  TextColumn get lastUpdatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local-only cache for NBU `depo_securities` OVDP reference data.
@TableIndex(
  name: 'idx_depo_suffix_6',
  columns: {#isinSuffix6},
)
@TableIndex(
  name: 'idx_depo_suffix_4',
  columns: {#isinSuffix4},
)
class DepoSecuritiesCache extends Table {
  TextColumn get isin => text()();

  TextColumn get isinSuffix6 => text().named('isin_suffix_6')();

  TextColumn get isinSuffix4 => text().named('isin_suffix_4')();

  TextColumn get issuerName => text()();

  TextColumn get currencyCode => text()();

  TextColumn get nominal => text().map(const DecimalTextConverter())();

  TextColumn get couponRate => text().map(const DecimalTextConverter())();

  TextColumn get maturityDate => text()();

  TextColumn get couponsJson => text().withDefault(const Constant('[]'))();

  TextColumn get lastUpdatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {isin};
}

/// Local-only cache for public stock/ETF/crypto market quotes.
class MarketQuotesCache extends Table {
  TextColumn get symbolKey => text()();

  TextColumn get assetType =>
      text().map(const InvestmentAssetTypeConverter())();

  TextColumn get ticker => text()();

  TextColumn get quoteCurrency => text()();

  TextColumn get price => text().map(const DecimalTextConverter())();

  TextColumn get provider => text()();

  TextColumn get lastUpdatedAt =>
      text().map(const UtcDateTimeTextConverter())();

  @override
  Set<Column<Object>> get primaryKey => {symbolKey};
}

/// Local-only synchronization metadata for single-device Drive locking.
class SyncMetadata extends Table {
  TextColumn get id => text()();

  TextColumn get deviceId => text()();

  TextColumn get activeDeviceId => text().nullable()();

  TextColumn get driveFileId => text().nullable()();

  TextColumn get lastEtag => text().nullable()();

  TextColumn get lastChecksum => text().nullable()();

  TextColumn get lastSyncedAt =>
      text().nullable().map(const NullableUtcDateTimeTextConverter())();

  TextColumn get sessionStatus => text()
      .withDefault(const Constant('unauthenticated'))
      .map(const SyncSessionStatusConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
