import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('uk'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Vlasne'**
  String get appTitle;

  /// Title of the main Net Worth dashboard
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// Banner shown when the device is offline and editing is disabled
  ///
  /// In en, this message translates to:
  /// **'Offline mode: read-only access. Connect to the internet to make changes.'**
  String get offlineReadOnlyBanner;

  /// Banner shown when another device takes over the single active Drive session
  ///
  /// In en, this message translates to:
  /// **'Active session was taken over by another device. This session is disconnected.'**
  String get sessionHijackedBanner;

  /// Button label to re-establish the active sync session
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get reconnectAction;

  /// Button tooltip or label to close a dialog or sheet
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeAction;

  /// Primary form save button label
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveAction;

  /// Secondary form cancel button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// Navigation label for the Dashboard tab
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// Navigation label for the Accounts tab
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get navAccounts;

  /// Navigation label for the Cash Flow Planner tab
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get navPlanner;

  /// Navigation label for the Assets tab
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get navAssets;

  /// Navigation label for the Settings tab
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// Option label for system default theme mode
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// Option label for light theme mode
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Option label for dark theme mode
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Title of the quick action selector modal
  ///
  /// In en, this message translates to:
  /// **'Quick Action'**
  String get quickActionTitle;

  /// Button label to add an income, expense, or balance adjustment operation
  ///
  /// In en, this message translates to:
  /// **'Add Operation'**
  String get addOperationAction;

  /// Button label to create a transfer between accounts
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferAction;

  /// Button label to create a new liquid account
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get addAccountAction;

  /// Link label to view all items in a section
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAllAction;

  /// Tooltip or button label to refresh data
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refreshAction;

  /// Tooltip for the theme switcher button
  ///
  /// In en, this message translates to:
  /// **'Toggle color theme'**
  String get toggleThemeTooltip;

  /// Placeholder text for sections not yet implemented
  ///
  /// In en, this message translates to:
  /// **'This section will be implemented in upcoming modules.'**
  String get comingSoonPlaceholder;

  /// Title of the Net Worth hero card
  ///
  /// In en, this message translates to:
  /// **'Net Worth'**
  String get netWorthTitle;

  /// Subtitle under the Net Worth dashboard header
  ///
  /// In en, this message translates to:
  /// **'Consolidated wealth and cash flow across UAH, USD, and EUR.'**
  String get netWorthSubtitle;

  /// Badge showing how many assets are included when a filter is active
  ///
  /// In en, this message translates to:
  /// **'Filter: {included} of {total} assets included'**
  String netWorthFilterIndicator(int included, int total);

  /// Badge showing all assets are included in Net Worth
  ///
  /// In en, this message translates to:
  /// **'Included: {total} of {total} assets'**
  String netWorthAllIncluded(int total);

  /// Button label to open the Net Worth inclusion filter modal
  ///
  /// In en, this message translates to:
  /// **'Filter assets'**
  String get filterAssetsAction;

  /// Title of the asset inclusion filter modal
  ///
  /// In en, this message translates to:
  /// **'Net Worth Composition'**
  String get filterAssetsModalTitle;

  /// Helper text inside the asset inclusion filter modal
  ///
  /// In en, this message translates to:
  /// **'Select categories included in your total Net Worth.'**
  String get filterAssetsModalHint;

  /// Title of the capital breakdown card
  ///
  /// In en, this message translates to:
  /// **'Capital Structure'**
  String get capitalStructureTitle;

  /// Count of capital categories displayed in the card header
  ///
  /// In en, this message translates to:
  /// **'{count} categories'**
  String categoriesCountLabel(int count);

  /// Capital category name for liquid accounts
  ///
  /// In en, this message translates to:
  /// **'Liquid Accounts'**
  String get categoryLiquidAccounts;

  /// Capital category name for bank deposits
  ///
  /// In en, this message translates to:
  /// **'Deposits'**
  String get categoryDeposits;

  /// Capital category name for Ukrainian government bonds
  ///
  /// In en, this message translates to:
  /// **'OVDP'**
  String get categoryOvdp;

  /// Capital category name for stocks and ETFs
  ///
  /// In en, this message translates to:
  /// **'Stocks & ETFs'**
  String get categoryStocks;

  /// Capital category name for cryptocurrency
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get categoryCrypto;

  /// Capital category name for loans and liabilities
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get categoryLoans;

  /// Title of the Upcoming Cash Flow dashboard card
  ///
  /// In en, this message translates to:
  /// **'Upcoming Cash Flow'**
  String get upcomingCashFlowTitle;

  /// Badge label for cash flow events awaiting user confirmation
  ///
  /// In en, this message translates to:
  /// **'Pending confirmation'**
  String get pendingConfirmationBadge;

  /// Badge label for scheduled future cash flow events
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get plannedStatusBadge;

  /// Button label to confirm a pending cash flow item
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmAction;

  /// Title of the Recent Operations dashboard card
  ///
  /// In en, this message translates to:
  /// **'Recent Operations'**
  String get recentOperationsTitle;

  /// Title of the Currency Rates card
  ///
  /// In en, this message translates to:
  /// **'Currency Rates'**
  String get currencyRatesTitle;

  /// National Bank of Ukraine exchange rate source
  ///
  /// In en, this message translates to:
  /// **'NBU'**
  String get fxSourceNbu;

  /// Monobank exchange rate source
  ///
  /// In en, this message translates to:
  /// **'Monobank'**
  String get fxSourceMonobank;

  /// PrivatBank exchange rate source
  ///
  /// In en, this message translates to:
  /// **'PrivatBank'**
  String get fxSourcePrivatbank;

  /// Label for official NBU exchange rate
  ///
  /// In en, this message translates to:
  /// **'Official'**
  String get fxOfficialLabel;

  /// Label for bank buy/sell exchange rate pair
  ///
  /// In en, this message translates to:
  /// **'Buy / Sell'**
  String get fxBuySellLabel;

  /// Timestamp label for when FX rates were last refreshed
  ///
  /// In en, this message translates to:
  /// **'Updated: {time}'**
  String fxLastUpdated(String time);

  /// Title of the Accounts screen
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accountsTitle;

  /// Subtitle on the Accounts screen
  ///
  /// In en, this message translates to:
  /// **'Liquid balances across cards, bank accounts, cash, and envelopes.'**
  String get accountsSubtitle;

  /// Label for total balance of accounts included in Net Worth
  ///
  /// In en, this message translates to:
  /// **'Total included'**
  String get totalIncludedLabel;

  /// Account type label for cash
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get accountTypeCash;

  /// Account type label for payment card
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get accountTypeCard;

  /// Account type label for bank account
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get accountTypeBankAccount;

  /// Account type label for savings envelope
  ///
  /// In en, this message translates to:
  /// **'Envelope'**
  String get accountTypeEnvelope;

  /// Badge indicating an account is included in Net Worth
  ///
  /// In en, this message translates to:
  /// **'Include in Net Worth'**
  String get includeInNetWorthBadge;

  /// Badge indicating an account is excluded from Net Worth
  ///
  /// In en, this message translates to:
  /// **'Excluded'**
  String get excludedFromNetWorthBadge;

  /// Collapsible header for archived accounts
  ///
  /// In en, this message translates to:
  /// **'Archived accounts ({count})'**
  String archivedAccountsHeader(int count);

  /// Empty state text when there are no active accounts
  ///
  /// In en, this message translates to:
  /// **'No active accounts yet. Add your first account.'**
  String get noActiveAccounts;

  /// Tooltip for back button on account details screen
  ///
  /// In en, this message translates to:
  /// **'Back to Accounts'**
  String get backToAccountsTooltip;

  /// Label above the account balance on account details screen
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get currentBalanceLabel;

  /// Button label to adjust an account balance
  ///
  /// In en, this message translates to:
  /// **'Adjust Balance'**
  String get adjustBalanceAction;

  /// Button label to edit an account
  ///
  /// In en, this message translates to:
  /// **'Edit Account'**
  String get editAccountAction;

  /// Action label to archive an account
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archiveAccountAction;

  /// Action label to restore an archived account
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get unarchiveAccountAction;

  /// Warning dialog title when archiving an account with non-zero balance
  ///
  /// In en, this message translates to:
  /// **'Archive account with non-zero balance?'**
  String get archiveNonZeroWarningTitle;

  /// Warning dialog body when archiving an account with non-zero balance
  ///
  /// In en, this message translates to:
  /// **'Account \"{name}\" still has a balance of {balance}. Archiving it will hide it from active accounts and exclude it from Net Worth.'**
  String archiveNonZeroWarningBody(String name, String balance);

  /// Confirm button label in archive warning dialog
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archiveConfirmAction;

  /// Title of the transactions list on Account Details screen
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactionsSectionTitle;

  /// Empty state text when an account has no transactions
  ///
  /// In en, this message translates to:
  /// **'No transactions on this account yet.'**
  String get noTransactionsYet;

  /// Transaction label for income
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get txTypeIncome;

  /// Transaction label for expense
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get txTypeExpense;

  /// Transaction label for balance adjustment
  ///
  /// In en, this message translates to:
  /// **'Balance Adjustment'**
  String get txTypeBalanceAdjustment;

  /// Transaction title for outgoing transfer
  ///
  /// In en, this message translates to:
  /// **'Transfer to {account}'**
  String txTypeTransferTo(String account);

  /// Transaction title for incoming transfer
  ///
  /// In en, this message translates to:
  /// **'Transfer from {account}'**
  String txTypeTransferFrom(String account);

  /// Subtitle label for a linked multicurrency transfer
  ///
  /// In en, this message translates to:
  /// **'Paired Transfer'**
  String get pairedTransferSubtitle;

  /// Label showing transfer fee
  ///
  /// In en, this message translates to:
  /// **'Fee: {amount}'**
  String feeLabel(String amount);

  /// Form field label for account name
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountNameLabel;

  /// Form field label for account type
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get accountTypeLabel;

  /// Form field label for currency
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyLabel;

  /// Form field label for account balance
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get initialBalanceLabel;

  /// Switch label for includeInNetWorth
  ///
  /// In en, this message translates to:
  /// **'Include in Net Worth'**
  String get includeInNetWorthToggle;

  /// Selector label for operation mode
  ///
  /// In en, this message translates to:
  /// **'Operation type'**
  String get operationModeLabel;

  /// Form field label for monetary amount
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// Form field label for target balance in balance adjustment
  ///
  /// In en, this message translates to:
  /// **'Actual new balance'**
  String get newBalanceLabel;

  /// Preview label showing computed balance delta
  ///
  /// In en, this message translates to:
  /// **'Adjustment delta'**
  String get deltaPreviewLabel;

  /// Form field label for transaction category
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// Form field label for transaction note
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// Dropdown label for transfer source account
  ///
  /// In en, this message translates to:
  /// **'Source account'**
  String get sourceAccountLabel;

  /// Dropdown label for transfer destination account
  ///
  /// In en, this message translates to:
  /// **'Destination account'**
  String get destinationAccountLabel;

  /// Input label for transfer debit amount
  ///
  /// In en, this message translates to:
  /// **'Debit amount'**
  String get debitAmountLabel;

  /// Input label for transfer credit amount
  ///
  /// In en, this message translates to:
  /// **'Credit amount'**
  String get creditAmountLabel;

  /// Label inside the effective exchange rate pill
  ///
  /// In en, this message translates to:
  /// **'Effective exchange rate'**
  String get effectiveExchangeRateLabel;

  /// Input label for optional transfer fee
  ///
  /// In en, this message translates to:
  /// **'Fee (optional)'**
  String get optionalFeeLabel;

  /// Title of the multicurrency transfer modal
  ///
  /// In en, this message translates to:
  /// **'Multicurrency Transfer'**
  String get multicurrencyTransferTitle;

  /// Subtitle of the multicurrency transfer modal
  ///
  /// In en, this message translates to:
  /// **'Move funds between accounts in different currencies.'**
  String get multicurrencyTransferSubtitle;

  /// Validation message when a required text input is empty
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequiredField;

  /// Validation message when numeric input cannot be parsed
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get validationInvalidNumber;

  /// Validation message when amount must be strictly positive
  ///
  /// In en, this message translates to:
  /// **'Amount must be greater than zero'**
  String get validationPositiveAmount;

  /// Validation message when fee is negative
  ///
  /// In en, this message translates to:
  /// **'Fee cannot be negative'**
  String get validationNonNegativeFee;

  /// Validation message when source and destination accounts match
  ///
  /// In en, this message translates to:
  /// **'Source and destination accounts must be different'**
  String get validationDifferentAccounts;

  /// Validation message when adjusted balance equals current balance
  ///
  /// In en, this message translates to:
  /// **'New balance matches current balance'**
  String get validationSameAdjustment;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
