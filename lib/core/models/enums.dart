import 'package:json_annotation/json_annotation.dart';

/// Supported types of liquid accounts.
@JsonEnum(fieldRename: FieldRename.snake)
enum AccountType {
  cash,
  debitCard,
  creditCard,
  bankAccount,
  other;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    AccountType.cash => 'cash',
    AccountType.debitCard => 'debit_card',
    AccountType.creditCard => 'credit_card',
    AccountType.bankAccount => 'bank_account',
    AccountType.other => 'other',
  };

  /// Parses [value] from its canonical wire/database representation.
  static AccountType fromWireValue(String value) => switch (value) {
    'cash' => AccountType.cash,
    'debit_card' => AccountType.debitCard,
    'credit_card' => AccountType.creditCard,
    'bank_account' => AccountType.bankAccount,
    'other' => AccountType.other,
    _ => throw ArgumentError.value(value, 'value', 'Unknown AccountType'),
  };
}

/// Supported types of actual financial transactions.
@JsonEnum(fieldRename: FieldRename.snake)
enum TransactionType {
  income,
  expense,
  balanceAdjustment,
  transferOut,
  transferIn;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    TransactionType.income => 'income',
    TransactionType.expense => 'expense',
    TransactionType.balanceAdjustment => 'balance_adjustment',
    TransactionType.transferOut => 'transfer_out',
    TransactionType.transferIn => 'transfer_in',
  };

  /// Parses [value] from its canonical wire/database representation.
  static TransactionType fromWireValue(String value) => switch (value) {
    'income' => TransactionType.income,
    'expense' => TransactionType.expense,
    'balance_adjustment' => TransactionType.balanceAdjustment,
    'transfer_out' => TransactionType.transferOut,
    'transfer_in' => TransactionType.transferIn,
    _ => throw ArgumentError.value(value, 'value', 'Unknown TransactionType'),
  };
}

/// Interest payout schedule options for bank deposits.
@JsonEnum(fieldRename: FieldRename.snake)
enum DepositPayoutType {
  endOfTerm,
  monthlyToAccount,
  monthlyCapitalization;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    DepositPayoutType.endOfTerm => 'end_of_term',
    DepositPayoutType.monthlyToAccount => 'monthly_to_account',
    DepositPayoutType.monthlyCapitalization => 'monthly_capitalization',
  };

  /// Parses [value] from its canonical wire/database representation.
  static DepositPayoutType fromWireValue(String value) => switch (value) {
    'end_of_term' => DepositPayoutType.endOfTerm,
    'monthly_to_account' => DepositPayoutType.monthlyToAccount,
    'monthly_capitalization' => DepositPayoutType.monthlyCapitalization,
    _ => throw ArgumentError.value(
      value,
      'value',
      'Unknown DepositPayoutType',
    ),
  };
}

/// Tax calculation mode for bank deposits.
@JsonEnum(fieldRename: FieldRename.snake)
enum DepositTaxMode {
  bankTaxAgent,
  selfCalculated;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    DepositTaxMode.bankTaxAgent => 'bank_tax_agent',
    DepositTaxMode.selfCalculated => 'self_calculated',
  };

  /// Parses [value] from its canonical wire/database representation.
  static DepositTaxMode fromWireValue(String value) => switch (value) {
    'bank_tax_agent' => DepositTaxMode.bankTaxAgent,
    'self_calculated' => DepositTaxMode.selfCalculated,
    _ => throw ArgumentError.value(value, 'value', 'Unknown DepositTaxMode'),
  };
}

/// Lifecycle status of deposits and loans.
@JsonEnum(fieldRename: FieldRename.snake)
enum ContractStatus {
  active,
  closed;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    ContractStatus.active => 'active',
    ContractStatus.closed => 'closed',
  };

  /// Parses [value] from its canonical wire/database representation.
  static ContractStatus fromWireValue(String value) => switch (value) {
    'active' => ContractStatus.active,
    'closed' => ContractStatus.closed,
    _ => throw ArgumentError.value(value, 'value', 'Unknown ContractStatus'),
  };
}

/// Asset categories for investments.
@JsonEnum(fieldRename: FieldRename.snake)
enum InvestmentAssetType {
  foreignStock,
  ukrainianStock,
  crypto;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    InvestmentAssetType.foreignStock => 'foreign_stock',
    InvestmentAssetType.ukrainianStock => 'ukrainian_stock',
    InvestmentAssetType.crypto => 'crypto',
  };

  /// Parses [value] from its canonical wire/database representation.
  static InvestmentAssetType fromWireValue(String value) => switch (value) {
    'foreign_stock' => InvestmentAssetType.foreignStock,
    'ukrainian_stock' => InvestmentAssetType.ukrainianStock,
    'crypto' => InvestmentAssetType.crypto,
    _ => throw ArgumentError.value(
      value,
      'value',
      'Unknown InvestmentAssetType',
    ),
  };
}

/// Direction of a planned cash flow event.
@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowType {
  income,
  expense;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    CashFlowType.income => 'income',
    CashFlowType.expense => 'expense',
  };

  /// Parses [value] from its canonical wire/database representation.
  static CashFlowType fromWireValue(String value) => switch (value) {
    'income' => CashFlowType.income,
    'expense' => CashFlowType.expense,
    _ => throw ArgumentError.value(value, 'value', 'Unknown CashFlowType'),
  };
}

/// Recurrence interval for cash flow events.
@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowRecurrence {
  once,
  weekly,
  monthly,
  yearly;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    CashFlowRecurrence.once => 'once',
    CashFlowRecurrence.weekly => 'weekly',
    CashFlowRecurrence.monthly => 'monthly',
    CashFlowRecurrence.yearly => 'yearly',
  };

  /// Parses [value] from its canonical wire/database representation.
  static CashFlowRecurrence fromWireValue(String value) => switch (value) {
    'once' => CashFlowRecurrence.once,
    'weekly' => CashFlowRecurrence.weekly,
    'monthly' => CashFlowRecurrence.monthly,
    'yearly' => CashFlowRecurrence.yearly,
    _ => throw ArgumentError.value(
      value,
      'value',
      'Unknown CashFlowRecurrence',
    ),
  };
}

/// Confirmation and lifecycle status for cash flow events.
@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowStatus {
  planned,
  pendingConfirmation,
  completed,
  skipped,
  cancelled;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    CashFlowStatus.planned => 'planned',
    CashFlowStatus.pendingConfirmation => 'pending_confirmation',
    CashFlowStatus.completed => 'completed',
    CashFlowStatus.skipped => 'skipped',
    CashFlowStatus.cancelled => 'cancelled',
  };

  /// Parses [value] from its canonical wire/database representation.
  static CashFlowStatus fromWireValue(String value) => switch (value) {
    'planned' => CashFlowStatus.planned,
    'pending_confirmation' => CashFlowStatus.pendingConfirmation,
    'completed' => CashFlowStatus.completed,
    'skipped' => CashFlowStatus.skipped,
    'cancelled' => CashFlowStatus.cancelled,
    _ => throw ArgumentError.value(value, 'value', 'Unknown CashFlowStatus'),
  };
}

/// Origin of a planned cash flow event.
@JsonEnum(fieldRename: FieldRename.snake)
enum CashFlowSourceType {
  manual,
  depositInterest,
  depositPrincipal,
  ovdpCoupon,
  ovdpMaturity,
  loanPayment,
  dividend;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    CashFlowSourceType.manual => 'manual',
    CashFlowSourceType.depositInterest => 'deposit_interest',
    CashFlowSourceType.depositPrincipal => 'deposit_principal',
    CashFlowSourceType.ovdpCoupon => 'ovdp_coupon',
    CashFlowSourceType.ovdpMaturity => 'ovdp_maturity',
    CashFlowSourceType.loanPayment => 'loan_payment',
    CashFlowSourceType.dividend => 'dividend',
  };

  /// Parses [value] from its canonical wire/database representation.
  static CashFlowSourceType fromWireValue(String value) => switch (value) {
    'manual' => CashFlowSourceType.manual,
    'deposit_interest' => CashFlowSourceType.depositInterest,
    'deposit_principal' => CashFlowSourceType.depositPrincipal,
    'ovdp_coupon' => CashFlowSourceType.ovdpCoupon,
    'ovdp_maturity' => CashFlowSourceType.ovdpMaturity,
    'loan_payment' => CashFlowSourceType.loanPayment,
    'dividend' => CashFlowSourceType.dividend,
    _ => throw ArgumentError.value(
      value,
      'value',
      'Unknown CashFlowSourceType',
    ),
  };
}

/// Public exchange rate provider.
@JsonEnum(fieldRename: FieldRename.snake)
enum FxRateSource {
  nbu,
  monobank,
  privatbank;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    FxRateSource.nbu => 'nbu',
    FxRateSource.monobank => 'monobank',
    FxRateSource.privatbank => 'privatbank',
  };

  /// Parses [value] from its canonical wire/database representation.
  static FxRateSource fromWireValue(String value) => switch (value) {
    'nbu' => FxRateSource.nbu,
    'monobank' => FxRateSource.monobank,
    'privatbank' => FxRateSource.privatbank,
    _ => throw ArgumentError.value(value, 'value', 'Unknown FxRateSource'),
  };
}

/// Supported user base currencies for Net Worth consolidation.
@JsonEnum(fieldRename: FieldRename.snake)
enum BaseCurrency {
  @JsonValue('UAH')
  uah,
  @JsonValue('USD')
  usd,
  @JsonValue('EUR')
  eur;

  /// ISO-4217 currency code used in database and JSON.
  String get code => switch (this) {
    BaseCurrency.uah => 'UAH',
    BaseCurrency.usd => 'USD',
    BaseCurrency.eur => 'EUR',
  };

  /// Parses [value] from its ISO-4217 currency code.
  static BaseCurrency fromCode(String value) => switch (value) {
    'UAH' => BaseCurrency.uah,
    'USD' => BaseCurrency.usd,
    'EUR' => BaseCurrency.eur,
    _ => throw ArgumentError.value(value, 'value', 'Unknown BaseCurrency'),
  };
}

/// Supported UI locales.
@JsonEnum(fieldRename: FieldRename.snake)
enum AppLocale {
  uk,
  en;

  /// ISO-639-1 language code used in database and JSON.
  String get languageCode => switch (this) {
    AppLocale.uk => 'uk',
    AppLocale.en => 'en',
  };

  /// Parses [value] from its ISO-639-1 language code.
  static AppLocale fromLanguageCode(String value) => switch (value) {
    'uk' => AppLocale.uk,
    'en' => AppLocale.en,
    _ => throw ArgumentError.value(value, 'value', 'Unknown AppLocale'),
  };
}

/// Single-device Google Drive synchronization session state.
@JsonEnum(fieldRename: FieldRename.snake)
enum SyncSessionStatus {
  unauthenticated,
  active,
  hijacked,
  offlineReadonly;

  /// Canonical wire/database string value.
  String get wireValue => switch (this) {
    SyncSessionStatus.unauthenticated => 'unauthenticated',
    SyncSessionStatus.active => 'active',
    SyncSessionStatus.hijacked => 'hijacked',
    SyncSessionStatus.offlineReadonly => 'offline_readonly',
  };

  /// Parses [value] from its canonical wire/database representation.
  static SyncSessionStatus fromWireValue(String value) => switch (value) {
    'unauthenticated' => SyncSessionStatus.unauthenticated,
    'active' => SyncSessionStatus.active,
    'hijacked' => SyncSessionStatus.hijacked,
    'offline_readonly' => SyncSessionStatus.offlineReadonly,
    _ => throw ArgumentError.value(
      value,
      'value',
      'Unknown SyncSessionStatus',
    ),
  };
}
