import 'package:decimal/decimal.dart';

import '../../../core/models/enums.dart';
import '../../../core/utils/decimal_utils.dart';
import 'account_models.dart';

/// Exception thrown when an account balance violates domain constraints:
/// - Non-credit accounts (`cash`, `debit_card`, `bank_account`, `other`) must
///   maintain `balance >= 0`.
/// - Credit cards (`credit_card`) with a positive [creditLimit] must maintain
///   `balance >= -creditLimit`.
class AccountBalanceConstraintException implements Exception {
  /// Creates an [AccountBalanceConstraintException].
  const AccountBalanceConstraintException({
    required this.accountType,
    required this.attemptedBalance,
    this.creditLimit,
    this.currencyCode,
  });

  /// Type of the account whose balance constraint failed.
  final AccountType accountType;

  /// Resulting balance that violated the constraint.
  final Decimal attemptedBalance;

  /// Optional positive credit limit for `credit_card` accounts.
  final Decimal? creditLimit;

  /// Optional ISO currency code for formatting messages.
  final String? currencyCode;

  /// Whether this failure represents exceeding a credit card limit.
  bool get isCreditLimitExceeded =>
      accountType == AccountType.creditCard &&
      creditLimit != null &&
      creditLimit! > Decimal.zero;

  @override
  String toString() {
    if (isCreditLimitExceeded) {
      return 'Balance $attemptedBalance exceeds credit limit -$creditLimit.';
    }
    return 'Balance for ${accountType.wireValue} cannot be negative '
        '(attempted $attemptedBalance).';
  }
}

/// Threshold buckets for credit card limit utilization.
enum CreditUtilizationLevel {
  /// Utilization `<= 75%`.
  normal,

  /// Utilization `> 75%` and `<= 90%`.
  warning,

  /// Utilization `> 90%`.
  critical,
}

/// Domain rules and pure helpers for liquid accounts, card masking, and
/// credit card grace period calculations.
abstract final class AccountRules {
  /// Default presets for the optional `Bank / Service` autocomplete field.
  static const List<String> bankServicePresets = <String>[
    'Monobank',
    'ПриватБанк',
    'ПУМБ',
    'А-Банк',
    'Sense Bank',
    'Райффайзен',
    'Ощадбанк',
    'УкрСиббанк',
    'Укргазбанк',
    'Кредобанк',
    'Universal Bank',
    'Revolut',
    'Wise',
    'Payoneer',
  ];

  /// Returns `true` when [type] is a card account that supports `cardLast4`.
  static bool supportsCardNumber(AccountType type) =>
      type == AccountType.debitCard || type == AccountType.creditCard;

  /// Returns `true` when [type] supports an optional `bankName` field.
  static bool supportsBankName(AccountType type) =>
      type == AccountType.debitCard ||
      type == AccountType.creditCard ||
      type == AccountType.bankAccount;

  /// Trims [rawInput] and returns `null` when empty.
  static String? normalizeBankName(String? rawInput) {
    if (rawInput == null) return null;
    final trimmed = rawInput.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Combines [presets] and [customValues], trimming whitespace and
  /// deduplicating case-insensitively while preserving the first occurrence.
  static List<String> mergeUniqueSuggestions(
    Iterable<String> presets,
    Iterable<String> customValues,
  ) {
    final seen = <String>{};
    final result = <String>[];

    void addCandidate(String raw) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) return;
      final key = trimmed.toLowerCase();
      if (seen.add(key)) {
        result.add(trimmed);
      }
    }

    for (final preset in presets) {
      addCandidate(preset);
    }
    for (final custom in customValues) {
      addCandidate(custom);
    }

    return List<String>.unmodifiable(result);
  }

  /// Computes exact progress percentages and a clamped `0.0..1.0` fill factor
  /// using [Decimal] arithmetic only.
  static ({Decimal rawPercentage, Decimal displayPercentage, double fillFraction})
      computeProgress({
    required Decimal current,
    required Decimal target,
  }) {
    if (target <= Decimal.zero || current <= Decimal.zero) {
      return (
        rawPercentage: Decimal.zero,
        displayPercentage: Decimal.zero,
        fillFraction: 0.0,
      );
    }
    final ratio = DecimalUtils.divide(current, target, scale: 6);
    final rawPercentage = DecimalUtils.multiply(ratio, Decimal.fromInt(100));
    final displayPercentage = DecimalUtils.round(rawPercentage, scale: 0);
    final clamped = ratio > Decimal.one ? Decimal.one : ratio;
    return (
      rawPercentage: rawPercentage,
      displayPercentage: displayPercentage,
      fillFraction: clamped.toDouble(),
    );
  }

  /// Classifies a credit card utilization [rawPercentage] into color buckets:
  /// `<= 75%` ([CreditUtilizationLevel.normal]), `> 75% && <= 90%`
  /// ([CreditUtilizationLevel.warning]), `> 90%`
  /// ([CreditUtilizationLevel.critical]).
  static CreditUtilizationLevel creditUtilizationLevel(Decimal rawPercentage) {
    if (rawPercentage > Decimal.fromInt(90)) {
      return CreditUtilizationLevel.critical;
    }
    if (rawPercentage > Decimal.fromInt(75)) {
      return CreditUtilizationLevel.warning;
    }
    return CreditUtilizationLevel.normal;
  }

  /// Extracts strictly the last 4 digits from [rawInput], ignoring spaces and
  /// other non-digit characters.
  ///
  /// Returns `null` when [rawInput] is `null` or contains no digits.
  /// Throws [ArgumentError] when 1–3 digits are provided.
  static String? extractCardLast4(String? rawInput) {
    if (rawInput == null) return null;
    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) return null;

    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return null;
    if (digits.length < 4) {
      throw ArgumentError.value(
        rawInput,
        'cardNumber',
        'Card number must contain at least 4 digits.',
      );
    }
    return digits.substring(digits.length - 4);
  }

  /// Returns `true` when [rawInput] is empty or contains at least 4 digits.
  static bool isValidCardNumberInput(String? rawInput) {
    if (rawInput == null || rawInput.trim().isEmpty) return true;
    final digits = rawInput.replaceAll(RegExp(r'\D'), '');
    return digits.length >= 4;
  }

  /// Formats [last4] as a masked card number string (`**** **** **** 1234`).
  static String formatMaskedCardNumber(String last4) {
    return '**** **** **** $last4';
  }

  /// Checks whether [balance] satisfies the domain constraint for
  /// [accountType] and optional [creditLimit].
  static bool isBalanceValid({
    required AccountType accountType,
    required Decimal balance,
    Decimal? creditLimit,
  }) {
    final rounded = DecimalUtils.round(balance);
    if (accountType == AccountType.creditCard) {
      if (creditLimit != null && creditLimit > Decimal.zero) {
        final roundedLimit = DecimalUtils.round(creditLimit);
        return rounded >= -roundedLimit;
      }
      return true;
    }
    return rounded >= Decimal.zero;
  }

  /// Throws [AccountBalanceConstraintException] if [balance] violates the
  /// constraint for [accountType] and optional [creditLimit].
  static void assertBalanceValid({
    required AccountType accountType,
    required Decimal balance,
    Decimal? creditLimit,
    String? currencyCode,
  }) {
    if (!isBalanceValid(
      accountType: accountType,
      balance: balance,
      creditLimit: creditLimit,
    )) {
      throw AccountBalanceConstraintException(
        accountType: accountType,
        attemptedBalance: DecimalUtils.round(balance),
        creditLimit: creditLimit == null
            ? null
            : DecimalUtils.round(creditLimit),
        currencyCode: currencyCode,
      );
    }
  }

  /// Finds the earliest transaction date where a `credit_card` entered debt
  /// (balance `< 0`) and returns `earliestDebtDate + gracePeriodDays`.
  ///
  /// Falls back to [now] (defaults to `DateTime.now()`) when no transactions
  /// are recorded yet.
  static DateTime computeGracePeriodEndDate({
    required AccountModel account,
    required List<TransactionModel> transactions,
    DateTime? now,
  }) {
    final days = account.gracePeriodDays ?? 0;
    final referenceNow = (now ?? DateTime.now()).toLocal();

    if (account.balance >= Decimal.zero || transactions.isEmpty) {
      return referenceNow.add(Duration(days: days));
    }

    // Sort newest-first so we can reconstruct running balances backwards from
    // the current negative balance accurately even with opening balances.
    final sorted = List<TransactionModel>.of(transactions)
      ..sort((a, b) {
        final byOccurred = b.occurredAt.compareTo(a.occurredAt);
        if (byOccurred != 0) return byOccurred;
        return b.createdAt.compareTo(a.createdAt);
      });

    var runningBalance = account.balance;
    DateTime earliestDebtDate = sorted.first.occurredAt.toLocal();

    for (final tx in sorted) {
      if (runningBalance < Decimal.zero) {
        earliestDebtDate = tx.occurredAt.toLocal();
      }
      final balanceBefore = DecimalUtils.subtract(
        runningBalance,
        tx.signedDelta,
      );
      if (balanceBefore >= Decimal.zero && runningBalance < Decimal.zero) {
        earliestDebtDate = tx.occurredAt.toLocal();
        break;
      }
      runningBalance = balanceBefore;
    }

    return earliestDebtDate.add(Duration(days: days));
  }

  /// Formats [date] as `DD.MM` (zero-padded day and month).
  static String formatDayMonth(DateTime date) {
    final local = date.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    return '$day.$month';
  }
}
