import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/enums.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/theme_mode_provider.dart';
import '../../../core/utils/vlasne_formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth_drive/widgets/drive_debug_card.dart';
import '../../sync/providers/sync_providers.dart';

/// Minimal Settings screen for Module 04_02: language, base currency, FX rate
/// source, theme mode, Google Sign-In & Drive sync status, and manual JSON
/// export/import backup actions.
class SettingsScreen extends ConsumerWidget {
  /// Creates a [SettingsScreen].
  const SettingsScreen({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.onQuickAction,
    this.banner,
    this.appBar,
    this.railLeading,
    this.railTrailing,
  });

  /// Root navigation destinations passed to [VlasneScaffold].
  final List<VlasneNavDestination> destinations;

  /// Active navigation destination index.
  final int selectedIndex;

  /// Callback invoked when the user switches tabs.
  final ValueChanged<int> onDestinationSelected;

  /// Callback invoked by the mobile detached `+` quick-action button.
  final VoidCallback? onQuickAction;

  /// Optional top sync/connectivity status banner.
  final Widget? banner;

  /// Optional mobile app bar.
  final PreferredSizeWidget? appBar;

  /// Optional leading widget in the desktop [NavigationRail].
  final Widget? railLeading;

  /// Optional trailing widget in the desktop [NavigationRail].
  final Widget? railTrailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final activeLocale = ref.watch(appLocaleProvider);
    final baseCurrency = ref.watch(baseCurrencyProvider);
    final fxSource = ref.watch(fxRateSourceProvider);
    final showWelcomeModal = ref.watch(showWelcomeModalProvider);
    final themeMode = ref.watch(themeModeProvider);
    final isExpanded =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;
    final pagePadding = isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg;

    Future<void> selectLocale(AppLocale next) async {
      if (next == activeLocale) return;
      await ref.read(userSettingsProvider.notifier).updateLocale(next);
      ref.read(syncControllerProvider.notifier).schedulePush();
    }

    Future<void> selectBaseCurrency(BaseCurrency next) async {
      if (next == baseCurrency) return;
      await ref.read(userSettingsProvider.notifier).updateBaseCurrency(next);
      ref.read(syncControllerProvider.notifier).schedulePush();
    }

    Future<void> selectFxSource(FxRateSource next) async {
      if (next == fxSource) return;
      await ref.read(userSettingsProvider.notifier).updateFxRateSource(next);
      ref.read(syncControllerProvider.notifier).schedulePush();
    }

    Future<void> toggleShowWelcomeModal(bool next) async {
      await ref
          .read(userSettingsProvider.notifier)
          .updateShowWelcomeModal(next);
      ref.read(syncControllerProvider.notifier).schedulePush();
    }

    return VlasneScaffold(
      appBar: appBar,
      destinations: destinations,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      onQuickAction: onQuickAction,
      quickActionTooltip: l10n.quickActionTitle,
      banner: banner,
      railLeading: railLeading,
      railTrailing: railTrailing,
      slivers: <Widget>[
        SliverPadding(
          padding: EdgeInsets.all(pagePadding),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  l10n.settingsTitle,
                  style: (isExpanded
                          ? theme.textTheme.headlineMedium
                          : theme.textTheme.titleLarge)
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: VlasneSpacing.xs),
                Text(
                  l10n.settingsSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(
                  height: isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg,
                ),
                VlasneSectionCard(
                  key: const ValueKey<String>('settings_preferences_card'),
                  title: l10n.settingsPreferencesTitle,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _SettingsFieldBlock(
                        label: l10n.settingsLanguageLabel,
                        child: SegmentedButton<AppLocale>(
                          key: const ValueKey<String>(
                            'settings_language_switcher',
                          ),
                          segments: <ButtonSegment<AppLocale>>[
                            ButtonSegment<AppLocale>(
                              value: AppLocale.uk,
                              label: Text(l10n.settingsLanguageUk),
                            ),
                            ButtonSegment<AppLocale>(
                              value: AppLocale.en,
                              label: Text(l10n.settingsLanguageEn),
                            ),
                          ],
                          selected: <AppLocale>{activeLocale},
                          onSelectionChanged: (Set<AppLocale> selection) {
                            selectLocale(selection.first);
                          },
                        ),
                      ),
                      const SizedBox(height: VlasneSpacing.lg),
                      _SettingsFieldBlock(
                        label: l10n.settingsBaseCurrencyLabel,
                        child: SegmentedButton<BaseCurrency>(
                          key: const ValueKey<String>(
                            'settings_base_currency_switcher',
                          ),
                          segments: BaseCurrency.values
                              .map(
                                (BaseCurrency currency) =>
                                    ButtonSegment<BaseCurrency>(
                                      value: currency,
                                      label: Text(currency.code),
                                    ),
                              )
                              .toList(growable: false),
                          selected: <BaseCurrency>{baseCurrency},
                          onSelectionChanged: (Set<BaseCurrency> selection) {
                            selectBaseCurrency(selection.first);
                          },
                        ),
                      ),
                      const SizedBox(height: VlasneSpacing.lg),
                      _SettingsFieldBlock(
                        label: l10n.settingsFxSourceLabel,
                        child: Wrap(
                          spacing: VlasneSpacing.sm,
                          runSpacing: VlasneSpacing.sm,
                          children: FxRateSource.values
                              .map((FxRateSource source) {
                                return ChoiceChip(
                                  key: ValueKey<String>(
                                    'settings_fx_source_${source.wireValue}',
                                  ),
                                  label: Text(
                                    VlasneFormatters.fxSourceLabel(
                                      l10n,
                                      source,
                                    ),
                                  ),
                                  selected: source == fxSource,
                                  onSelected: (_) => selectFxSource(source),
                                );
                              })
                              .toList(growable: false),
                        ),
                      ),
                      const SizedBox(height: VlasneSpacing.lg),
                      _SettingsFieldBlock(
                        label: l10n.settingsThemeLabel,
                        child: SegmentedButton<ThemeMode>(
                          key: const ValueKey<String>('settings_theme_switcher'),
                          segments: <ButtonSegment<ThemeMode>>[
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.system,
                              label: Text(l10n.themeSystem),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.light,
                              label: Text(l10n.themeLight),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.dark,
                              label: Text(l10n.themeDark),
                            ),
                          ],
                          selected: <ThemeMode>{themeMode},
                          onSelectionChanged: (Set<ThemeMode> selection) {
                            ref
                                .read(themeModeProvider.notifier)
                                .setThemeMode(selection.first);
                          },
                        ),
                      ),
                      const SizedBox(height: VlasneSpacing.md),
                      const Divider(),
                      SwitchListTile(
                        key: const ValueKey<String>(
                          'settings_show_welcome_modal_switch',
                        ),
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.settingsShowWelcomeModalLabel),
                        value: showWelcomeModal,
                        onChanged: toggleShowWelcomeModal,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: isExpanded ? VlasneSpacing.xl : VlasneSpacing.lg,
                ),
                const DriveDebugCard(
                  key: ValueKey<String>('settings_sync_card'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SettingsFieldBlock extends StatelessWidget {
  const _SettingsFieldBlock({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: VlasneSpacing.sm),
        child,
      ],
    );
  }
}
