import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers/user_settings_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/window_focus_listener.dart';
import '../../auth_drive/models/drive_sync_models.dart';
import '../../auth_drive/providers/auth_drive_providers.dart';
import '../../home/presentation/home_shell.dart';
import '../../sync/models/backup_envelope.dart';
import '../../sync/providers/sync_providers.dart';
import 'login_modal.dart';
import 'welcome_modal.dart';

/// Strict root authentication gate preventing any financial screen, data, or
/// skeleton from rendering until Google Sign-In and Drive sync succeed.
///
/// While initializing, unauthenticated, offline, or hijacked, renders a blank
/// primary background (`Theme.of(context).scaffoldBackgroundColor`) with either
/// [WelcomeModal] or [LoginModal] layered directly on top.
class AuthGate extends ConsumerStatefulWidget {
  /// Creates an [AuthGate].
  const AuthGate({
    super.key,
    this.child,
    this.onOpenSignupUrl,
    this.onExitApp,
  });

  /// Authenticated application shell (defaults to [HomeShell]).
  final Widget? child;

  /// Optional override for opening Google signup URL inside [LoginModal].
  final Future<void> Function(Uri uri)? onOpenSignupUrl;

  /// Optional override for closing the app from [WelcomeModal] on mobile.
  final VoidCallback? onExitApp;

  @override
  ConsumerState<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends ConsumerState<AuthGate>
    with WidgetsBindingObserver {
  bool _hasEnteredApp = false;
  bool _welcomePassedThisSession = false;
  late final WindowFocusListener _windowFocusListener;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _windowFocusListener = WindowFocusListener(onFocus: _triggerSessionCheck);
  }

  @override
  void dispose() {
    _windowFocusListener.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _triggerSessionCheck();
    }
  }

  void _dismissAllOpenModals() {
    if (!mounted) {
      return;
    }
    final NavigatorState navigator = Navigator.of(context, rootNavigator: true);
    if (navigator.canPop()) {
      navigator.popUntil((Route<dynamic> route) => route.isFirst);
    }
  }

  void _triggerSessionCheck() {
    if (!mounted) {
      return;
    }
    final authState = ref.read(googleAuthControllerProvider);
    final syncState = ref.read(syncControllerProvider);
    if (authState.isAuthenticated &&
        syncState.isOnline &&
        !syncState.isHijacked) {
      unawaited(ref.read(syncControllerProvider.notifier).checkRemoteSession());
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(userSettingsProvider);
    final authState = ref.watch(googleAuthControllerProvider);
    final syncState = ref.watch(syncControllerProvider);

    final bool isOffline =
        !syncState.isOnline || syncState.status == SyncStatus.offlineReadOnly;
    final bool isHijacked = syncState.isHijacked || syncState.wasHijacked;

    // React to sign-out and hijack transitions cleanly.
    ref.listen<GoogleAuthState>(
      googleAuthControllerProvider,
      (GoogleAuthState? previous, GoogleAuthState next) {
        final bool returnedUnauthenticatedFromApp =
            _hasEnteredApp && next.status == GoogleAuthStatus.unauthenticated;
        if (returnedUnauthenticatedFromApp &&
            !ref.read(syncControllerProvider).isHijacked) {
          _dismissAllOpenModals();
          ref.read(homeTabProvider.notifier).selectTab(0);
          if (mounted) {
            setState(() {
              _hasEnteredApp = false;
              _welcomePassedThisSession = false;
            });
          }
        }
      },
    );

    ref.listen<SyncState>(
      syncControllerProvider,
      (SyncState? previous, SyncState next) {
        final bool becameHijacked =
            next.isHijacked && !(previous?.isHijacked ?? false);
        if (becameHijacked) {
          _dismissAllOpenModals();
          ref.read(homeTabProvider.notifier).selectTab(0);
        }
        if (next.isHijacked ||
            !next.isOnline ||
            next.status == SyncStatus.offlineReadOnly) {
          if (_hasEnteredApp && mounted) {
            setState(() {
              _hasEnteredApp = false;
              if (next.isHijacked) {
                _welcomePassedThisSession = true;
              }
            });
          }
        } else if (next.status == SyncStatus.synced &&
            ref.read(googleAuthControllerProvider).isAuthenticated) {
          if (!_hasEnteredApp && mounted) {
            setState(() {
              _hasEnteredApp = true;
            });
          }
        }
      },
    );

    final bool isFullyVerified =
        authState.isAuthenticated &&
        !isOffline &&
        !isHijacked &&
        (syncState.status == SyncStatus.synced ||
            (_hasEnteredApp &&
                (syncState.status == SyncStatus.syncing ||
                    syncState.status == SyncStatus.error ||
                    syncState.status == SyncStatus.needsAppUpdate)));

    if (isFullyVerified && !_hasEnteredApp) {
      // Allow immediate render without an extra blank frame after sync succeeds.
      _hasEnteredApp = true;
    }

    if (isFullyVerified) {
      return widget.child ?? const HomeShell();
    }

    // Never leak financial data or skeletons while initializing or locked out.
    final Color backgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final bool settingsReady = settingsAsync.hasValue;
    final bool isInitializing = !settingsReady || !syncState.isInitialized;

    if (isInitializing) {
      return Scaffold(
        key: const ValueKey<String>('auth_gate_initializing'),
        backgroundColor: backgroundColor,
        body: const SizedBox.expand(),
      );
    }

    final bool showWelcomeSetting = settingsAsync.value?.showWelcomeModal ?? true;
    final bool shouldShowWelcome =
        !isHijacked && showWelcomeSetting && !_welcomePassedThisSession;

    final Widget modalContent = shouldShowWelcome
        ? WelcomeModal(
            onContinue: () {
              setState(() {
                _welcomePassedThisSession = true;
              });
            },
            onExit: widget.onExitApp,
          )
        : LoginModal(
            wasHijacked: isHijacked,
            onOpenSignupUrl: widget.onOpenSignupUrl,
          );

    return Scaffold(
      key: const ValueKey<String>('auth_gate_locked'),
      backgroundColor: backgroundColor,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          ColoredBox(color: backgroundColor),
          _AdaptiveAuthModalFrame(child: modalContent),
        ],
      ),
    );
  }
}

class _AdaptiveAuthModalFrame extends StatelessWidget {
  const _AdaptiveAuthModalFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bool useCenteredDialog =
        kIsWeb ||
        MediaQuery.sizeOf(context).width >= VlasneBreakpoints.expanded;

    if (useCenteredDialog) {
      return SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(VlasneSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: VlasneBreakpoints.modalMaxWidth,
              ),
              child: Material(
                color: colorScheme.surfaceContainerHigh,
                elevation: 6,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                child: child,
              ),
            ),
          ),
        ),
      );
    }

    final double bottomInset = math.max(
      MediaQuery.viewInsetsOf(context).bottom,
      math.max(
        MediaQuery.viewPaddingOf(context).bottom,
        MediaQuery.paddingOf(context).bottom,
      ),
    );

    return SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: VlasneBreakpoints.modalMaxWidth,
          ),
          child: Material(
            color: colorScheme.surfaceContainerHigh,
            elevation: 6,
            clipBehavior: Clip.antiAlias,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: Padding(
              padding: EdgeInsets.only(bottom: bottomInset),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
