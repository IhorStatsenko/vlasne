import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/providers/user_settings_provider.dart';
import 'l10n/app_localizations.dart';

/// Root widget of the Vlasne application.
class VlasneApp extends ConsumerWidget {
  /// Creates the root [VlasneApp] widget.
  const VlasneApp({super.key});

  static const Color _seedColor = Color(0xFF1B5E20);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(userSettingsProvider).value;
    final activeLocale = settings == null
        ? null
        : Locale(settings.locale.languageCode);

    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
      ),
      locale: activeLocale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeResolutionCallback: _resolveLocale,
      home: const _DashboardPlaceholderScreen(),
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

/// Temporary placeholder screen displayed until the Dashboard module is built.
class _DashboardPlaceholderScreen extends StatelessWidget {
  const _DashboardPlaceholderScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                l10n.dashboardTitle,
                style: textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
