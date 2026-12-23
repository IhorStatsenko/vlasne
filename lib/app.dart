import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/providers/user_settings_provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_mode_provider.dart';
import 'features/auth_gate/presentation/auth_gate.dart';
import 'l10n/app_localizations.dart';

/// Root widget of the Vlasne application.
class VlasneApp extends ConsumerWidget {
  /// Creates the root [VlasneApp] widget.
  const VlasneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(userSettingsProvider).value;
    final activeLocale = settings == null
        ? null
        : Locale(settings.locale.languageCode);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      locale: activeLocale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeResolutionCallback: _resolveLocale,
      home: const AuthGate(),
    );
  }

  static Locale _resolveLocale(
    Locale? locale,
    Iterable<Locale> supportedLocales,
  ) {
    if (locale?.languageCode == 'uk') {
      return const Locale('uk');
    }
    return const Locale('en');
  }
}
