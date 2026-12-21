import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/enums.dart';
import '../../../core/utils/decimal_utils.dart';
import '../../../core/utils/fx_conversion_utils.dart';
import '../../accounts/domain/account_models.dart';
import '../../accounts/presentation/accounts_state_provider.dart';
import '../../cash_flow/domain/cash_flow_models.dart';
import '../../fx_rates/providers/fx_rates_providers.dart';

/// Capital structure categories represented on the Net Worth dashboard.
enum CapitalCategoryKey {
  liquidAccounts,
  deposits,
  ovdp,
  stocks,
  crypto,
  loans,
}

/// Exchange rate quotes for a specific [FxRateSource] against `UAH`.
class FxSourceQuote {
  /// Creates an [FxSourceQuote].
  const FxSourceQuote({
    required this.source,
    required this.usdRate,
    required this.eurRate,
    this.usdBuyRate,
    this.usdSellRate,
    this.eurBuyRate,
    this.eurSellRate,
    required this.updatedAt,
  });

  /// Rate provider (`nbu`, `monobank`, `privatbank`).
  final FxRateSource source;

  /// Effective USD/UAH rate used for Net Worth conversion.
  final Decimal usdRate;

  /// Effective EUR/UAH rate used for Net Worth conversion.
  final Decimal eurRate;

  /// Optional bank buy rate for USD/UAH.
  final Decimal? usdBuyRate;

  /// Optional bank sell rate for USD/UAH.
  final Decimal? usdSellRate;

  /// Optional bank buy rate for EUR/UAH.
  final Decimal? eurBuyRate;

  /// Optional bank sell rate for EUR/UAH.
  final Decimal? eurSellRate;

  /// Timestamp when these rates were fetched/updated.
  final DateTime updatedAt;
}

/// Sample non-liquid capital bucket entry held in [DashboardState] until
/// Blocks 04–06 repositories are wired.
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

/// Immutable state for the Net Worth dashboard.
class DashboardState {
  /// Creates a [DashboardState].
  const DashboardState({
    required this.baseCurrency,
    required this.fxSource,
    required this.quotesBySource,
    required this.categories,
    required this.upcomingCashFlow,
    required this.includeLiquidAccounts,
    required this.lastRefreshedAt,
  });

  /// Active base currency (`UAH`, `USD`, or `EUR`).
  final BaseCurrency baseCurrency;

  /// Active FX rate source (`nbu`, `monobank`, or `privatbank`).
  final FxRateSource fxSource;

  /// Sample/cached exchange rates keyed by [FxRateSource].
  final Map<FxRateSource, FxSourceQuote> quotesBySource;

  /// Non-liquid asset/liability categories (`deposits`, `ovdp`, `stocks`,
  /// `crypto`, `loans`).
  final List<CapitalCategoryEntry> categories;

  /// Sample upcoming cash-flow items for widget AC-6.1.4.
  final List<CashFlowEventModel> upcomingCashFlow;

  /// Whether liquid accounts are included in the Net Worth filter.
  final bool includeLiquidAccounts;

  /// Timestamp of the last manual or initial refresh.
  final DateTime lastRefreshedAt;

  /// Active quote for the currently selected [fxSource].
  FxSourceQuote get activeQuote => quotesBySource[fxSource]!;

  /// Active `USD -> UAH` conversion rate.
  Decimal get usdToUah => activeQuote.usdRate;

  /// Active `EUR -> UAH` conversion rate.
  Decimal get eurToUah => activeQuote.eurRate;

  /// Returns a copy with updated fields.
  DashboardState copyWith({
    BaseCurrency? baseCurrency,
    FxRateSource? fxSource,
    Map<FxRateSource, FxSourceQuote>? quotesBySource,
    List<CapitalCategoryEntry>? categories,
    List<CashFlowEventModel>? upcomingCashFlow,
    bool? includeLiquidAccounts,
    DateTime? lastRefreshedAt,
  }) {
    return DashboardState(
      baseCurrency: baseCurrency ?? this.baseCurrency,
      fxSource: fxSource ?? this.fxSource,
      quotesBySource: quotesBySource ?? this.quotesBySource,
      categories: categories ?? this.categories,
      upcomingCashFlow: upcomingCashFlow ?? this.upcomingCashFlow,
      includeLiquidAccounts:
          includeLiquidAccounts ?? this.includeLiquidAccounts,
      lastRefreshedAt: lastRefreshedAt ?? this.lastRefreshedAt,
    );
  }
}

/// Manages dashboard base currency, FX rate source, asset inclusion filter,
/// and sample upcoming cash-flow confirmation until repositories are wired.
class DashboardStateNotifier extends Notifier<DashboardState> {
  @override
  DashboardState build() {
    final now = DateTime.utc(2026, 12, 19, 11, 54);

    final quotes = <FxRateSource, FxSourceQuote>{
      FxRateSource.nbu: FxSourceQuote(
        source: FxRateSource.nbu,
        usdRate: DecimalUtils.parse('41.50'),
        eurRate: DecimalUtils.parse('44.85'),
        updatedAt: now,
      ),
      FxRateSource.monobank: FxSourceQuote(
        source: FxRateSource.monobank,
        usdRate: DecimalUtils.parse('41.65'),
        eurRate: DecimalUtils.parse('45.05'),
        usdBuyRate: DecimalUtils.parse('41.40'),
        usdSellRate: DecimalUtils.parse('41.90'),
        eurBuyRate: DecimalUtils.parse('44.75'),
        eurSellRate: DecimalUtils.parse('45.35'),
        updatedAt: now,
      ),
      FxRateSource.privatbank: FxSourceQuote(
        source: FxRateSource.privatbank,
        usdRate: DecimalUtils.parse('41.60'),
        eurRate: DecimalUtils.parse('45.00'),
        usdBuyRate: DecimalUtils.parse('41.30'),
        usdSellRate: DecimalUtils.parse('41.90'),
        eurBuyRate: DecimalUtils.parse('44.65'),
        eurSellRate: DecimalUtils.parse('45.35'),
        updatedAt: now,
      ),
    };

    final categories = <CapitalCategoryEntry>[
      CapitalCategoryEntry(
        key: CapitalCategoryKey.deposits,
        amountInUah: DecimalUtils.parse('365432.00'),
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.ovdp,
        amountInUah: DecimalUtils.parse('324829.00'),
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.stocks,
        amountInUah: DecimalUtils.parse('304527.00'),
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.crypto,
        amountInUah: DecimalUtils.parse('223320.00'),
        included: true,
      ),
      CapitalCategoryEntry(
        key: CapitalCategoryKey.loans,
        amountInUah: DecimalUtils.parse('-40604.00'),
        included: true,
      ),
    ];

    final upcoming = <CashFlowEventModel>[
      CashFlowEventModel(
        id: '44444444-4444-4444-8444-444444444401',
        title: 'Kyiv Apartment Rent',
        type: CashFlowType.expense,
        amount: DecimalUtils.parse('1200.00'),
        currencyCode: 'USD',
        scheduledDate: '2026-12-15',
        status: CashFlowStatus.pendingConfirmation,
        targetAccountId: '11111111-1111-4111-8111-111111111101',
        note: 'Monobank Black',
        createdAt: now,
        updatedAt: now,
      ),
      CashFlowEventModel(
        id: '44444444-4444-4444-8444-444444444402',
        title: 'OVDP Coupon Payout',
        type: CashFlowType.income,
        amount: DecimalUtils.parse('14500.00'),
        currencyCode: 'UAH',
        scheduledDate: '2026-12-18',
        status: CashFlowStatus.planned,
        sourceType: CashFlowSourceType.ovdpCoupon,
        targetAccountId: '11111111-1111-4111-8111-111111111103',
        note: 'PrivatBank Platinum',
        createdAt: now,
        updatedAt: now,
      ),
      CashFlowEventModel(
        id: '44444444-4444-4444-8444-444444444403',
        title: 'Єдиний податок (ФОП)',
        type: CashFlowType.expense,
        amount: DecimalUtils.parse('8200.00'),
        currencyCode: 'UAH',
        scheduledDate: '2026-12-20',
        status: CashFlowStatus.planned,
        targetAccountId: '11111111-1111-4111-8111-111111111106',
        note: 'Tax Reserve (ФОП)',
        createdAt: now,
        updatedAt: now,
      ),
      CashFlowEventModel(
        id: '44444444-4444-4444-8444-444444444404',
        title: 'Deposit Monthly Interest',
        type: CashFlowType.income,
        amount: DecimalUtils.parse('2850.00'),
        currencyCode: 'UAH',
        scheduledDate: '2026-12-25',
        status: CashFlowStatus.planned,
        sourceType: CashFlowSourceType.depositInterest,
        targetAccountId: '11111111-1111-4111-8111-111111111101',
        note: 'Monobank Black',
        createdAt: now,
        updatedAt: now,
      ),
    ];

    return DashboardState(
      baseCurrency: BaseCurrency.usd,
      fxSource: FxRateSource.nbu,
      quotesBySource: quotes,
      categories: categories,
      upcomingCashFlow: upcoming,
      includeLiquidAccounts: true,
      lastRefreshedAt: now,
    );
  }

  /// Switches the consolidated dashboard [BaseCurrency].
  void setBaseCurrency(BaseCurrency currency) {
    state = state.copyWith(baseCurrency: currency);
  }

  /// Switches the active [FxRateSource].
  void setFxSource(FxRateSource source) {
    state = state.copyWith(fxSource: source);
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

  /// Confirms a pending/planned cash flow event in-memory for preview.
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

  /// Simulates refreshing market FX quotes.
  Future<void> refreshRates() async {
    final now = DateTime.now().toUtc();
    final updatedQuotes = <FxRateSource, FxSourceQuote>{
      for (final entry in state.quotesBySource.entries)
        entry.key: FxSourceQuote(
          source: entry.value.source,
          usdRate: entry.value.usdRate,
          eurRate: entry.value.eurRate,
          usdBuyRate: entry.value.usdBuyRate,
          usdSellRate: entry.value.usdSellRate,
          eurBuyRate: entry.value.eurBuyRate,
          eurSellRate: entry.value.eurSellRate,
          updatedAt: now,
        ),
    };
    state = state.copyWith(
      quotesBySource: updatedQuotes,
      lastRefreshedAt: now,
    );
  }
}

/// Provides reactive dashboard UI state.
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

/// Consolidated Net Worth summary derived reactively from [dashboardStateProvider]
/// and [accountsStateProvider].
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

  /// Total Net Worth in active [DashboardState.baseCurrency].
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
/// Operations using exact [Decimal] arithmetic.
final dashboardSummaryProvider = Provider<DashboardSummary>((ref) {
  final dashboard = ref.watch(dashboardStateProvider);
  final accountsState = ref.watch(accountsStateProvider);
  final fxConverter = ref.watch(fxConverterProvider);

  final baseCode = dashboard.baseCurrency.code;
  final secondaryCode = FxConversionUtils.secondaryCurrencyFor(
    primaryCurrency: baseCode,
    baseCurrency: dashboard.baseCurrency,
  );
  final usdToUah = fxConverter?.usdToUah ?? dashboard.usdToUah;
  final eurToUah = fxConverter?.eurToUah ?? dashboard.eurToUah;

  final activeAccounts = accountsState.activeAccounts;
  var liquidUah = Decimal.zero;
  var includedAccountsCount = 0;
  for (final account in activeAccounts) {
    if (account.includeInNetWorth) {
      includedAccountsCount++;
      if (dashboard.includeLiquidAccounts) {
        liquidUah = DecimalUtils.add(
          liquidUah,
          FxConversionUtils.convert(
            amount: account.balance,
            fromCurrency: account.currencyCode,
            toCurrency: 'UAH',
            usdToUah: usdToUah,
            eurToUah: eurToUah,
          ),
        );
      }
    }
  }

  final rawEntries = <CapitalCategoryEntry>[
    CapitalCategoryEntry(
      key: CapitalCategoryKey.liquidAccounts,
      amountInUah: liquidUah,
      included: dashboard.includeLiquidAccounts,
    ),
    ...dashboard.categories,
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
  final sortedTx = [...accountsState.transactions]
    ..sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
  final seenGroups = <String>{};
  final recent = <RecentOperationItem>[];

  for (final tx in sortedTx) {
    if (tx.type == TransactionType.transferIn && tx.transferGroupId != null) {
      continue;
    }
    if (tx.transferGroupId != null && !seenGroups.add(tx.transferGroupId!)) {
      continue;
    }

    TransactionModel? pairedLeg;
    if (tx.linkedTransactionId != null) {
      for (final candidate in sortedTx) {
        if (candidate.id == tx.linkedTransactionId) {
          pairedLeg = candidate;
          break;
        }
      }
    }

    final primaryAccount = accountsState.findAccountById(tx.accountId);
    final counterpartyAccount = accountsState.findAccountById(
      tx.counterpartyAccountId,
    );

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
