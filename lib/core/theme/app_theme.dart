import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';
import 'vlasne_colors.dart';

/// Material 3 theme factory for Vlasne (Light and Dark modes).
abstract final class AppTheme {
  /// Primary brand seed color (deep petrol teal) from Stitch UI reference.
  static const Color seedColor = Color(0xFF0F4C5C);

  /// Light Material 3 theme with [VlasneColors.light] extension.
  static ThemeData light() {
    const colors = VlasneColors.light;
    final baseScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
    );
    final colorScheme = baseScheme.copyWith(
      primary: seedColor,
      primaryContainer: const Color(0xFFD6EEF2),
      onPrimaryContainer: const Color(0xFF072933),
      surface: const Color(0xFFF6F8FA),
      surfaceContainerLowest: const Color(0xFFFFFFFF),
      surfaceContainerLow: const Color(0xFFFFFFFF),
      surfaceContainer: const Color(0xFFF1F5F9),
      surfaceContainerHigh: const Color(0xFFE8EEF3),
      outline: const Color(0xFFCBD5E1),
      outlineVariant: colors.cardBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      vlasneColors: colors,
      cardColor: const Color(0xFFFFFFFF),
      inputFillColor: const Color(0xFFF8FAFC),
    );
  }

  /// Dark Material 3 theme with [VlasneColors.dark] extension.
  static ThemeData dark() {
    const colors = VlasneColors.dark;
    final baseScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );
    final colorScheme = baseScheme.copyWith(
      primary: const Color(0xFF5FD3E3),
      onPrimary: const Color(0xFF04262E),
      primaryContainer: const Color(0xFF0B3A47),
      onPrimaryContainer: const Color(0xFFC5F2FA),
      surface: const Color(0xFF0D1317),
      surfaceContainerLowest: const Color(0xFF090E11),
      surfaceContainerLow: const Color(0xFF141C22),
      surfaceContainer: const Color(0xFF182229),
      surfaceContainerHigh: const Color(0xFF202C35),
      outline: const Color(0xFF33444F),
      outlineVariant: colors.cardBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      vlasneColors: colors,
      cardColor: const Color(0xFF141C22),
      inputFillColor: const Color(0xFF182229),
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required VlasneColors vlasneColors,
    required Color cardColor,
    required Color inputFillColor,
  }) {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(VlasneRadii.input),
      borderSide: BorderSide(color: colorScheme.outlineVariant),
    );
    final focusedInputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(VlasneRadii.input),
      borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
    );
    final errorInputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(VlasneRadii.input),
      borderSide: BorderSide(color: colorScheme.error),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: <ThemeExtension<dynamic>>[vlasneColors],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VlasneRadii.card),
          side: BorderSide(color: vlasneColors.cardBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputFillColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: VlasneSpacing.lg,
          vertical: VlasneSpacing.md,
        ),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: focusedInputBorder,
        errorBorder: errorInputBorder,
        focusedErrorBorder: errorInputBorder,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VlasneRadii.modal),
          side: BorderSide(color: vlasneColors.cardBorder),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardColor,
        elevation: 0,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(VlasneRadii.modal),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VlasneRadii.input),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: VlasneSpacing.xl,
            vertical: VlasneSpacing.md,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VlasneRadii.input),
          ),
          side: BorderSide(color: colorScheme.outline),
          padding: const EdgeInsets.symmetric(
            horizontal: VlasneSpacing.xl,
            vertical: VlasneSpacing.md,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardColor,
        indicatorColor: colorScheme.primaryContainer,
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: cardColor,
        indicatorColor: colorScheme.primaryContainer,
        selectedIconTheme: IconThemeData(color: colorScheme.onPrimaryContainer),
        selectedLabelTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelTextStyle: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: vlasneColors.cardBorder,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
