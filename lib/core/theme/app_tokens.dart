/// Spacing scale used consistently across Vlasne screens and components.
abstract final class VlasneSpacing {
  /// 4 dp extra-small spacing.
  static const double xs = 4;

  /// 8 dp small spacing.
  static const double sm = 8;

  /// 12 dp medium spacing.
  static const double md = 12;

  /// 16 dp standard card/section spacing.
  static const double lg = 16;

  /// 24 dp large section spacing.
  static const double xl = 24;

  /// 32 dp extra-large layout spacing.
  static const double xxl = 32;
}

/// Corner radius tokens for Material 3 shapes across Vlasne.
abstract final class VlasneRadii {
  /// 8 dp radius for status badges and compact tags.
  static const double badge = 8;

  /// 12 dp radius for text fields and buttons.
  static const double input = 12;

  /// 16 dp radius for section cards and containers.
  static const double card = 16;

  /// 20 dp radius for dialogs and bottom sheets.
  static const double modal = 20;

  /// 999 dp radius for pill-shaped chips and segmented controls.
  static const double pill = 999;
}

/// Responsive layout breakpoints and width constraints per `GEMINI.md`.
abstract final class VlasneBreakpoints {
  /// Compact mobile width threshold (600 dp).
  static const double compact = 600;

  /// Dashboard desktop/tablet responsive grid breakpoint (768 dp).
  static const double dashboardDesktop = 768;

  /// Expanded tablet/desktop width threshold (840 dp).
  static const double expanded = 840;

  /// Maximum width of centered page content on desktop/web (1200 dp).
  static const double maxContentWidth = 1200;

  /// Maximum width of centered modal dialogs on web (480 dp).
  static const double modalMaxWidth = 480;
}
