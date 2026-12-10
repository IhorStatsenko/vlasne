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
}
