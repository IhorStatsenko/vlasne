import 'package:material_ui/material_ui.dart';

/// Semantic financial and status color extension for Vlasne's Material 3 theme.
@immutable
class VlasneColors extends ThemeExtension<VlasneColors> {
  /// Creates a [VlasneColors] palette.
  const VlasneColors({
    required this.income,
    required this.incomeContainer,
    required this.expense,
    required this.expenseContainer,
    required this.transfer,
    required this.transferContainer,
    required this.pending,
    required this.pendingContainer,
    required this.offlineBanner,
    required this.onOfflineBanner,
    required this.cardBorder,
  });

  /// Positive amount, income, and profit text/icon color.
  final Color income;

  /// Soft surface container for income badges and highlights.
  final Color incomeContainer;

  /// Negative amount, expense, and liability color.
  final Color expense;

  /// Soft surface container for expense badges and highlights.
  final Color expenseContainer;

  /// Internal transfer text/icon color.
  final Color transfer;

  /// Soft surface container for transfer badges.
  final Color transferContainer;

  /// Pending confirmation status text/icon color.
  final Color pending;

  /// Soft surface container for pending status badges.
  final Color pendingContainer;

  /// Background color for the offline read-only status banner.
  final Color offlineBanner;

  /// Foreground text and icon color on [offlineBanner].
  final Color onOfflineBanner;

  /// Subtle 1 dp outline used around cards and elevated containers.
  final Color cardBorder;

  /// High-contrast Light palette aligned with the Stitch UI reference.
  static const VlasneColors light = VlasneColors(
    income: Color(0xFF0A7B4F),
    incomeContainer: Color(0xFFD8F3E5),
    expense: Color(0xFFC62828),
    expenseContainer: Color(0xFFFDE2E2),
    transfer: Color(0xFF0369A1),
    transferContainer: Color(0xFFE0F2FE),
    pending: Color(0xFF9A5B00),
    pendingContainer: Color(0xFFFEF3C7),
    offlineBanner: Color(0xFFFEF3C7),
    onOfflineBanner: Color(0xFF78350F),
    cardBorder: Color(0xFFE2E8F0),
  );

  /// High-contrast Dark palette aligned with the Stitch UI reference.
  static const VlasneColors dark = VlasneColors(
    income: Color(0xFF34D399),
    incomeContainer: Color(0xFF0E3828),
    expense: Color(0xFFF87171),
    expenseContainer: Color(0xFF44191D),
    transfer: Color(0xFF38BDF8),
    transferContainer: Color(0xFF0C2E44),
    pending: Color(0xFFFBBF24),
    pendingContainer: Color(0xFF3B2809),
    offlineBanner: Color(0xFF3B2809),
    onOfflineBanner: Color(0xFFFDE68A),
    cardBorder: Color(0xFF24323B),
  );

  @override
  VlasneColors copyWith({
    Color? income,
    Color? incomeContainer,
    Color? expense,
    Color? expenseContainer,
    Color? transfer,
    Color? transferContainer,
    Color? pending,
    Color? pendingContainer,
    Color? offlineBanner,
    Color? onOfflineBanner,
    Color? cardBorder,
  }) {
    return VlasneColors(
      income: income ?? this.income,
      incomeContainer: incomeContainer ?? this.incomeContainer,
      expense: expense ?? this.expense,
      expenseContainer: expenseContainer ?? this.expenseContainer,
      transfer: transfer ?? this.transfer,
      transferContainer: transferContainer ?? this.transferContainer,
      pending: pending ?? this.pending,
      pendingContainer: pendingContainer ?? this.pendingContainer,
      offlineBanner: offlineBanner ?? this.offlineBanner,
      onOfflineBanner: onOfflineBanner ?? this.onOfflineBanner,
      cardBorder: cardBorder ?? this.cardBorder,
    );
  }

  @override
  VlasneColors lerp(covariant ThemeExtension<VlasneColors>? other, double t) {
    if (other is! VlasneColors) return this;
    return VlasneColors(
      income: Color.lerp(income, other.income, t)!,
      incomeContainer: Color.lerp(incomeContainer, other.incomeContainer, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      expenseContainer: Color.lerp(expenseContainer, other.expenseContainer, t)!,
      transfer: Color.lerp(transfer, other.transfer, t)!,
      transferContainer: Color.lerp(
        transferContainer,
        other.transferContainer,
        t,
      )!,
      pending: Color.lerp(pending, other.pending, t)!,
      pendingContainer: Color.lerp(pendingContainer, other.pendingContainer, t)!,
      offlineBanner: Color.lerp(offlineBanner, other.offlineBanner, t)!,
      onOfflineBanner: Color.lerp(onOfflineBanner, other.onOfflineBanner, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
    );
  }
}

/// Convenient [BuildContext] accessor for [VlasneColors] with safe fallback.
extension VlasneColorsContext on BuildContext {
  /// Returns the active [VlasneColors] extension from [Theme], falling back to
  /// [VlasneColors.light] or [VlasneColors.dark] by brightness.
  VlasneColors get vlasneColors {
    final theme = Theme.of(this);
    return theme.extension<VlasneColors>() ??
        (theme.brightness == Brightness.dark
            ? VlasneColors.dark
            : VlasneColors.light);
  }
}
