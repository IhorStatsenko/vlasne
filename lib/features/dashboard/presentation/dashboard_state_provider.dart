import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../accounts/domain/account_models.dart';
import '../../accounts/presentation/accounts_providers.dart';
import '../../cash_flow/domain/cash_flow_models.dart';
import '../../fx_rates/providers/fx_rates_providers.dart';
import '../../transactions/providers/transactions_providers.dart';

/// Capital structure categories represented on the Net Worth dashboard.
enum CapitalCategoryKey {
  liquidAccounts,
  deposits,
  ovdp,
  stocks,
  crypto,
  loans,
}

/// Non-liquid capital bucket entry held in [DashboardState] until future
/// modules (05_xx–07_xx) wire their Drift repositories.
class CapitalCategoryEntry {
  /// Creates a [CapitalCategoryEntry].
  const CapitalCategoryEntry({
    required this.key,
    required this.amountInUah,
    required this.included,
  });

  /// Category identifier.
  final CapitalCategoryKey key;

  /// Baseline net value in UAH (negative for liabilities such as loans).
  final Decimal amountInUah;

  /// Whether this category is included in Net Worth.
  final bool included;

  /// Returns a copy with updated inclusion flag.
  CapitalCategoryEntry copyWith({bool? included}) {
    return CapitalCategoryEntry(
      key: key,
      amountInUah: amountInUah,
      included: included ?? this.included,
    );
  }
}

/// Immutable UI filter state for the Net Worth dashboard.
class DashboardState {
  /// Creates a [DashboardState].
  const DashboardState({
    required this.categories,
    required this.upcomingCashFlow,
    required this.includeLiquidAccounts,
  });

  /// Non-liquid asset/liability categories (`deposits`, `ovdp`, `stocks`,
  /// `crypto`, `loans`).
  final List<CapitalCategoryEntry> categories;

  /// Upcoming cash-flow items for widget AC-6.1.4 (populated by Cash Flow module).
  final List<CashFlowEventModel> upcomingCashFlow;

  /// Whether liquid accounts are included in the Net Worth filter.
  final bool includeLiquidAccounts;

  /// Returns a copy with updated fields.
  DashboardState copyWith({
    List<CapitalCategoryEntry>? categories,
    List<CashFlowEventModel>? upcomingCashFlow,
    bool? includeLiquidAccounts,
  }) {
    return DashboardState(
      categories: categories ?? this.categories,
      upcomingCashFlow: upcomingCashFlow ?? this.upcomingCashFlow,
      includeLiquidAccounts:
          includeLiquidAccounts ?? this.includeLiquidAccounts,
    );
  }
}

/// Manages Net Worth category inclusion filter toggles for the dashboard.
///
/// Base currency and FX source are persisted in Drift via [userSettingsProvider]
/// and liquid account balances/transactions stream from Drift via
/// [watchAccountsProvider] and [recentTransactionsProvider].
class DashboardStateNotifier extends Notifier<DashboardState> {
  @override
  DashboardState build() {
    final categories = <CapitalCategoryEntry>[
      CapitalCategoryEntry(
        key: CapitalCategoryKey.deposits,
        amountInUah: Decimal.zero,
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.ovdp,
        amountInUah: Decimal.zero,
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.stocks,
        amountInUah: Decimal.zero,
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.crypto,
        amountInUah: Decimal.zero,
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.loans,
        amountInUah: Decimal.zero,
        included: true,
      ),
    ];

    return DashboardState(
      categories: categories,
      upcomingCashFlow: const <CashFlowEventModel>[],
      includeLiquidAccounts: true,
    );
  }

  /// Toggles inclusion of a non-liquid [CapitalCategoryKey] or liquid accounts
  /// in the Net Worth filter.
  void toggleCategoryInclusion(CapitalCategoryKey key) {
    if (key == CapitalCategoryKey.liquidAccounts) {
      state = state.copyWith(
        includeLiquidAccounts: !state.includeLiquidAccounts,
      );
      return;
    }

    state = state.copyWith(
      categories: state.categories
          .map(
            (entry) => entry.key == key
                ? entry.copyWith(included: !entry.included)
                : entry,
          )
          .toList(growable: false),
    );
  }

  /// Confirms a pending/planned cash flow event (placeholder until Cash Flow
  /// repository is wired).
  void confirmCashFlowEvent(String eventId) {
    final now = DateTime.now().toUtc();
    state = state.copyWith(
      upcomingCashFlow: state.upcomingCashFlow
          .map(
            (item) => item.id == eventId
                ? item.copyWith(
                    status: CashFlowStatus.completed,
                    updatedAt: now,
                  )
                : item,
          )
          .toList(growable: false),
    );
  }
}

/// Provides reactive dashboard filter state.
final dashboardStateProvider =
    NotifierProvider<DashboardStateNotifier, DashboardState>(
      DashboardStateNotifier.new,
    );

/// Computed breakdown item displayed inside Capital Structure.
class CapitalBreakdownItem {
  /// Creates a [CapitalBreakdownItem].
  const CapitalBreakdownItem({
    required this.key,
    required this.amountInBase,
    required this.equivalentAmount,
    required this.sharePercent,
    required this.included,
  });

  /// Category key.
  final CapitalCategoryKey key;

  /// Converted amount in the active base currency.
  final Decimal amountInBase;

  /// Secondary reference equivalent amount.
  final Decimal equivalentAmount;

  /// Whole-number share percentage of gross positive assets (negative for loans).
  final int sharePercent;

  /// Whether this category is currently included in Net Worth.
  final bool included;
}

/// Recent operation display item (combines paired transfer legs into one
/// human-readable entry).
class RecentOperationItem {
  /// Creates a [RecentOperationItem].
  const RecentOperationItem({
    required this.primaryTransaction,
    this.counterpartyTransaction,
    required this.accountName,
    this.counterpartyAccountName,
  });

  /// Primary transaction record.
  final TransactionModel primaryTransaction;

  /// Optional paired leg when [primaryTransaction] is part of a transfer.
  final TransactionModel? counterpartyTransaction;

  /// Display name of the primary account.
  final String accountName;

  /// Display name of the counterparty account for transfers.
  final String? counterpartyAccountName;
}

/// Consolidated Net Worth summary derived reactively from Drift-backed
/// [watchAccountsProvider], [recentTransactionsProvider], [baseCurrencyProvider],
/// and [fxConverterProvider].
class DashboardSummary {
  /// Creates a [DashboardSummary].
  const DashboardSummary({
    required this.netWorthInBase,
    required this.equivalentNetWorth,
    required this.secondaryCurrencyCode,
    required this.includedAssetCount,
    required this.totalAssetCount,
    required this.breakdown,
    required this.recentOperations,
  });

  /// Total Net Worth in active [baseCurrencyProvider].
  final Decimal netWorthInBase;

  /// Equivalent Net Worth in [secondaryCurrencyCode].
  final Decimal equivalentNetWorth;

  /// Secondary currency code (`UAH` or `USD`).
  final String secondaryCurrencyCode;

  /// Count of currently included assets/categories.
  final int includedAssetCount;

  /// Total number of assets/categories available for inclusion.
  final int totalAssetCount;

  /// Capital breakdown rows across all 6 categories.
  final List<CapitalBreakdownItem> breakdown;

  /// Up to 4 most recent operations (with paired transfers collapsed once).
  final List<RecentOperationItem> recentOperations;
}

/// Reactive provider computing Net Worth, Capital Structure, and Recent
/// Operations using exact [Decimal] arithmetic from live Drift streams.
final dashboardSummaryProvider = Provider<DashboardSummary>((Ref ref) {
  final dashboard = ref.watch(dashboardStateProvider);
  final baseCurrency = ref.watch(baseCurrencyProvider);
  final allAccounts = ref.watch(watchAccountsProvider).value ?? const [];
  final recentTx = ref.watch(recentTransactionsProvider).value ?? const [];
  final fxConverter = ref.watch(fxConverterProvider);

  final baseCode = baseCurrency.code;
  final secondaryCode = FxConversionUtils.secondaryCurrencyFor(
    primaryCurrency: baseCode,
    baseCurrency: baseCurrency,
  );
  // Use live FX converter rates; fallback to 1:1 when quotes are not loaded yet
  // so no hardcoded stale market rate leaks into persisted calculations.
  final usdToUah = fxConverter?.usdToUah ?? Decimal.one;
  final eurToUah = fxConverter?.eurToUah ?? Decimal.one;

  final accountsById = <String, AccountModel>{
    for (final account in allAccounts) account.id: account,
  };
  final activeAccounts = allAccounts
      .where((a) => !a.isArchived)
      .toList(growable: false);

  var liquidAssetsUah = Decimal.zero;
  var creditCardLiabilitiesUah = Decimal.zero;
  var includedAccountsCount = 0;
  for (final account in activeAccounts) {
    if (account.includeInNetWorth) {
      includedAccountsCount++;
      if (dashboard.includeLiquidAccounts) {
        final convertedUah = FxConversionUtils.convert(
          amount: account.balance,
          fromCurrency: account.currencyCode,
          toCurrency: 'UAH',
          usdToUah: usdToUah,
          eurToUah: eurToUah,
        );
        if (account.accountType == AccountType.creditCard &&
            account.balance < Decimal.zero) {
          creditCardLiabilitiesUah = DecimalUtils.add(
            creditCardLiabilitiesUah,
            convertedUah,
          );
        } else {
          liquidAssetsUah = DecimalUtils.add(liquidAssetsUah, convertedUah);
        }
      }
    }
  }

  final rawEntries = <CapitalCategoryEntry>[
    CapitalCategoryEntry(
      key: CapitalCategoryKey.liquidAccounts,
      amountInUah: liquidAssetsUah,
      included: dashboard.includeLiquidAccounts,
    ),
    ...dashboard.categories.map((entry) {
      if (entry.key == CapitalCategoryKey.loans) {
        return CapitalCategoryEntry(
          key: entry.key,
          amountInUah: DecimalUtils.add(
            entry.amountInUah,
            creditCardLiabilitiesUah,
          ),
          included: entry.included,
        );
      }
      return entry;
    }),
  ];

  var includedNonLiquidCount = 0;
  var grossPositiveUah = Decimal.zero;
  var netWorthUah = Decimal.zero;
  for (final entry in rawEntries) {
    if (entry.key != CapitalCategoryKey.liquidAccounts && entry.included) {
      includedNonLiquidCount++;
    }
    if (entry.included) {
      netWorthUah = DecimalUtils.add(netWorthUah, entry.amountInUah);
      if (entry.amountInUah > Decimal.zero) {
        grossPositiveUah = DecimalUtils.add(
          grossPositiveUah,
          entry.amountInUah,
        );
      }
    }
  }

  final breakdown = rawEntries.map((entry) {
    final amountInBase = FxConversionUtils.convert(
      amount: entry.amountInUah,
      fromCurrency: 'UAH',
      toCurrency: baseCode,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
    );
    final equivalentAmount = FxConversionUtils.convert(
      amount: entry.amountInUah,
      fromCurrency: 'UAH',
      toCurrency: secondaryCode,
      usdToUah: usdToUah,
      eurToUah: eurToUah,
    );

    var sharePercent = 0;
    if (entry.included && grossPositiveUah > Decimal.zero) {
      final ratio = DecimalUtils.divide(
        DecimalUtils.multiply(entry.amountInUah, Decimal.fromInt(100)),
        grossPositiveUah,
        scale: 0,
      );
      sharePercent = ratio.toBigInt().toInt();
    }

    return CapitalBreakdownItem(
      key: entry.key,
      amountInBase: amountInBase,
      equivalentAmount: equivalentAmount,
      sharePercent: sharePercent,
      included: entry.included,
    );
  }).toList(growable: false);

  final netWorthInBase = FxConversionUtils.convert(
    amount: netWorthUah,
    fromCurrency: 'UAH',
    toCurrency: baseCode,
    usdToUah: usdToUah,
    eurToUah: eurToUah,
  );
  final equivalentNetWorth = FxConversionUtils.convert(
    amount: netWorthUah,
    fromCurrency: 'UAH',
    toCurrency: secondaryCode,
    usdToUah: usdToUah,
    eurToUah: eurToUah,
  );

  // Collapse paired transfer legs into a single RecentOperationItem while
  // preserving newest-first chronological ordering.
  final seenGroups = <String>{};
  final recent = <RecentOperationItem>[];

  for (final tx in recentTx) {
    if (tx.type == TransactionType.transferIn && tx.transferGroupId != null) {
      continue;
    }
    if (tx.transferGroupId != null && !seenGroups.add(tx.transferGroupId!)) {
      continue;
    }

    TransactionModel? pairedLeg;
    if (tx.linkedTransactionId != null) {
      for (final candidate in recentTx) {
        if (candidate.id == tx.linkedTransactionId) {
          pairedLeg = candidate;
          break;
        }
      }
    }

    final primaryAccount = accountsById[tx.accountId];
    final counterpartyAccount = tx.counterpartyAccountId == null
        ? null
        : accountsById[tx.counterpartyAccountId!];

    recent.add(
      RecentOperationItem(
        primaryTransaction: tx,
        counterpartyTransaction: pairedLeg,
        accountName: primaryAccount?.name ?? tx.accountId,
        counterpartyAccountName: counterpartyAccount?.name,
      ),
    );
    if (recent.length >= 4) break;
  }

  return DashboardSummary(
    netWorthInBase: netWorthInBase,
    equivalentNetWorth: equivalentNetWorth,
    secondaryCurrencyCode: secondaryCode,
    includedAssetCount: includedAccountsCount + includedNonLiquidCount,
    totalAssetCount: activeAccounts.length + dashboard.categories.length,
    breakdown: breakdown,
    recentOperations: recent,
  );
});
