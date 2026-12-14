import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';

import '../models/enums.dart';
import '../utils/decimal_utils.dart';

/// Drift converter storing [Decimal] as a canonical non-scientific string in
/// `TEXT` columns.
class DecimalTextConverter extends TypeConverter<Decimal, String> {
  /// Creates a [DecimalTextConverter].
  const DecimalTextConverter();

  @override
  Decimal fromSql(String fromDb) => DecimalUtils.parse(fromDb);

  @override
  String toSql(Decimal value) => DecimalUtils.toCanonicalString(value);
}

/// Nullable variant of [DecimalTextConverter] for nullable `TEXT` columns.
class NullableDecimalTextConverter
    extends NullAwareTypeConverter<Decimal, String> {
  /// Creates a [NullableDecimalTextConverter].
  const NullableDecimalTextConverter();

  @override
  Decimal requireFromSql(String fromDb) => DecimalUtils.parse(fromDb);

  @override
  String requireToSql(Decimal value) => DecimalUtils.toCanonicalString(value);
}

/// Drift converter storing UTC [DateTime] values as ISO-8601 UTC strings
/// (`YYYY-MM-DDTHH:mm:ss.sssZ`) in `TEXT` columns.
class UtcDateTimeTextConverter extends TypeConverter<DateTime, String> {
  /// Creates a [UtcDateTimeTextConverter].
  const UtcDateTimeTextConverter();

  @override
  DateTime fromSql(String fromDb) => DateTime.parse(fromDb).toUtc();

  @override
  String toSql(DateTime value) => value.toUtc().toIso8601String();
}

/// Nullable variant of [UtcDateTimeTextConverter].
class NullableUtcDateTimeTextConverter
    extends NullAwareTypeConverter<DateTime, String> {
  /// Creates a [NullableUtcDateTimeTextConverter].
  const NullableUtcDateTimeTextConverter();

  @override
  DateTime requireFromSql(String fromDb) => DateTime.parse(fromDb).toUtc();

  @override
  String requireToSql(DateTime value) => value.toUtc().toIso8601String();
}

/// Drift converter for [AccountType] using canonical `snake_case` values.
class AccountTypeConverter extends TypeConverter<AccountType, String> {
  /// Creates an [AccountTypeConverter].
  const AccountTypeConverter();

  @override
  AccountType fromSql(String fromDb) => AccountType.fromWireValue(fromDb);

  @override
  String toSql(AccountType value) => value.wireValue;
}

/// Drift converter for [TransactionType] using canonical `snake_case` values.
class TransactionTypeConverter extends TypeConverter<TransactionType, String> {
  /// Creates a [TransactionTypeConverter].
  const TransactionTypeConverter();

  @override
  TransactionType fromSql(String fromDb) =>
      TransactionType.fromWireValue(fromDb);

  @override
  String toSql(TransactionType value) => value.wireValue;
}

/// Drift converter for [DepositPayoutType] using canonical `snake_case` values.
class DepositPayoutTypeConverter
    extends TypeConverter<DepositPayoutType, String> {
  /// Creates a [DepositPayoutTypeConverter].
  const DepositPayoutTypeConverter();

  @override
  DepositPayoutType fromSql(String fromDb) =>
      DepositPayoutType.fromWireValue(fromDb);

  @override
  String toSql(DepositPayoutType value) => value.wireValue;
}

/// Drift converter for [DepositTaxMode] using canonical `snake_case` values.
class DepositTaxModeConverter extends TypeConverter<DepositTaxMode, String> {
  /// Creates a [DepositTaxModeConverter].
  const DepositTaxModeConverter();

  @override
  DepositTaxMode fromSql(String fromDb) => DepositTaxMode.fromWireValue(fromDb);

  @override
  String toSql(DepositTaxMode value) => value.wireValue;
}

/// Drift converter for [ContractStatus] using canonical string values.
class ContractStatusConverter extends TypeConverter<ContractStatus, String> {
  /// Creates a [ContractStatusConverter].
  const ContractStatusConverter();

  @override
  ContractStatus fromSql(String fromDb) => ContractStatus.fromWireValue(fromDb);

  @override
  String toSql(ContractStatus value) => value.wireValue;
}

/// Drift converter for [InvestmentAssetType] using canonical `snake_case`
/// values.
class InvestmentAssetTypeConverter
    extends TypeConverter<InvestmentAssetType, String> {
  /// Creates an [InvestmentAssetTypeConverter].
  const InvestmentAssetTypeConverter();

  @override
  InvestmentAssetType fromSql(String fromDb) =>
      InvestmentAssetType.fromWireValue(fromDb);

  @override
  String toSql(InvestmentAssetType value) => value.wireValue;
}

/// Drift converter for [CashFlowType] using canonical string values.
class CashFlowTypeConverter extends TypeConverter<CashFlowType, String> {
  /// Creates a [CashFlowTypeConverter].
  const CashFlowTypeConverter();

  @override
  CashFlowType fromSql(String fromDb) => CashFlowType.fromWireValue(fromDb);

  @override
  String toSql(CashFlowType value) => value.wireValue;
}

/// Drift converter for [CashFlowRecurrence] using canonical string values.
class CashFlowRecurrenceConverter
    extends TypeConverter<CashFlowRecurrence, String> {
  /// Creates a [CashFlowRecurrenceConverter].
  const CashFlowRecurrenceConverter();

  @override
  CashFlowRecurrence fromSql(String fromDb) =>
      CashFlowRecurrence.fromWireValue(fromDb);

  @override
  String toSql(CashFlowRecurrence value) => value.wireValue;
}

/// Drift converter for [CashFlowStatus] using canonical `snake_case` values.
class CashFlowStatusConverter extends TypeConverter<CashFlowStatus, String> {
  /// Creates a [CashFlowStatusConverter].
  const CashFlowStatusConverter();

  @override
  CashFlowStatus fromSql(String fromDb) => CashFlowStatus.fromWireValue(fromDb);

  @override
  String toSql(CashFlowStatus value) => value.wireValue;
}

/// Drift converter for [CashFlowSourceType] using canonical `snake_case`
/// values.
class CashFlowSourceTypeConverter
    extends TypeConverter<CashFlowSourceType, String> {
  /// Creates a [CashFlowSourceTypeConverter].
  const CashFlowSourceTypeConverter();

  @override
  CashFlowSourceType fromSql(String fromDb) =>
      CashFlowSourceType.fromWireValue(fromDb);

  @override
  String toSql(CashFlowSourceType value) => value.wireValue;
}

/// Drift converter for [FxRateSource] using canonical string values.
class FxRateSourceConverter extends TypeConverter<FxRateSource, String> {
  /// Creates an [FxRateSourceConverter].
  const FxRateSourceConverter();

  @override
  FxRateSource fromSql(String fromDb) => FxRateSource.fromWireValue(fromDb);

  @override
  String toSql(FxRateSource value) => value.wireValue;
}

/// Drift converter for [BaseCurrency] using ISO-4217 uppercase codes.
class BaseCurrencyConverter extends TypeConverter<BaseCurrency, String> {
  /// Creates a [BaseCurrencyConverter].
  const BaseCurrencyConverter();

  @override
  BaseCurrency fromSql(String fromDb) => BaseCurrency.fromCode(fromDb);

  @override
  String toSql(BaseCurrency value) => value.code;
}

/// Drift converter for [AppLocale] using ISO-639-1 language codes.
class AppLocaleConverter extends TypeConverter<AppLocale, String> {
  /// Creates an [AppLocaleConverter].
  const AppLocaleConverter();

  @override
  AppLocale fromSql(String fromDb) => AppLocale.fromLanguageCode(fromDb);

  @override
  String toSql(AppLocale value) => value.languageCode;
}

/// Drift converter for [SyncSessionStatus] using canonical `snake_case` values.
class SyncSessionStatusConverter
    extends TypeConverter<SyncSessionStatus, String> {
  /// Creates a [SyncSessionStatusConverter].
  const SyncSessionStatusConverter();

  @override
  SyncSessionStatus fromSql(String fromDb) =>
      SyncSessionStatus.fromWireValue(fromDb);

  @override
  String toSql(SyncSessionStatus value) => value.wireValue;
}
