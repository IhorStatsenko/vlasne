import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers/sync_banner_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/theme_mode_provider.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/app_localizations.dart';
import '../../accounts/presentation/account_form_modal.dart';
import '../../accounts/presentation/accounts_screen.dart';
import '../../accounts/presentation/transaction_form_modal.dart';
import '../../accounts/presentation/transfer_form_modal.dart';
import '../../auth_drive/providers/auth_drive_providers.dart';
import '../../auth_gate/presentation/first_account_prompt_modal.dart';
import '../../dashboard/presentation/dashboard_screen.dart';
import '../../settings/presentation/settings_screen.dart';
import '../../sync/models/backup_envelope.dart';
import '../../sync/providers/sync_providers.dart';

/// Holds the currently selected root tab index inside [HomeShell].
class HomeTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  /// Switches the active tab to [index].
  void selectTab(int index) {
    state = index;
  }
}

/// Provides the active root tab index for [HomeShell].
final homeTabProvider = NotifierProvider<HomeTabNotifier, int>(
  HomeTabNotifier.new,
);

/// Root adaptive navigation shell hosting all 5 primary Vlasne tabs and
/// displaying the first-time account creation prompt when a new Drive database
/// is initialized.
class HomeShell extends ConsumerStatefulWidget {
  /// Creates a [HomeShell].
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  bool _isFirstAccountPromptOpen = false;
  bool _promptCheckScheduled = false;

  @override
  void initState() {
    super.initState();
    _scheduleFirstAccountPromptCheck();
  }

  void _scheduleFirstAccountPromptCheck() {
    if (_promptCheckScheduled) {
      return;
    }
    _promptCheckScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _promptCheckScheduled = false;
      if (!mounted) {
        return;
      }
      _maybeShowFirstAccountPrompt();
    });
  }

  Future<void> _maybeShowFirstAccountPrompt() async {
    if (_isFirstAccountPromptOpen) {
      return;
    }
    final authState = ref.read(googleAuthControllerProvider);
    final syncState = ref.read(syncControllerProvider);
    if (!authState.isAuthenticated || !syncState.isFirstTimeSetup) {
      return;
    }

    _isFirstAccountPromptOpen = true;
    try {
      final bool? shouldCreate = await showFirstAccountPromptModal(context);
      if (!mounted) {
        return;
      }
      ref.read(syncControllerProvider.notifier).completeFirstTimeSetup();
      if (shouldCreate == true) {
        ref.read(homeTabProvider.notifier).selectTab(1);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            showAccountFormModal(context);
          }
        });
      }
    } finally {
      _isFirstAccountPromptOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SyncState>(syncControllerProvider, (_, SyncState next) {
      if (next.isFirstTimeSetup) {
        _scheduleFirstAccountPromptCheck();
      }
    });

    final l10n = AppLocalizations.of(context)!;
    final selectedIndex = ref.watch(homeTabProvider);
    final syncState = ref.watch(syncControllerProvider);
    final derivedBannerState = switch (syncState.status) {
      SyncStatus.offlineReadOnly => SyncBannerState.offlineReadOnly,
      SyncStatus.needsAppUpdate => SyncBannerState.needsAppUpdate,
      _ => SyncBannerState.none,
    };
    final overrideBannerState = ref.watch(syncBannerStateProvider);
    final syncBannerState = derivedBannerState != SyncBannerState.none
        ? derivedBannerState
        : overrideBannerState == SyncBannerState.sessionHijacked
            ? SyncBannerState.none
            : overrideBannerState;
    final isExpanded =
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;

    final destinations = <VlasneNavDestination>[
      VlasneNavDestination(
        icon: const Icon(Icons.account_balance_wallet_outlined),
        selectedIcon: const Icon(Icons.account_balance_wallet),
        label: l10n.navDashboard,
      ),
      VlasneNavDestination(
        icon: const Icon(Icons.credit_card_outlined),
        selectedIcon: const Icon(Icons.credit_card),
        label: l10n.navAccounts,
      ),
      VlasneNavDestination(
        icon: const Icon(Icons.event_repeat_outlined),
        selectedIcon: const Icon(Icons.event_repeat),
        label: l10n.navPlanner,
      ),
      VlasneNavDestination(
        icon: const Icon(Icons.candlestick_chart_outlined),
        selectedIcon: const Icon(Icons.candlestick_chart),
        label: l10n.navAssets,
      ),
      VlasneNavDestination(
        icon: const Icon(Icons.settings_outlined),
        selectedIcon: const Icon(Icons.settings),
        label: l10n.navSettings,
      ),
    ];

    final banner = syncBannerState == SyncBannerState.none
        ? null
        : SyncStatusBanner(
            state: syncBannerState,
            remoteSchemaVersion: syncState.remoteSchemaVersion,
          );

    final mobileAppBar = isExpanded ? null : _buildMobileAppBar(context, ref);
    final railLeading = isExpanded ? _buildBrandBadge(context) : null;
    final railTrailing = isExpanded ? _buildRailThemeToggle(context, ref) : null;

    void onDestinationSelected(int index) {
      ref.read(homeTabProvider.notifier).selectTab(index);
    }

    void onQuickAction() {
      _showQuickActionModal(context);
    }

    final Widget tabScreen = switch (selectedIndex) {
      0 => DashboardScreen(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          onQuickAction: onQuickAction,
          onAddOperation: () => showTransactionFormModal(context),
          banner: banner,
          appBar: mobileAppBar,
          railLeading: railLeading,
          railTrailing: railTrailing,
        ),
      1 => AccountsScreen(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          onQuickAction: onQuickAction,
          banner: banner,
          appBar: mobileAppBar,
          railLeading: railLeading,
          railTrailing: railTrailing,
        ),
      2 => _PlaceholderTabScreen(
          title: l10n.navPlanner,
          icon: Icons.event_repeat_outlined,
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          onQuickAction: onQuickAction,
          banner: banner,
          appBar: mobileAppBar,
          railLeading: railLeading,
          railTrailing: railTrailing,
        ),
      3 => _PlaceholderTabScreen(
          title: l10n.navAssets,
          icon: Icons.candlestick_chart_outlined,
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          onQuickAction: onQuickAction,
          banner: banner,
          appBar: mobileAppBar,
          railLeading: railLeading,
          railTrailing: railTrailing,
        ),
      _ => SettingsScreen(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          onQuickAction: onQuickAction,
          banner: banner,
          appBar: mobileAppBar,
          railLeading: railLeading,
          railTrailing: railTrailing,
        ),
    };

    return PopScope(
      canPop: selectedIndex == 0,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        if (selectedIndex != 0) {
          ref.read(homeTabProvider.notifier).selectTab(0);
        }
      },
      child: tabScreen,
    );
  }

  PreferredSizeWidget _buildMobileAppBar(
    BuildContext context,
    WidgetRef ref,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;

    return AppBar(
      titleSpacing: VlasneSpacing.lg,
      shape: Border(
        bottom: BorderSide(color: colors.cardBorder),
      ),
      title: Row(
        children: <Widget>[
          _buildBrandBadge(context, size: 32),
          const SizedBox(width: VlasneSpacing.sm),
          Text(
            l10n.appTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: VlasneSpacing.sm),
          child: IconButton.outlined(
            tooltip: l10n.toggleThemeTooltip,
            onPressed: () => _cycleThemeMode(context, ref),
            icon: const Icon(Icons.contrast_rounded, size: 18),
          ),
        ),
      ],
    );
  }

  Widget _buildBrandBadge(BuildContext context, {double size = 40}) {
    final theme = Theme.of(context);
    return Container(
      width: size,
      height: size,
      margin: size == 40
          ? const EdgeInsets.only(bottom: VlasneSpacing.lg)
          : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(VlasneRadii.input),
      ),
      alignment: Alignment.center,
      child: Text(
        'V²',
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildRailThemeToggle(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final button = IconButton.outlined(
      tooltip: l10n.toggleThemeTooltip,
      onPressed: () => _cycleThemeMode(context, ref),
      icon: const Icon(Icons.contrast_rounded, size: 20),
    );

    if (MediaQuery.sizeOf(context).height < 520) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: VlasneSpacing.md),
        child: button,
      );
    }

    return Expanded(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.only(bottom: VlasneSpacing.lg),
          child: button,
        ),
      ),
    );
  }

  void _cycleThemeMode(BuildContext context, WidgetRef ref) {
    final current = ref.read(themeModeProvider);
    final brightness = Theme.of(context).brightness;
    final next = switch (current) {
      ThemeMode.system =>
        brightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.light,
    };
    ref.read(themeModeProvider.notifier).setThemeMode(next);
  }

  Future<void> _showQuickActionModal(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return showAdaptiveFormModal<void>(
      context: context,
      title: l10n.quickActionTitle,
      builder: (BuildContext modalContext) {
        final localizations = AppLocalizations.of(modalContext)!;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ListTile(
              key: const ValueKey<String>('quick_action_add_operation'),
              leading: const Icon(Icons.add_circle_outline_rounded),
              title: Text(localizations.addOperationAction),
              onTap: () {
                Navigator.of(modalContext).pop();
                showTransactionFormModal(context);
              },
            ),
            ListTile(
              key: const ValueKey<String>('quick_action_transfer'),
              leading: const Icon(Icons.swap_horiz_rounded),
              title: Text(localizations.transferAction),
              onTap: () {
                Navigator.of(modalContext).pop();
                showTransferFormModal(context);
              },
            ),
            ListTile(
              key: const ValueKey<String>('quick_action_add_account'),
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: Text(localizations.addAccountAction),
              onTap: () {
                Navigator.of(modalContext).pop();
                showAccountFormModal(context);
              },
            ),
          ],
        );
      },
    );
  }
}

class _PlaceholderTabScreen extends StatelessWidget {
  const _PlaceholderTabScreen({
    required this.title,
    required this.icon,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.onQuickAction,
    this.banner,
    this.appBar,
    this.railLeading,
    this.railTrailing,
  });

  final String title;
  final IconData icon;
  final List<VlasneNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final VoidCallback? onQuickAction;
  final Widget? banner;
  final PreferredSizeWidget? appBar;
  final Widget? railLeading;
  final Widget? railTrailing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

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
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(VlasneSpacing.xl),
              child: VlasneSectionCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      icon,
                      size: 40,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: VlasneSpacing.md),
                    Text(
                      title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: VlasneSpacing.sm),
                    Text(
                      l10n.comingSoonPlaceholder,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
