import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../models/enums.dart';
import '../models/user_settings_model.dart';
import 'database_provider.dart';

/// Reactive stream notifier backed by the singleton `user_settings` row.
class UserSettingsNotifier extends StreamNotifier<UserSettingsModel> {
  @override
  Stream<UserSettingsModel> build() {
    final db = ref.watch(appDatabaseProvider);
    final query = db.select(db.userSettings)
      ..where((t) => t.id.equals(AppDatabase.defaultSettingsId));

    return query.watchSingleOrNull().map((row) {
      if (row == null) {
        return UserSettingsModel(updatedAt: DateTime.now().toUtc());
      }
      return UserSettingsModel(
        baseCurrency: row.baseCurrency,
        locale: row.locale,
        fxRateSource: row.fxRateSource,
        showWelcomeModal: row.showWelcomeModal,
        updatedAt: row.updatedAt,
      );
    });
  }

  /// Persists an updated [baseCurrency] into `user_settings`.
  Future<void> updateBaseCurrency(BaseCurrency baseCurrency) {
    return updateSettings(baseCurrency: baseCurrency);
  }

  /// Persists an updated [locale] into `user_settings`.
  Future<void> updateLocale(AppLocale locale) {
    return updateSettings(locale: locale);
  }

  /// Persists an updated [fxRateSource] into `user_settings`.
  Future<void> updateFxRateSource(FxRateSource fxRateSource) {
    return updateSettings(fxRateSource: fxRateSource);
  }

  /// Persists an updated [showWelcomeModal] preference into `user_settings`.
  Future<void> updateShowWelcomeModal(bool showWelcomeModal) {
    return updateSettings(showWelcomeModal: showWelcomeModal);
  }

  /// Persists any non-null user preference fields atomically.
  Future<void> updateSettings({
    BaseCurrency? baseCurrency,
    AppLocale? locale,
    FxRateSource? fxRateSource,
    bool? showWelcomeModal,
  }) async {
    final db = ref.read(appDatabaseProvider);
    await db.ensureDefaultUserSettings();

    await (db.update(
      db.userSettings,
    )..where((t) => t.id.equals(AppDatabase.defaultSettingsId))).write(
      UserSettingsCompanion(
        baseCurrency: baseCurrency == null
            ? const Value.absent()
            : Value(baseCurrency),
        locale: locale == null ? const Value.absent() : Value(locale),
        fxRateSource: fxRateSource == null
            ? const Value.absent()
            : Value(fxRateSource),
        showWelcomeModal: showWelcomeModal == null
            ? const Value.absent()
            : Value(showWelcomeModal),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}

/// Provides reactive access and updates for persisted [UserSettingsModel].
final userSettingsProvider =
    StreamNotifierProvider<UserSettingsNotifier, UserSettingsModel>(
      UserSettingsNotifier.new,
    );

/// Provides the currently active [AppLocale] derived from [userSettingsProvider].
final appLocaleProvider = Provider<AppLocale>((ref) {
  return ref.watch(userSettingsProvider).value?.locale ?? AppLocale.uk;
});

/// Provides the currently selected [BaseCurrency] derived from
/// [userSettingsProvider].
final baseCurrencyProvider = Provider<BaseCurrency>((ref) {
  return ref.watch(userSettingsProvider).value?.baseCurrency ??
      BaseCurrency.uah;
});

/// Provides the currently selected [FxRateSource] derived from
/// [userSettingsProvider].
final fxRateSourceProvider = Provider<FxRateSource>((ref) {
  return ref.watch(userSettingsProvider).value?.fxRateSource ??
      FxRateSource.nbu;
});

/// Provides whether the Welcome modal should be shown on startup.
final showWelcomeModalProvider = Provider<bool>((ref) {
  return ref.watch(userSettingsProvider).value?.showWelcomeModal ?? true;
});
