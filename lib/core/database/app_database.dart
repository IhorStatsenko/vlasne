import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../models/enums.dart';
import 'converters.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// Main Drift database for Vlasne across Android, iOS, and Web (Wasm).
@DriftDatabase(
  tables: [
    Accounts,
    Transactions,
    Deposits,
    Loans,
    OvdpPositions,
    InvestmentPositions,
    CashFlowEvents,
    UserSettings,
    FxRatesCache,
    DepoSecuritiesCache,
    MarketQuotesCache,
    SyncMetadata,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Default row ID for the singleton [UserSettings] record.
  static const String defaultSettingsId = 'default';

  /// Default row ID for the singleton [SyncMetadata] record.
  static const String defaultSyncMetadataId = 'primary';

  /// Opens the platform-appropriate persistent database connection.
  AppDatabase() : super(_openConnection());

  /// Opens the database with an injected [QueryExecutor] (used in tests).
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(userSettings, userSettings.showWelcomeModal);
      }
      if (from < 3) {
        await m.addColumn(accounts, accounts.cardLast4);
        await m.addColumn(accounts, accounts.creditLimit);
        await m.addColumn(accounts, accounts.gracePeriodDays);
        await m.addColumn(accounts, accounts.reminderDaysBefore);
        await m.addColumn(accounts, accounts.targetAmount);
      }
      if (from < 4) {
        await m.addColumn(accounts, accounts.bankName);
      }
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await ensureDefaultUserSettings();
    },
  );

  /// Inserts the default [UserSettings] row (`id = 'default'`) if absent.
  Future<void> ensureDefaultUserSettings() async {
    await into(userSettings).insert(
      UserSettingsCompanion.insert(
        id: defaultSettingsId,
        baseCurrency: const Value(BaseCurrency.uah),
        locale: const Value(AppLocale.uk),
        fxRateSource: const Value(FxRateSource.nbu),
        showWelcomeModal: const Value(true),
        updatedAt: DateTime.now().toUtc(),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'vlasne_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.dart.js'),
      ),
    );
  }
}
