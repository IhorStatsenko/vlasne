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
      onPrimary: const Color(0xFFFFFFFF),
      primaryContainer: const Color(0xFFD8EEF4),
      onPrimaryContainer: const Color(0xFF001F28),
      secondary: const Color(0xFF4E6168),
      onSecondary: const Color(0xFFFFFFFF),
      secondaryContainer: const Color(0xFFE2ECF0),
      onSecondaryContainer: const Color(0xFF21333A),
      error: const Color(0xFFB3282B),
      onError: const Color(0xFFFFFFFF),
      errorContainer: const Color(0xFFFFDAD7),
      onErrorContainer: const Color(0xFF7A0D12),
      surface: const Color(0xFFF6F8FA),
      onSurface: const Color(0xFF0B1C30),
      onSurfaceVariant: const Color(0xFF4A5562),
      surfaceContainerLowest: const Color(0xFFFFFFFF),
      surfaceContainerLow: const Color(0xFFF0F4F8),
      surfaceContainer: const Color(0xFFE8EEF4),
      surfaceContainerHigh: const Color(0xFFDFE7EF),
      outline: const Color(0xFF6E7781),
      outlineVariant: colors.cardBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      vlasneColors: colors,
      cardColor: const Color(0xFFFFFFFF),
      inputFillColor: const Color(0xFFF6F8FA),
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
      primary: const Color(0xFF4DB6AC),
      onPrimary: const Color(0xFF002B27),
      primaryContainer: const Color(0xFF0F4C5C),
      onPrimaryContainer: const Color(0xFFB2DFDB),
      secondary: const Color(0xFF8B949E),
      onSecondary: const Color(0xFF0D1117),
      secondaryContainer: const Color(0xFF21262D),
      onSecondaryContainer: const Color(0xFFC9D1D9),
      error: const Color(0xFFF87171),
      onError: const Color(0xFF450A0A),
      errorContainer: const Color(0xFF3D181A),
      onErrorContainer: const Color(0xFFFFDAD7),
      surface: const Color(0xFF0D1117),
      onSurface: const Color(0xFFE6EDF3),
      onSurfaceVariant: const Color(0xFF8B949E),
      surfaceContainerLowest: const Color(0xFF161B22),
      surfaceContainerLow: const Color(0xFF161B22),
      surfaceContainer: const Color(0xFF1C2128),
      surfaceContainerHigh: const Color(0xFF22272E),
      outline: const Color(0xFF6E7681),
      outlineVariant: colors.cardBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      vlasneColors: colors,
      cardColor: const Color(0xFF161B22),
      inputFillColor: const Color(0xFF0D1117),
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
      tooltipTheme: const TooltipThemeData(
        waitDuration: Duration(seconds: 1),
      ),
    );
  }
}
