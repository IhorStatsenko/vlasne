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
  String get dashboardTitle => 'Overview';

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
  String get navDashboard => 'Overview';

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

  @override
  String get quickActionTitle => 'Quick Action';

  @override
  String get addOperationAction => 'Add Operation';

  @override
  String get transferAction => 'Transfer';

  @override
  String get addAccountAction => 'Add Account';

  @override
  String get addShortAction => 'Add';

  @override
  String get viewAllAction => 'View all';

  @override
  String get refreshAction => 'Refresh';

  @override
  String get toggleThemeTooltip => 'Toggle color theme';

  @override
  String get comingSoonPlaceholder =>
      'This section will be implemented in upcoming modules.';

  @override
  String get netWorthTitle => 'Net Worth';

  @override
  String get netWorthSubtitle => 'Consolidated capital and cash flow';

  @override
  String netWorthFilterIndicator(int included, int total) {
    return 'Included: $included of $total assets';
  }

  @override
  String netWorthAllIncluded(int total) {
    return 'Included: $total of $total assets';
  }

  @override
  String get filterAssetsAction => 'Filter assets';

  @override
  String get filterAssetsModalTitle => 'Net Worth Composition';

  @override
  String get filterAssetsModalHint =>
      'Select categories included in your total Net Worth.';

  @override
  String get capitalStructureTitle => 'Capital Structure';

  @override
  String categoriesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '$count category',
    );
    return '$_temp0';
  }

  @override
  String get categoryLiquidAccounts => 'Liquid Accounts';

  @override
  String get categoryDeposits => 'Deposits';

  @override
  String get categoryOvdp => 'OVDP';

  @override
  String get categoryStocks => 'Stocks & ETFs';

  @override
  String get categoryCrypto => 'Crypto';

  @override
  String get categoryLoans => 'Loans';

  @override
  String get upcomingCashFlowTitle => 'Upcoming Cash Flow';

  @override
  String get pendingConfirmationBadge => 'Pending confirmation';

  @override
  String get plannedStatusBadge => 'Planned';

  @override
  String get confirmAction => 'Confirm';

  @override
  String get recentOperationsTitle => 'Recent Operations';

  @override
  String get currencyRatesTitle => 'Currency Rates';

  @override
  String get fxSourceNbu => 'NBU';

  @override
  String get fxSourceMonobank => 'Monobank';

  @override
  String get fxSourcePrivatbank => 'PrivatBank';

  @override
  String get fxOfficialLabel => 'Official';

  @override
  String get fxBuySellLabel => 'Buy / Sell';

  @override
  String fxLastUpdated(String time) {
    return 'Updated: $time';
  }

  @override
  String get fxCacheBadge => 'Cached';

  @override
  String get fxFallbackBadge => 'Cached (refresh failed)';

  @override
  String get fxErrorLoadFailed => 'Could not load exchange rates.';

  @override
  String get fxRetryAction => 'Retry';

  @override
  String get fxLoadingRates => 'Loading rates…';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String accountsSubtitle(String amount, String currency) {
    return 'Liquid balances: cash, cards, accounts, and other savings. Total in Net Worth: $amount $currency';
  }

  @override
  String get totalIncludedLabel => 'Total included';

  @override
  String get accountTypeCash => 'Cash';

  @override
  String get accountTypeDebitCard => 'Debit Card';

  @override
  String get accountTypeCreditCard => 'Credit Card';

  @override
  String get accountTypeBankAccount => 'Bank Account';

  @override
  String get accountTypeOther => 'Other';

  @override
  String get accountNameSuggestionsCash => 'Wallet,Cash,Stash,Safe';

  @override
  String get accountNameSuggestionsDebitCard =>
      'Salary,Main,Spending,Currency,Black,White';

  @override
  String get accountNameSuggestionsCreditCard =>
      'Credit Card,Backup,Shopping,Installment';

  @override
  String get accountNameSuggestionsBankAccount =>
      'Checking,Sole Proprietor,Currency,Savings,Deposit';

  @override
  String get accountNameSuggestionsOther =>
      'Travel Envelope,Drone Jar,Gift,Emergency Fund,Car';

  @override
  String get bankServiceLabel => 'Bank / Service';

  @override
  String get cardNumberLabel => 'Card number';

  @override
  String get cardNumberHint => 'Last 4 digits';

  @override
  String get creditLimitLabel => 'Credit limit';

  @override
  String get gracePeriodDaysLabel => 'Grace period (days)';

  @override
  String get reminderDaysBeforePrefix => 'Remind';

  @override
  String get reminderDaysBeforeSuffix => 'days before grace period ends';

  @override
  String get targetAmountLabel => 'Target amount';

  @override
  String creditCardInfoPositive(String limit, String currency, int days) {
    return 'Credit limit $limit $currency · Grace period $days d.';
  }

  @override
  String creditCardInfoLimitOnly(String limit, String currency) {
    return 'Credit limit $limit $currency';
  }

  @override
  String creditCardInfoGraceUntil(String limit, String currency, String date) {
    return 'Credit limit $limit $currency · Grace period until $date';
  }

  @override
  String creditCardGraceUntilOnly(String date) {
    return 'Grace period until $date';
  }

  @override
  String creditLimitProgressLabel(String used, String limit, String pct) {
    return 'Credit limit $used / $limit · $pct%';
  }

  @override
  String targetAmountProgressLabel(String balance, String target, String pct) {
    return 'Target amount $balance / $target · $pct%';
  }

  @override
  String get accountCardTooltip => 'Click to open';

  @override
  String get accountDragHandleTooltip => 'Drag to reorder';

  @override
  String get accountsGroupCash => 'Cash';

  @override
  String get accountsGroupDebitCards => 'Debit Cards';

  @override
  String get accountsGroupCreditCards => 'Credit Cards';

  @override
  String get accountsGroupBankAccounts => 'Bank Accounts';

  @override
  String get accountsGroupOther => 'Other';

  @override
  String creditCardReminderTooltip(int days) {
    return 'Remind $days days before grace period ends';
  }

  @override
  String get includeInNetWorthBadge => 'In Net Worth';

  @override
  String get includeInNetWorthTooltip => 'Included in Net Worth';

  @override
  String get excludedFromNetWorthTooltip => 'Excluded from Net Worth';

  @override
  String get excludedFromNetWorthBadge => 'Excluded';

  @override
  String archivedAccountsHeader(int count) {
    return 'Archived accounts ($count)';
  }

  @override
  String get noActiveAccounts =>
      'No active accounts yet. Add your first account.';

  @override
  String get backToAccountsTooltip => 'Back to Accounts';

  @override
  String get currentBalanceLabel => 'Current Balance';

  @override
  String get adjustBalanceAction => 'Adjust Balance';

  @override
  String get editAccountAction => 'Edit Account';

  @override
  String get archiveAccountAction => 'Archive';

  @override
  String get unarchiveAccountAction => 'Unarchive';

  @override
  String get archiveNonZeroWarningTitle =>
      'Archive account with non-zero balance?';

  @override
  String archiveNonZeroWarningBody(String name, String balance) {
    return 'Account \"$name\" still has a balance of $balance. Archiving it will hide it from active accounts and exclude it from Net Worth.';
  }

  @override
  String get archiveConfirmAction => 'Archive';

  @override
  String get transactionsSectionTitle => 'Transactions';

  @override
  String get noTransactionsYet => 'No transactions on this account yet.';

  @override
  String get txTypeIncome => 'Income';

  @override
  String get txTypeExpense => 'Expense';

  @override
  String get txTypeBalanceAdjustment => 'Balance Adjustment';

  @override
  String txTypeTransferTo(String account) {
    return 'Transfer to $account';
  }

  @override
  String txTypeTransferFrom(String account) {
    return 'Transfer from $account';
  }

  @override
  String get pairedTransferSubtitle => 'Paired Transfer';

  @override
  String feeLabel(String amount) {
    return 'Fee: $amount';
  }

  @override
  String get accountNameLabel => 'Account name';

  @override
  String get accountTypeLabel => 'Account type';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get initialBalanceLabel => 'Balance';

  @override
  String get includeInNetWorthToggle => 'Include in Net Worth';

  @override
  String get operationModeLabel => 'Operation type';

  @override
  String get amountLabel => 'Amount';

  @override
  String get newBalanceLabel => 'Actual new balance';

  @override
  String get deltaPreviewLabel => 'Adjustment delta';

  @override
  String get categoryLabel => 'Category';

  @override
  String get noteLabel => 'Note';

  @override
  String get sourceAccountLabel => 'Source account';

  @override
  String get destinationAccountLabel => 'Destination account';

  @override
  String get debitAmountLabel => 'Debit amount';

  @override
  String get creditAmountLabel => 'Credit amount';

  @override
  String get effectiveExchangeRateLabel => 'Effective exchange rate';

  @override
  String get optionalFeeLabel => 'Fee (optional)';

  @override
  String get multicurrencyTransferTitle => 'Multicurrency Transfer';

  @override
  String get multicurrencyTransferSubtitle =>
      'Move funds between accounts in different currencies.';

  @override
  String get validationRequiredField => 'This field is required';

  @override
  String get validationInvalidNumber => 'Enter a valid number';

  @override
  String get validationPositiveAmount => 'Amount must be greater than zero';

  @override
  String get validationNonNegativeFee => 'Fee cannot be negative';

  @override
  String get validationDifferentAccounts =>
      'Source and destination accounts must be different';

  @override
  String get validationSameAdjustment => 'New balance matches current balance';

  @override
  String get validationBalanceNonNegative =>
      'Balance for this account cannot be negative';

  @override
  String validationCreditLimitExceeded(String limit, String currency) {
    return 'Credit limit exceeded ($limit $currency)';
  }

  @override
  String get validationCardNumberMinDigits => 'Enter at least 4 digits';

  @override
  String get validationNonNegativeNumber => 'Value cannot be negative';

  @override
  String get validationPositiveInteger =>
      'Enter a whole number greater than zero';

  @override
  String get driveDebugTitle => 'Google Drive Sync Test (03_01)';

  @override
  String get driveDebugSubtitle => 'Temporary dev hook for appDataFolder';

  @override
  String get driveAuthSignInAction => 'Sign in with Google';

  @override
  String get driveAuthSignOutAction => 'Sign out';

  @override
  String get driveStatusLabel => 'Status';

  @override
  String get driveStatusUnauthenticated => 'Not signed in';

  @override
  String get driveStatusLoading => 'Authorizing...';

  @override
  String get driveStatusAuthenticated => 'Authenticated';

  @override
  String get driveStatusError => 'Auth error';

  @override
  String get driveAccountLabel => 'Account';

  @override
  String get driveAccountTokenOnly => 'Connected (access token active)';

  @override
  String get driveAccountNone => '—';

  @override
  String get driveFindReadAction => 'Find / Read File';

  @override
  String get driveWriteTestAction => 'Write Test JSON';

  @override
  String get driveFileIdLabel => 'File ID';

  @override
  String get driveEtagLabel => 'ETag';

  @override
  String get driveLastActionLabel => 'Last action';

  @override
  String get driveJsonPreviewLabel => 'JSON preview';

  @override
  String get driveActionFileNotFound =>
      'File vlasne_backup_v1.json not found in appDataFolder.';

  @override
  String get driveActionReadSuccess => 'File read successfully.';

  @override
  String get driveActionCreateSuccess => 'Test JSON created in appDataFolder.';

  @override
  String get driveActionUpdateSuccess =>
      'Test JSON updated with If-Match ETag.';

  @override
  String driveActionError(String message) {
    return 'Error: $message';
  }

  @override
  String get driveWebClientIdMissingHint =>
      'Pass GOOGLE_WEB_CLIENT_ID via --dart-define on Web.';

  @override
  String get syncSectionTitle => 'Sync & Backup';

  @override
  String get syncSectionSubtitle =>
      'Google Drive (single active device) and manual JSON backup';

  @override
  String get syncStatusLabel => 'Sync status';

  @override
  String get syncStatusIdle => 'Idle';

  @override
  String get syncStatusSyncing => 'Syncing...';

  @override
  String get syncStatusSynced => 'Synced';

  @override
  String get syncStatusOfflineReadOnly => 'Offline (read-only)';

  @override
  String get syncStatusHijacked => 'Session on another device';

  @override
  String get syncStatusNeedsAppUpdate => 'App update required';

  @override
  String get syncStatusError => 'Sync error';

  @override
  String get syncDeviceIdLabel => 'Device ID';

  @override
  String get syncActiveDeviceIdLabel => 'Active device';

  @override
  String get syncLastSyncedLabel => 'Last synced';

  @override
  String get syncNeverSynced => 'Never synced';

  @override
  String get syncNowAction => 'Sync now';

  @override
  String get syncPullFromDriveAction => 'Pull from Drive';

  @override
  String get syncReconnectAndPullAction => 'Reconnect & update data';

  @override
  String get syncLoginModalTitle => 'Sign in with Google';

  @override
  String get syncLoginModalBody =>
      'Sign in with Google to keep your data synced across devices via Google Drive. Offline read-only viewing remains available without internet.';

  @override
  String get syncHijackedModalTitle => 'Signed in on another device';

  @override
  String get syncHijackedModalBody =>
      'Your active session moved to another device. Reconnect and update your data from Google Drive to continue working here.';

  @override
  String get syncContinueOfflineAction => 'Later';

  @override
  String syncNeedsAppUpdateBanner(int version) {
    return 'Remote backup was created by a newer app version (schema v$version). Writing to Drive is blocked — please update the app.';
  }

  @override
  String get syncNeedsAppUpdateBannerGeneric =>
      'Remote backup was created by a newer app version. Writing to Drive is blocked — please update the app.';

  @override
  String get syncManualExportAction => 'Export JSON';

  @override
  String get syncManualImportAction => 'Import JSON';

  @override
  String syncExportSuccess(String fileName) {
    return 'Backup saved: $fileName';
  }

  @override
  String get syncExportCancelled => 'Export cancelled.';

  @override
  String syncImportSuccess(String fileName, int accounts, int transactions) {
    return 'Imported $fileName ($accounts accounts, $transactions transactions).';
  }

  @override
  String get syncImportCancelled => 'Import cancelled.';

  @override
  String syncImportNeedsAppUpdate(int version) {
    return 'Backup file uses newer schema v$version. Update the app before importing.';
  }

  @override
  String get syncErrorChecksumMismatch =>
      'SHA-256 checksum mismatch — backup file may be corrupted.';

  @override
  String get syncErrorInvalidJson => 'Invalid JSON backup file format.';

  @override
  String get syncWriteBlockedOffline =>
      'Changes are disabled in offline read-only mode. Connect to the internet to continue.';

  @override
  String get syncWriteBlockedHijacked =>
      'Changes are disabled because another device took over the active session. Reconnect to continue.';

  @override
  String get syncWriteBlockedNeedsUpdate =>
      'Changes are disabled because the remote backup requires a newer app version.';

  @override
  String get editOperationAction => 'Edit Operation';

  @override
  String get editTransferAction => 'Edit Transfer';

  @override
  String get deleteAction => 'Delete';

  @override
  String get deleteTransactionTitle => 'Delete transaction?';

  @override
  String get deleteTransactionBody =>
      'This will remove the transaction and recalculate the account balance.';

  @override
  String get deleteTransferTitle => 'Delete paired transfer?';

  @override
  String get deleteTransferBody =>
      'Both linked transfer entries will be deleted and both account balances will be updated.';

  @override
  String get noUpcomingCashFlow => 'No upcoming planned payments yet.';

  @override
  String get noRecentOperations => 'No operations recorded yet.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSubtitle =>
      'Preferences, exchange rates, appearance, and cloud sync.';

  @override
  String get settingsPreferencesTitle => 'Preferences';

  @override
  String get settingsLanguageLabel => 'Language';

  @override
  String get settingsLanguageUk => 'Українська';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String get settingsBaseCurrencyLabel => 'Base currency';

  @override
  String get settingsFxSourceLabel => 'FX rate source';

  @override
  String get settingsThemeLabel => 'Appearance';

  @override
  String get welcomeTitle => 'Welcome to Vlasne';

  @override
  String get welcomeSubtitle =>
      'Choose your language and base currency before tracking your finances across UAH, USD, and EUR.';

  @override
  String get welcomeCreateFirstAccountAction => 'Create First Account';

  @override
  String get welcomeGoToDashboardAction => 'Go to Dashboard';

  @override
  String get welcomeReadyHint =>
      'You can change these preferences anytime in Settings.';

  @override
  String get authWelcomeDescription =>
      'Vlasne helps you monitor all your personal assets in one place — from cash and cards to deposits, government bonds (OVDP), stocks, and crypto. All data is stored locally on your device and synced directly to the hidden appDataFolder of your Google Drive. The developer never has access to your financial records.';

  @override
  String get authPrivacyPolicyLink => 'Privacy Policy';

  @override
  String get authPrivacyPolicyTitle => 'Privacy Policy';

  @override
  String get authPrivacyPolicyGotIt => 'Got it';

  @override
  String get authPrivacyPolicyBody =>
      'Privacy Policy for Vlasne (Власне)\n\nEffective Date: [YYYY-MM-DD]\n\nVlasne is built on the Zero-Backend Privacy principle: the developer operates no backend servers to store, read, or process your personal financial data.\n\n1. Data We Do Not Collect\nThe developer does not collect, store on developer servers, or sell your account balances, transactions, assets, deposits, loans, government bonds (OVDP), investments, or cash flow plans. The application contains no advertising trackers or user profiling SDKs.\n\n2. Local Storage and Google Drive Sync (appDataFolder)\n• All your financial records are stored locally on your device (in local SQLite / browser storage).\n• To synchronize data across your devices, Vlasne connects directly to your personal Google Drive using the Google Drive API with the minimal, non-sensitive scope https://www.googleapis.com/auth/drive.appdata.\n• This scope grants access exclusively to the hidden application-specific folder (appDataFolder) to read and write your backup snapshot (vlasne_backup_v1.json). Vlasne cannot view, read, modify, or delete any other files or folders in your Google Drive.\n• All synchronization traffic travels directly between your device and Google servers over HTTPS without passing through any developer backend.\n\n3. Public Market Quotes and Exchange Rates\n• To display public currency exchange rates (NBU, Monobank, PrivatBank), government bond catalogs, and public stock or cryptocurrency quotes, the app queries open public APIs.\n• In the web version (Flutter Web), these public requests may be routed through a stateless CORS proxy hosted on Cloudflare Workers. Only anonymous public ticker and currency queries pass through this proxy; no personal data, financial records, or Google OAuth tokens are ever transmitted through or logged by the proxy.\n\n4. Data Deletion and User Control\n• You can export your data to a local .json file, clear local app storage, or revoke Google Drive access at any time via your Google Account Permissions settings (https://myaccount.google.com/permissions).\n\n5. Contact\nFor privacy-related inquiries, contact: support.vlasne@gmail.com.';

  @override
  String get authDontShowOnStartup => 'Don’t show on startup';

  @override
  String get authContinueAction => 'Continue';

  @override
  String get authExitAction => 'Exit';

  @override
  String get authLoginTitle => 'Sign in to Vlasne';

  @override
  String get authLoginSubtitle =>
      'Sign in with Google to securely sync and access your data in Google Drive.';

  @override
  String get authLoginNoAccountLink => 'No Google account? Create one';

  @override
  String get authLoginHijackedMessage =>
      'Session is active on another device. Please sign in again to continue.';

  @override
  String get authLoginOfflineMessage =>
      'No internet connection. Check your connection to sign in';

  @override
  String get authCheckConnectionAction => 'Check connection';

  @override
  String get authFirstAccountPromptTitle =>
      'Would you like to create your first account?';

  @override
  String get authFirstAccountPromptBody =>
      'Your backup file has been created in Google Drive. Add your first account now or continue to the dashboard.';

  @override
  String get settingsShowWelcomeModalLabel => 'Show welcome modal on startup';
}
