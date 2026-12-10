// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Vlasne';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get offlineReadOnlyBanner =>
      'Offline mode: read-only access. Connect to the internet to make changes.';
}
