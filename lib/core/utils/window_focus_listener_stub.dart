import 'package:flutter/foundation.dart';

/// No-op focus listener on non-Web platforms (mobile uses
/// `WidgetsBindingObserver.didChangeAppLifecycleState`).
class WindowFocusListener {
  /// Creates a [WindowFocusListener] that invokes [onFocus] on Web focus events.
  WindowFocusListener({required VoidCallback onFocus});

  /// Releases registered browser listeners (no-op on non-Web).
  void dispose() {}
}
