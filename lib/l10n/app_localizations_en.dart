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

  @override
  String get quickActionTitle => 'Quick Action';

  @override
  String get addOperationAction => 'Add Operation';

  @override
  String get transferAction => 'Transfer';

  @override
  String get addAccountAction => 'Add Account';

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
  String get netWorthSubtitle =>
      'Consolidated wealth and cash flow across UAH, USD, and EUR.';

  @override
  String netWorthFilterIndicator(int included, int total) {
    return 'Filter: $included of $total assets included';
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
    return '$count categories';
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
  String get accountsTitle => 'Accounts';

  @override
  String get accountsSubtitle =>
      'Liquid balances across cards, bank accounts, cash, and envelopes.';

  @override
  String get totalIncludedLabel => 'Total included';

  @override
  String get accountTypeCash => 'Cash';

  @override
  String get accountTypeCard => 'Card';

  @override
  String get accountTypeBankAccount => 'Bank Account';

  @override
  String get accountTypeEnvelope => 'Envelope';

  @override
  String get includeInNetWorthBadge => 'Include in Net Worth';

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
}
