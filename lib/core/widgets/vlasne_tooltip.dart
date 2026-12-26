import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Hover tooltip wrapper that always enforces a fresh per-widget [waitDuration]
/// instead of inheriting Flutter [Tooltip]'s global instant-show warmup after
/// a neighboring tooltip closes.
class VlasneTooltip extends StatefulWidget {
  /// Creates a [VlasneTooltip].
  const VlasneTooltip({
    super.key,
    required this.message,
    required this.child,
    this.waitDuration = const Duration(seconds: 1),
  });

  /// Text displayed inside the tooltip overlay.
  final String message;

  /// Widget wrapped by the hover detector and [Tooltip].
  final Widget child;

  /// Fresh hover delay required every time the pointer enters [child].
  final Duration waitDuration;

  @override
  State<VlasneTooltip> createState() => _VlasneTooltipState();
}

class _VlasneTooltipState extends State<VlasneTooltip> {
  final GlobalKey<TooltipState> _tooltipKey = GlobalKey<TooltipState>();
  Timer? _showTimer;
  bool _isVisible = false;

  @override
  void dispose() {
    _showTimer?.cancel();
    _showTimer = null;
    super.dispose();
  }

  void _handleEnter() {
    _showTimer?.cancel();
    Tooltip.dismissAllToolTips();
    _isVisible = false;
    _showTimer = Timer(widget.waitDuration, () {
      if (!mounted) return;
      _isVisible = true;
      _tooltipKey.currentState?.ensureTooltipVisible();
    });
  }

  void _cancelAndHide() {
    _showTimer?.cancel();
    _showTimer = null;
    if (_isVisible) {
      _isVisible = false;
      Tooltip.dismissAllToolTips();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: MouseCursor.defer,
      onEnter: (_) => _handleEnter(),
      onExit: (_) => _cancelAndHide(),
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => _cancelAndHide(),
        child: Tooltip(
          key: _tooltipKey,
          message: widget.message,
          triggerMode: TooltipTriggerMode.manual,
          child: widget.child,
        ),
      ),
    );
  }
}
