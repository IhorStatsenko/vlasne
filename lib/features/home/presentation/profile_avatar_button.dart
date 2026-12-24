import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/vlasne_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth_drive/models/drive_sync_models.dart';
import '../../auth_drive/providers/auth_drive_providers.dart';
import '../../auth_gate/presentation/privacy_policy_modal.dart';

/// Placement strategy for the compact account popover relative to its trigger.
enum ProfilePopoverPlacement {
  /// Anchored to the right of the trigger, bottom-aligned (Desktop rail).
  besideRailBottom,

  /// Anchored below the trigger, right-aligned (Mobile top app bar).
  belowAppBar,
}

/// Circular Google Account avatar button that opens a compact Profile Popover
/// containing only user identity, Sign out action, and Privacy Policy link.
class ProfileAvatarButton extends ConsumerWidget {
  /// Creates a [ProfileAvatarButton].
  const ProfileAvatarButton({
    super.key,
    required this.placement,
    required this.onSignOut,
    this.size = 36,
  });

  /// Where to anchor the popover relative to this avatar button.
  final ProfilePopoverPlacement placement;

  /// Callback invoked when the user taps "Sign out" / "Вийти".
  final VoidCallback onSignOut;

  /// Diameter of the circular avatar button.
  final double size;

  Future<void> _openPopover(BuildContext context, WidgetRef ref) async {
    final RenderBox? buttonBox = context.findRenderObject() as RenderBox?;
    if (buttonBox == null || !buttonBox.hasSize) {
      return;
    }
    final Offset topLeft = buttonBox.localToGlobal(Offset.zero);
    final Rect anchorRect = topLeft & buttonBox.size;
    final authState = ref.read(googleAuthControllerProvider);

    final _ProfilePopoverAction? action = await Navigator.of(
      context,
      rootNavigator: true,
    ).push<_ProfilePopoverAction>(
      _ProfilePopoverRoute(
        anchorRect: anchorRect,
        placement: placement,
        authState: authState,
      ),
    );

    if (!context.mounted || action == null) {
      return;
    }

    switch (action) {
      case _ProfilePopoverAction.signOut:
        onSignOut();
      case _ProfilePopoverAction.privacyPolicy:
        await showPrivacyPolicyModal(context);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(googleAuthControllerProvider);
    final tooltipText =
        _nonEmpty(authState.displayName) ?? _nonEmpty(authState.email) ?? '';

    return Semantics(
      button: true,
      label: tooltipText.isNotEmpty ? tooltipText : 'Account',
      child: Tooltip(
        message: tooltipText,
        child: InkWell(
          key: const ValueKey<String>('profile_avatar_button'),
          onTap: () => _openPopover(context, ref),
          customBorder: const CircleBorder(),
          child: _GoogleAccountAvatar(
            photoUrl: authState.photoUrl,
            displayName: authState.displayName,
            email: authState.email,
            size: size,
          ),
        ),
      ),
    );
  }
}

enum _ProfilePopoverAction {
  signOut,
  privacyPolicy,
}

class _ProfilePopoverRoute extends PopupRoute<_ProfilePopoverAction> {
  _ProfilePopoverRoute({
    required this.anchorRect,
    required this.placement,
    required this.authState,
  });

  final Rect anchorRect;
  final ProfilePopoverPlacement placement;
  final GoogleAuthState authState;

  @override
  Color? get barrierColor => Colors.transparent;

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 140);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    final safePadding = MediaQuery.paddingOf(context);
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
      ),
      child: CustomSingleChildLayout(
        delegate: _ProfilePopoverLayoutDelegate(
          anchorRect: anchorRect,
          placement: placement,
          safePadding: safePadding,
        ),
        child: _ProfilePopoverCard(
          authState: authState,
          onSignOut: () =>
              Navigator.of(context).pop(_ProfilePopoverAction.signOut),
          onPrivacyPolicy: () =>
              Navigator.of(context).pop(_ProfilePopoverAction.privacyPolicy),
        ),
      ),
    );
  }
}

class _ProfilePopoverLayoutDelegate extends SingleChildLayoutDelegate {
  const _ProfilePopoverLayoutDelegate({
    required this.anchorRect,
    required this.placement,
    required this.safePadding,
  });

  final Rect anchorRect;
  final ProfilePopoverPlacement placement;
  final EdgeInsets safePadding;

  static const double _margin = 12;
  static const double _gap = 8;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final maxWidth = math.min(
      272.0,
      math.max(200.0, constraints.maxWidth - (_margin * 2)),
    );
    return BoxConstraints(
      minWidth: 220,
      maxWidth: maxWidth,
      maxHeight: math.max(120.0, constraints.maxHeight - (_margin * 2)),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final double minX = safePadding.left + _margin;
    final double maxX =
        math.max(minX, size.width - safePadding.right - _margin - childSize.width);
    final double minY = safePadding.top + _margin;
    final double maxY = math.max(
      minY,
      size.height - safePadding.bottom - _margin - childSize.height,
    );

    final double rawX;
    final double rawY;
    switch (placement) {
      case ProfilePopoverPlacement.besideRailBottom:
        rawX = anchorRect.right + _gap;
        rawY = anchorRect.bottom - childSize.height;
      case ProfilePopoverPlacement.belowAppBar:
        rawX = anchorRect.right - childSize.width;
        rawY = anchorRect.bottom + _gap;
    }

    return Offset(
      rawX.clamp(minX, maxX),
      rawY.clamp(minY, maxY),
    );
  }

  @override
  bool shouldRelayout(covariant _ProfilePopoverLayoutDelegate oldDelegate) {
    return oldDelegate.anchorRect != anchorRect ||
        oldDelegate.placement != placement ||
        oldDelegate.safePadding != safePadding;
  }
}

class _ProfilePopoverCard extends StatelessWidget {
  const _ProfilePopoverCard({
    required this.authState,
    required this.onSignOut,
    required this.onPrivacyPolicy,
  });

  final GoogleAuthState authState;
  final VoidCallback onSignOut;
  final VoidCallback onPrivacyPolicy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = context.vlasneColors;
    final isDark = theme.brightness == Brightness.dark;
    final displayName = _nonEmpty(authState.displayName);
    final email = _nonEmpty(authState.email);
    final titleText = displayName ?? email ?? l10n.driveAccountTokenOnly;

    return FocusScope(
      autofocus: true,
      child: FocusTraversalGroup(
        child: Material(
          key: const ValueKey<String>('profile_popover_card'),
          color: theme.cardTheme.color ?? theme.colorScheme.surfaceContainerLowest,
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(VlasneRadii.card),
            side: BorderSide(color: colors.cardBorder),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.40)
                      : const Color(0xFF0B1C30).withValues(alpha: 0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(VlasneSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      _GoogleAccountAvatar(
                        photoUrl: authState.photoUrl,
                        displayName: authState.displayName,
                        email: authState.email,
                        size: 40,
                      ),
                      const SizedBox(width: VlasneSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              titleText,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (displayName != null && email != null) ...<Widget>[
                              const SizedBox(height: 2),
                              Text(
                                email,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: VlasneSpacing.md),
                  const Divider(height: 1),
                  const SizedBox(height: VlasneSpacing.md),
                  OutlinedButton.icon(
                    key: const ValueKey<String>('profile_popover_sign_out'),
                    onPressed: onSignOut,
                    icon: const Icon(Icons.logout_rounded, size: 18),
                    label: Text(l10n.driveAuthSignOutAction),
                  ),
                  const SizedBox(height: VlasneSpacing.sm),
                  Center(
                    child: TextButton(
                      key: const ValueKey<String>(
                        'profile_popover_privacy_policy',
                      ),
                      onPressed: onPrivacyPolicy,
                      style: TextButton.styleFrom(
                        minimumSize: Size.zero,
                        padding: const EdgeInsets.symmetric(
                          horizontal: VlasneSpacing.sm,
                          vertical: VlasneSpacing.xs,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        l10n.authPrivacyPolicyLink,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GoogleAccountAvatar extends StatelessWidget {
  const _GoogleAccountAvatar({
    required this.photoUrl,
    required this.displayName,
    required this.email,
    required this.size,
  });

  final String? photoUrl;
  final String? displayName;
  final String? email;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.vlasneColors;
    final cleanUrl = _nonEmpty(photoUrl);
    final initial = _extractInitial(displayName, email);
    final seed = _nonEmpty(email) ?? _nonEmpty(displayName) ?? '';
    final fallbackColor = _avatarColorFromSeed(seed);

    Widget fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: fallbackColor,
        shape: BoxShape.circle,
        border: Border.all(color: colors.cardBorder),
      ),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.42,
          fontWeight: FontWeight.w700,
          height: 1.0,
        ),
      ),
    );

    if (cleanUrl == null) {
      return fallback;
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colors.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.network(
        cleanUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}

String? _nonEmpty(String? value) {
  if (value == null) return null;
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

String _extractInitial(String? displayName, String? email) {
  final source = _nonEmpty(displayName) ?? _nonEmpty(email);
  if (source == null) return 'V';
  return source.substring(0, 1).toUpperCase();
}

Color _avatarColorFromSeed(String seed) {
  const palette = <Color>[
    Color(0xFF0F4C5C),
    Color(0xFF006C4E),
    Color(0xFF006398),
    Color(0xFF6B4E71),
    Color(0xFF8D4F00),
    Color(0xFF4A6B5D),
    Color(0xFF7A4E48),
    Color(0xFF3E5C76),
  ];
  final normalized = seed.trim().toLowerCase();
  if (normalized.isEmpty) return palette.first;
  var hash = 0;
  for (final code in normalized.codeUnits) {
    hash = (hash * 31 + code) & 0x7fffffff;
  }
  return palette[hash % palette.length];
}
