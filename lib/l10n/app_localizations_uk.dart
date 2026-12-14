// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Власне';

  @override
  String get dashboardTitle => 'Дашборд';

  @override
  String get offlineReadOnlyBanner =>
      'Офлайн-режим: лише перегляд. Підключіться до інтернету для внесення змін.';

  @override
  String get sessionHijackedBanner =>
      'Активна сесія перехоплена іншим пристроєм. Поточну сесію відключено.';

  @override
  String get reconnectAction => 'Підключити знову';

  @override
  String get closeAction => 'Закрити';

  @override
  String get saveAction => 'Зберегти';

  @override
  String get cancelAction => 'Скасувати';

  @override
  String get navDashboard => 'Дашборд';

  @override
  String get navAccounts => 'Рахунки';

  @override
  String get navPlanner => 'Планувальник';

  @override
  String get navAssets => 'Активи';

  @override
  String get navSettings => 'Налаштування';

  @override
  String get themeSystem => 'Системна';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeDark => 'Темна';
}
