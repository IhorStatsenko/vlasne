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

  /// Title of the main Net Worth overview dashboard
  ///
  /// In en, this message translates to:
  /// **'Overview'**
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

  /// Navigation label for the Overview tab
  ///
  /// In en, this message translates to:
  /// **'Overview'**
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

  /// Compact button label to add a new account on narrow screens
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addShortAction;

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
  /// **'Consolidated capital and cash flow'**
  String get netWorthSubtitle;

  /// Badge showing how many assets are included when a filter is active
  ///
  /// In en, this message translates to:
  /// **'Included: {included} of {total} assets'**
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
  /// **'{count, plural, =1{{count} category} other{{count} categories}}'**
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

  /// Subtle badge shown when FX rates are served from fresh local cache
  ///
  /// In en, this message translates to:
  /// **'Cached'**
  String get fxCacheBadge;

  /// Subtle badge shown when FX rates fell back to cached values after a fetch error
  ///
  /// In en, this message translates to:
  /// **'Cached (refresh failed)'**
  String get fxFallbackBadge;

  /// Error message shown in the currency rates card when no cached or live quotes are available
  ///
  /// In en, this message translates to:
  /// **'Could not load exchange rates.'**
  String get fxErrorLoadFailed;

  /// Button label to retry fetching exchange rates
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get fxRetryAction;

  /// Placeholder message displayed while initial FX rates are loading
  ///
  /// In en, this message translates to:
  /// **'Loading rates…'**
  String get fxLoadingRates;

  /// Title of the Accounts screen
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accountsTitle;

  /// Subtitle on the Accounts screen including total in Net Worth
  ///
  /// In en, this message translates to:
  /// **'Liquid balances: cash, cards, accounts, and other savings. Total in Net Worth: {amount} {currency}'**
  String accountsSubtitle(String amount, String currency);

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

  /// Account type label for debit card
  ///
  /// In en, this message translates to:
  /// **'Debit Card'**
  String get accountTypeDebitCard;

  /// Account type label for credit card
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get accountTypeCreditCard;

  /// Account type label for bank account
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get accountTypeBankAccount;

  /// Account type label for other savings account
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get accountTypeOther;

  /// Comma-separated suggested names for cash accounts
  ///
  /// In en, this message translates to:
  /// **'Wallet,Cash,Stash,Safe'**
  String get accountNameSuggestionsCash;

  /// Comma-separated suggested names for debit card accounts
  ///
  /// In en, this message translates to:
  /// **'Salary,Main,Spending,Currency,Black,White'**
  String get accountNameSuggestionsDebitCard;

  /// Comma-separated suggested names for credit card accounts
  ///
  /// In en, this message translates to:
  /// **'Credit Card,Backup,Shopping,Installment'**
  String get accountNameSuggestionsCreditCard;

  /// Comma-separated suggested names for bank accounts
  ///
  /// In en, this message translates to:
  /// **'Checking,Sole Proprietor,Currency,Savings,Deposit'**
  String get accountNameSuggestionsBankAccount;

  /// Comma-separated suggested names for other accounts
  ///
  /// In en, this message translates to:
  /// **'Travel Envelope,Drone Jar,Gift,Emergency Fund,Car'**
  String get accountNameSuggestionsOther;

  /// Form field label for optional bank or financial service name
  ///
  /// In en, this message translates to:
  /// **'Bank / Service'**
  String get bankServiceLabel;

  /// Form field label for optional card number input
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get cardNumberLabel;

  /// Placeholder hint for card number input
  ///
  /// In en, this message translates to:
  /// **'Last 4 digits'**
  String get cardNumberHint;

  /// Form field label for optional credit card limit
  ///
  /// In en, this message translates to:
  /// **'Credit limit'**
  String get creditLimitLabel;

  /// Form field label for credit card grace period in days
  ///
  /// In en, this message translates to:
  /// **'Grace period (days)'**
  String get gracePeriodDaysLabel;

  /// Text before the days input for credit card grace period reminder
  ///
  /// In en, this message translates to:
  /// **'Remind'**
  String get reminderDaysBeforePrefix;

  /// Text after the days input for credit card grace period reminder
  ///
  /// In en, this message translates to:
  /// **'days before grace period ends'**
  String get reminderDaysBeforeSuffix;

  /// Form field label for optional savings target amount
  ///
  /// In en, this message translates to:
  /// **'Target amount'**
  String get targetAmountLabel;

  /// Credit card info line when balance is non-negative
  ///
  /// In en, this message translates to:
  /// **'Credit limit {limit} {currency} · Grace period {days} d.'**
  String creditCardInfoPositive(String limit, String currency, int days);

  /// Credit card info line when no grace period days are configured
  ///
  /// In en, this message translates to:
  /// **'Credit limit {limit} {currency}'**
  String creditCardInfoLimitOnly(String limit, String currency);

  /// Credit card info line when balance is negative showing grace period end date
  ///
  /// In en, this message translates to:
  /// **'Credit limit {limit} {currency} · Grace period until {date}'**
  String creditCardInfoGraceUntil(String limit, String currency, String date);

  /// Compact grace period end date line shown below the credit utilization progress bar
  ///
  /// In en, this message translates to:
  /// **'Grace period until {date}'**
  String creditCardGraceUntilOnly(String date);

  /// Inline label inside credit card limit utilization progress bar
  ///
  /// In en, this message translates to:
  /// **'Credit limit {used} / {limit} · {pct}%'**
  String creditLimitProgressLabel(String used, String limit, String pct);

  /// Inline label inside savings goal progress bar for Other accounts
  ///
  /// In en, this message translates to:
  /// **'Target amount {balance} / {target} · {pct}%'**
  String targetAmountProgressLabel(String balance, String target, String pct);

  /// Tooltip displayed on account list cards outside badge, bell, and drag handle
  ///
  /// In en, this message translates to:
  /// **'Click to open'**
  String get accountCardTooltip;

  /// Tooltip displayed on the account card drag handle icon
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get accountDragHandleTooltip;

  /// Section header for cash accounts group
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get accountsGroupCash;

  /// Section header for debit card accounts group
  ///
  /// In en, this message translates to:
  /// **'Debit Cards'**
  String get accountsGroupDebitCards;

  /// Section header for credit card accounts group
  ///
  /// In en, this message translates to:
  /// **'Credit Cards'**
  String get accountsGroupCreditCards;

  /// Section header for bank accounts group
  ///
  /// In en, this message translates to:
  /// **'Bank Accounts'**
  String get accountsGroupBankAccounts;

  /// Section header for other savings accounts group
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get accountsGroupOther;

  /// Tooltip for credit card reminder bell icon
  ///
  /// In en, this message translates to:
  /// **'Remind {days} days before grace period ends'**
  String creditCardReminderTooltip(int days);

  /// Badge indicating an account Net Worth inclusion status
  ///
  /// In en, this message translates to:
  /// **'In Net Worth'**
  String get includeInNetWorthBadge;

  /// Tooltip shown when an account is included in Net Worth
  ///
  /// In en, this message translates to:
  /// **'Included in Net Worth'**
  String get includeInNetWorthTooltip;

  /// Tooltip shown when an account is excluded from Net Worth
  ///
  /// In en, this message translates to:
  /// **'Excluded from Net Worth'**
  String get excludedFromNetWorthTooltip;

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

  /// Validation message when a non-credit account balance would go below zero
  ///
  /// In en, this message translates to:
  /// **'Balance for this account cannot be negative'**
  String get validationBalanceNonNegative;

  /// Validation message when a credit card balance would drop below negative credit limit
  ///
  /// In en, this message translates to:
  /// **'Credit limit exceeded ({limit} {currency})'**
  String validationCreditLimitExceeded(String limit, String currency);

  /// Validation message when card number input has fewer than 4 digits
  ///
  /// In en, this message translates to:
  /// **'Enter at least 4 digits'**
  String get validationCardNumberMinDigits;

  /// Validation message when an optional monetary limit/target is negative
  ///
  /// In en, this message translates to:
  /// **'Value cannot be negative'**
  String get validationNonNegativeNumber;

  /// Validation message when an integer field must be positive
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number greater than zero'**
  String get validationPositiveInteger;

  /// Title of the temporary Google Drive debug card on DashboardScreen
  ///
  /// In en, this message translates to:
  /// **'Google Drive Sync Test (03_01)'**
  String get driveDebugTitle;

  /// Subtitle of the temporary Google Drive debug card
  ///
  /// In en, this message translates to:
  /// **'Temporary dev hook for appDataFolder'**
  String get driveDebugSubtitle;

  /// Button label to sign in with Google and authorize Drive appDataFolder
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get driveAuthSignInAction;

  /// Button label to sign out from Google
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get driveAuthSignOutAction;

  /// Label for current Google authentication status
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get driveStatusLabel;

  /// Status text when the user is not signed in to Google
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get driveStatusUnauthenticated;

  /// Status text while Google sign-in or token refresh is in progress
  ///
  /// In en, this message translates to:
  /// **'Authorizing...'**
  String get driveStatusLoading;

  /// Status text when Google Drive access is authorized
  ///
  /// In en, this message translates to:
  /// **'Authenticated'**
  String get driveStatusAuthenticated;

  /// Status text when Google authentication fails
  ///
  /// In en, this message translates to:
  /// **'Auth error'**
  String get driveStatusError;

  /// Label for the signed-in Google account email
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get driveAccountLabel;

  /// Fallback account text when only OAuth access token is active without profile email
  ///
  /// In en, this message translates to:
  /// **'Connected (access token active)'**
  String get driveAccountTokenOnly;

  /// Placeholder text when no Google account or metadata value is available
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get driveAccountNone;

  /// Button label to find and read vlasne_backup_v1.json from Drive appDataFolder
  ///
  /// In en, this message translates to:
  /// **'Find / Read File'**
  String get driveFindReadAction;

  /// Button label to create or update test JSON in Drive appDataFolder
  ///
  /// In en, this message translates to:
  /// **'Write Test JSON'**
  String get driveWriteTestAction;

  /// Label for Google Drive fileId
  ///
  /// In en, this message translates to:
  /// **'File ID'**
  String get driveFileIdLabel;

  /// Label for HTTP ETag header of the Drive file
  ///
  /// In en, this message translates to:
  /// **'ETag'**
  String get driveEtagLabel;

  /// Label for the latest Drive debug card action status
  ///
  /// In en, this message translates to:
  /// **'Last action'**
  String get driveLastActionLabel;

  /// Label above the raw JSON preview from Google Drive
  ///
  /// In en, this message translates to:
  /// **'JSON preview'**
  String get driveJsonPreviewLabel;

  /// Status message when vlasne_backup_v1.json does not yet exist in appDataFolder
  ///
  /// In en, this message translates to:
  /// **'File vlasne_backup_v1.json not found in appDataFolder.'**
  String get driveActionFileNotFound;

  /// Status message after reading vlasne_backup_v1.json
  ///
  /// In en, this message translates to:
  /// **'File read successfully.'**
  String get driveActionReadSuccess;

  /// Status message after creating vlasne_backup_v1.json
  ///
  /// In en, this message translates to:
  /// **'Test JSON created in appDataFolder.'**
  String get driveActionCreateSuccess;

  /// Status message after updating vlasne_backup_v1.json with ETag
  ///
  /// In en, this message translates to:
  /// **'Test JSON updated with If-Match ETag.'**
  String get driveActionUpdateSuccess;

  /// Error message shown in the Drive debug card
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String driveActionError(String message);

  /// Hint displayed on Flutter Web when GOOGLE_WEB_CLIENT_ID is empty
  ///
  /// In en, this message translates to:
  /// **'Pass GOOGLE_WEB_CLIENT_ID via --dart-define on Web.'**
  String get driveWebClientIdMissingHint;

  /// Title of the sync and backup controls card on DashboardScreen
  ///
  /// In en, this message translates to:
  /// **'Sync & Backup'**
  String get syncSectionTitle;

  /// Subtitle of the sync and backup controls card
  ///
  /// In en, this message translates to:
  /// **'Google Drive (single active device) and manual JSON backup'**
  String get syncSectionSubtitle;

  /// Label for current sync engine status
  ///
  /// In en, this message translates to:
  /// **'Sync status'**
  String get syncStatusLabel;

  /// Sync status when idle
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get syncStatusIdle;

  /// Sync status while syncing
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncStatusSyncing;

  /// Sync status when synced
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncStatusSynced;

  /// Sync status when offline in read-only mode
  ///
  /// In en, this message translates to:
  /// **'Offline (read-only)'**
  String get syncStatusOfflineReadOnly;

  /// Sync status when another device owns the Drive session
  ///
  /// In en, this message translates to:
  /// **'Session on another device'**
  String get syncStatusHijacked;

  /// Sync status when remote backup schema version is newer than supported
  ///
  /// In en, this message translates to:
  /// **'App update required'**
  String get syncStatusNeedsAppUpdate;

  /// Sync status when last sync failed
  ///
  /// In en, this message translates to:
  /// **'Sync error'**
  String get syncStatusError;

  /// Label for local installation device UUID
  ///
  /// In en, this message translates to:
  /// **'Device ID'**
  String get syncDeviceIdLabel;

  /// Label for remote active device UUID
  ///
  /// In en, this message translates to:
  /// **'Active device'**
  String get syncActiveDeviceIdLabel;

  /// Label for last successful synchronization timestamp
  ///
  /// In en, this message translates to:
  /// **'Last synced'**
  String get syncLastSyncedLabel;

  /// Displayed when no sync has succeeded yet
  ///
  /// In en, this message translates to:
  /// **'Never synced'**
  String get syncNeverSynced;

  /// Button label to trigger Drive sync
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNowAction;

  /// Button label to fetch remote snapshot and atomically replace local data
  ///
  /// In en, this message translates to:
  /// **'Pull from Drive'**
  String get syncPullFromDriveAction;

  /// Single primary action button to reconnect and pull latest snapshot from Google Drive
  ///
  /// In en, this message translates to:
  /// **'Reconnect & update data'**
  String get syncReconnectAndPullAction;

  /// Title of the login modal shown when unauthenticated while online
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get syncLoginModalTitle;

  /// Body description inside the Google sign-in modal
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google to keep your data synced across devices via Google Drive. Offline read-only viewing remains available without internet.'**
  String get syncLoginModalBody;

  /// Title of the modal shown when the active session is on another device
  ///
  /// In en, this message translates to:
  /// **'Signed in on another device'**
  String get syncHijackedModalTitle;

  /// Body description inside the hijacked session re-login modal
  ///
  /// In en, this message translates to:
  /// **'Your active session moved to another device. Reconnect and update your data from Google Drive to continue working here.'**
  String get syncHijackedModalBody;

  /// Tooltip or label to dismiss the unauthenticated sign-in prompt
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get syncContinueOfflineAction;

  /// Banner shown when remote schemaVersion exceeds supported version
  ///
  /// In en, this message translates to:
  /// **'Remote backup was created by a newer app version (schema v{version}). Writing to Drive is blocked — please update the app.'**
  String syncNeedsAppUpdateBanner(int version);

  /// Generic banner shown when remote schemaVersion exceeds supported version
  ///
  /// In en, this message translates to:
  /// **'Remote backup was created by a newer app version. Writing to Drive is blocked — please update the app.'**
  String get syncNeedsAppUpdateBannerGeneric;

  /// Button label to export backup as local JSON file
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get syncManualExportAction;

  /// Button label to import backup from local JSON file
  ///
  /// In en, this message translates to:
  /// **'Import JSON'**
  String get syncManualImportAction;

  /// Message shown after successful local JSON export
  ///
  /// In en, this message translates to:
  /// **'Backup saved: {fileName}'**
  String syncExportSuccess(String fileName);

  /// Message shown when user cancels JSON export
  ///
  /// In en, this message translates to:
  /// **'Export cancelled.'**
  String get syncExportCancelled;

  /// Message shown after successful local JSON import
  ///
  /// In en, this message translates to:
  /// **'Imported {fileName} ({accounts} accounts, {transactions} transactions).'**
  String syncImportSuccess(String fileName, int accounts, int transactions);

  /// Message shown when user cancels JSON import
  ///
  /// In en, this message translates to:
  /// **'Import cancelled.'**
  String get syncImportCancelled;

  /// Message shown when importing a JSON file with a newer schemaVersion
  ///
  /// In en, this message translates to:
  /// **'Backup file uses newer schema v{version}. Update the app before importing.'**
  String syncImportNeedsAppUpdate(int version);

  /// Error message when backup SHA-256 checksum verification fails
  ///
  /// In en, this message translates to:
  /// **'SHA-256 checksum mismatch — backup file may be corrupted.'**
  String get syncErrorChecksumMismatch;

  /// Error message when backup JSON cannot be parsed
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON backup file format.'**
  String get syncErrorInvalidJson;

  /// Error shown when a user attempts a mutation while offline
  ///
  /// In en, this message translates to:
  /// **'Changes are disabled in offline read-only mode. Connect to the internet to continue.'**
  String get syncWriteBlockedOffline;

  /// Error shown when a user attempts a mutation while the session is hijacked
  ///
  /// In en, this message translates to:
  /// **'Changes are disabled because another device took over the active session. Reconnect to continue.'**
  String get syncWriteBlockedHijacked;

  /// Error shown when a user attempts a mutation while remote schema version is newer
  ///
  /// In en, this message translates to:
  /// **'Changes are disabled because the remote backup requires a newer app version.'**
  String get syncWriteBlockedNeedsUpdate;

  /// Title/label to edit an existing income, expense, or adjustment transaction
  ///
  /// In en, this message translates to:
  /// **'Edit Operation'**
  String get editOperationAction;

  /// Title/label to edit an existing paired transfer
  ///
  /// In en, this message translates to:
  /// **'Edit Transfer'**
  String get editTransferAction;

  /// Action label to delete an item
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// Confirmation dialog title for deleting a transaction
  ///
  /// In en, this message translates to:
  /// **'Delete transaction?'**
  String get deleteTransactionTitle;

  /// Confirmation dialog body for deleting a transaction
  ///
  /// In en, this message translates to:
  /// **'This will remove the transaction and recalculate the account balance.'**
  String get deleteTransactionBody;

  /// Confirmation dialog title for deleting a paired transfer
  ///
  /// In en, this message translates to:
  /// **'Delete paired transfer?'**
  String get deleteTransferTitle;

  /// Confirmation dialog body for deleting a paired transfer
  ///
  /// In en, this message translates to:
  /// **'Both linked transfer entries will be deleted and both account balances will be updated.'**
  String get deleteTransferBody;

  /// Empty state text inside the Upcoming Cash Flow dashboard card
  ///
  /// In en, this message translates to:
  /// **'No upcoming planned payments yet.'**
  String get noUpcomingCashFlow;

  /// Empty state text inside the Recent Operations dashboard card
  ///
  /// In en, this message translates to:
  /// **'No operations recorded yet.'**
  String get noRecentOperations;

  /// Title of the Settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Subtitle on the Settings screen
  ///
  /// In en, this message translates to:
  /// **'Preferences, exchange rates, appearance, and cloud sync.'**
  String get settingsSubtitle;

  /// Section title for general preferences in Settings
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsPreferencesTitle;

  /// Label for language selector
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageLabel;

  /// Native label for Ukrainian language option
  ///
  /// In en, this message translates to:
  /// **'Українська'**
  String get settingsLanguageUk;

  /// Native label for English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEn;

  /// Label for base currency selector
  ///
  /// In en, this message translates to:
  /// **'Base currency'**
  String get settingsBaseCurrencyLabel;

  /// Label for FX rate provider selector
  ///
  /// In en, this message translates to:
  /// **'FX rate source'**
  String get settingsFxSourceLabel;

  /// Label for theme mode selector
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsThemeLabel;

  /// Title displayed on the first-time setup Welcome screen
  ///
  /// In en, this message translates to:
  /// **'Welcome to Vlasne'**
  String get welcomeTitle;

  /// Subtitle displayed on the first-time setup Welcome screen
  ///
  /// In en, this message translates to:
  /// **'Choose your language and base currency before tracking your finances across UAH, USD, and EUR.'**
  String get welcomeSubtitle;

  /// Primary CTA button on the Welcome screen to add the first liquid account
  ///
  /// In en, this message translates to:
  /// **'Create First Account'**
  String get welcomeCreateFirstAccountAction;

  /// Secondary CTA button on the Welcome screen to proceed straight to the dashboard
  ///
  /// In en, this message translates to:
  /// **'Go to Dashboard'**
  String get welcomeGoToDashboardAction;

  /// Helper hint below onboarding selectors on the Welcome screen
  ///
  /// In en, this message translates to:
  /// **'You can change these preferences anytime in Settings.'**
  String get welcomeReadyHint;

  /// Short privacy-first description inside WelcomeModal
  ///
  /// In en, this message translates to:
  /// **'Vlasne helps you monitor all your personal assets in one place — from cash and cards to deposits, government bonds (OVDP), stocks, and crypto. All data is stored locally on your device and synced directly to the hidden appDataFolder of your Google Drive. The developer never has access to your financial records.'**
  String get authWelcomeDescription;

  /// Link label opening the internal Privacy Policy modal
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get authPrivacyPolicyLink;

  /// Title of the internal Privacy Policy modal
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get authPrivacyPolicyTitle;

  /// Single dismiss button label inside the Privacy Policy modal
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get authPrivacyPolicyGotIt;

  /// Full localized Privacy Policy text from docs/modules/00_03_cloud_accounts_and_security.md
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy for Vlasne (Власне)\n\nEffective Date: [YYYY-MM-DD]\n\nVlasne is built on the Zero-Backend Privacy principle: the developer operates no backend servers to store, read, or process your personal financial data.\n\n1. Data We Do Not Collect\nThe developer does not collect, store on developer servers, or sell your account balances, transactions, assets, deposits, loans, government bonds (OVDP), investments, or cash flow plans. The application contains no advertising trackers or user profiling SDKs.\n\n2. Local Storage and Google Drive Sync (appDataFolder)\n• All your financial records are stored locally on your device (in local SQLite / browser storage).\n• To synchronize data across your devices, Vlasne connects directly to your personal Google Drive using the Google Drive API with the minimal, non-sensitive scope https://www.googleapis.com/auth/drive.appdata.\n• This scope grants access exclusively to the hidden application-specific folder (appDataFolder) to read and write your backup snapshot (vlasne_backup_v1.json). Vlasne cannot view, read, modify, or delete any other files or folders in your Google Drive.\n• All synchronization traffic travels directly between your device and Google servers over HTTPS without passing through any developer backend.\n\n3. Public Market Quotes and Exchange Rates\n• To display public currency exchange rates (NBU, Monobank, PrivatBank), government bond catalogs, and public stock or cryptocurrency quotes, the app queries open public APIs.\n• In the web version (Flutter Web), these public requests may be routed through a stateless CORS proxy hosted on Cloudflare Workers. Only anonymous public ticker and currency queries pass through this proxy; no personal data, financial records, or Google OAuth tokens are ever transmitted through or logged by the proxy.\n\n4. Data Deletion and User Control\n• You can export your data to a local .json file, clear local app storage, or revoke Google Drive access at any time via your Google Account Permissions settings (https://myaccount.google.com/permissions).\n\n5. Contact\nFor privacy-related inquiries, contact: support.vlasne@gmail.com.'**
  String get authPrivacyPolicyBody;

  /// Checkbox label inside WelcomeModal to suppress it on startup
  ///
  /// In en, this message translates to:
  /// **'Don’t show on startup'**
  String get authDontShowOnStartup;

  /// Primary button in WelcomeModal transitioning to LoginModal
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get authContinueAction;

  /// Secondary button in WelcomeModal closing the app on mobile
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get authExitAction;

  /// Title inside LoginModal
  ///
  /// In en, this message translates to:
  /// **'Sign in to Vlasne'**
  String get authLoginTitle;

  /// Subtitle inside LoginModal when no hijack occurred
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google to securely sync and access your data in Google Drive.'**
  String get authLoginSubtitle;

  /// Helper link below the Sign in with Google button
  ///
  /// In en, this message translates to:
  /// **'No Google account? Create one'**
  String get authLoginNoAccountLink;

  /// Warning message shown inside LoginModal only when the session was hijacked
  ///
  /// In en, this message translates to:
  /// **'Session is active on another device. Please sign in again to continue.'**
  String get authLoginHijackedMessage;

  /// Offline notice displayed inside LoginModal when sign-in is disabled
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your connection to sign in'**
  String get authLoginOfflineMessage;

  /// Tooltip/label for the retry connectivity button inside LoginModal
  ///
  /// In en, this message translates to:
  /// **'Check connection'**
  String get authCheckConnectionAction;

  /// Title of the prompt modal shown after very first Google sign-in creates a new Drive DB
  ///
  /// In en, this message translates to:
  /// **'Would you like to create your first account?'**
  String get authFirstAccountPromptTitle;

  /// Body description of the first-time account creation prompt modal
  ///
  /// In en, this message translates to:
  /// **'Your backup file has been created in Google Drive. Add your first account now or continue to the dashboard.'**
  String get authFirstAccountPromptBody;

  /// Toggle switch label in Settings controlling user_settings.showWelcomeModal
  ///
  /// In en, this message translates to:
  /// **'Show welcome modal on startup'**
  String get settingsShowWelcomeModalLabel;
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
