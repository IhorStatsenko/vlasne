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

  @override
  String get sessionHijackedBanner =>
      'Active session was taken over by another device. This session is disconnected.';

  @override
  String get reconnectAction => 'Reconnect';

  @override
  String get closeAction => 'Close';

  @override
  String get saveAction => 'Save';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navAccounts => 'Accounts';

  @override
  String get navPlanner => 'Planner';

  @override
  String get navAssets => 'Assets';

  @override
  String get navSettings => 'Settings';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';
}
