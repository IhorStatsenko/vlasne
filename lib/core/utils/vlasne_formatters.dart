import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../models/enums.dart';
import '../theme/vlasne_colors.dart';
import '../widgets/money_amount_text.dart';
import 'decimal_utils.dart';

/// Shared UI localization and formatting helpers for Vlasne domain enums and
/// transaction metadata.
abstract final class VlasneFormatters {
  /// Returns the localized label for an [AccountType].
  static String accountTypeLabel(AppLocalizations l10n, AccountType type) {
    return switch (type) {
      AccountType.cash => l10n.accountTypeCash,
      AccountType.debitCard => l10n.accountTypeDebitCard,
      AccountType.creditCard => l10n.accountTypeCreditCard,
      AccountType.bankAccount => l10n.accountTypeBankAccount,
      AccountType.other => l10n.accountTypeOther,
    };
  }

  /// Returns the localized plural section header label for an [AccountType]
  /// group on the Accounts screen.
  static String accountGroupLabel(AppLocalizations l10n, AccountType type) {
    return switch (type) {
      AccountType.cash => l10n.accountsGroupCash,
      AccountType.debitCard => l10n.accountsGroupDebitCards,
      AccountType.creditCard => l10n.accountsGroupCreditCards,
      AccountType.bankAccount => l10n.accountsGroupBankAccounts,
      AccountType.other => l10n.accountsGroupOther,
    };
  }

  /// Returns the localized list of suggested account names for [type].
  static List<String> accountNameSuggestions(
    AppLocalizations l10n,
    AccountType type,
  ) {
    final raw = switch (type) {
      AccountType.cash => l10n.accountNameSuggestionsCash,
      AccountType.debitCard => l10n.accountNameSuggestionsDebitCard,
      AccountType.creditCard => l10n.accountNameSuggestionsCreditCard,
      AccountType.bankAccount => l10n.accountNameSuggestionsBankAccount,
      AccountType.other => l10n.accountNameSuggestionsOther,
    };
    return raw
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList(growable: false);
  }

  /// Returns the Material icon for an [AccountType].
  static IconData accountTypeIcon(AccountType type) {
    return switch (type) {
      AccountType.cash => Icons.payments_outlined,
      AccountType.debitCard => Icons.credit_card_outlined,
      AccountType.creditCard => Icons.credit_score_outlined,
      AccountType.bankAccount => Icons.account_balance_outlined,
      AccountType.other => Icons.savings_outlined,
    };
  }

  /// Returns the localized label for an [FxRateSource].
  static String fxSourceLabel(AppLocalizations l10n, FxRateSource source) {
    return switch (source) {
      FxRateSource.nbu => l10n.fxSourceNbu,
      FxRateSource.monobank => l10n.fxSourceMonobank,
      FxRateSource.privatbank => l10n.fxSourcePrivatbank,
    };
  }

  /// Returns the semantic [MoneyTone] for a [TransactionType].
  static MoneyTone transactionTone(TransactionType type, Decimal signedDelta) {
    return switch (type) {
      TransactionType.income => MoneyTone.income,
      TransactionType.expense => MoneyTone.expense,
      TransactionType.transferOut || TransactionType.transferIn =>
        MoneyTone.transfer,
      TransactionType.balanceAdjustment => signedDelta >= Decimal.zero
          ? MoneyTone.income
          : MoneyTone.expense,
    };
  }

  /// Returns the Material icon for a [TransactionType].
  static IconData transactionIcon(TransactionType type) {
    return switch (type) {
      TransactionType.income => Icons.south_west_rounded,
      TransactionType.expense => Icons.north_east_rounded,
      TransactionType.balanceAdjustment => Icons.tune_rounded,
      TransactionType.transferOut || TransactionType.transferIn =>
        Icons.swap_horiz_rounded,
    };
  }

  /// Returns the semantic container background and foreground colors for a
  /// transaction badge icon.
  static ({Color background, Color foreground}) transactionBadgeColors(
    BuildContext context,
    TransactionType type,
  ) {
    final colors = context.vlasneColors;
    final theme = Theme.of(context);
    return switch (type) {
      TransactionType.income => (
          background: colors.incomeContainer,
          foreground: colors.income,
        ),
      TransactionType.expense => (
          background: colors.expenseContainer,
          foreground: colors.expense,
        ),
      TransactionType.transferOut || TransactionType.transferIn => (
          background: colors.transferContainer,
          foreground: colors.transfer,
        ),
      TransactionType.balanceAdjustment => (
          background: theme.colorScheme.surfaceContainer,
          foreground: theme.colorScheme.onSurfaceVariant,
        ),
    };
  }

  /// Formats a [Decimal] amount with currency code for inline labels.
  static String formatInlineAmount(Decimal amount, String currencyCode) {
    return '${DecimalUtils.toFixedString(amount)} $currencyCode';
  }

  /// Formats a short localized date label (e.g. `14 груд.` / `Dec 14`).
  static String formatShortDate(BuildContext context, DateTime date) {
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat.MMMd(locale).format(date.toLocal());
  }

  /// Formats an `ISO-8601` `YYYY-MM-DD` scheduled date string cleanly.
  static String formatScheduledDate(BuildContext context, String rawDate) {
    final parsed = DateTime.tryParse(rawDate);
    if (parsed == null) return rawDate;
    return formatShortDate(context, parsed);
  }

  /// Formats a time-of-day string (`HH:mm`).
  static String formatTime(BuildContext context, DateTime dateTime) {
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat.Hm(locale).format(dateTime.toLocal());
  }
}
