import 'dart:js_interop';

import 'package:flutter/foundation.dart';

@JS('window')
external _JsEventTarget get _window;

@JS('document')
external _JsDocument get _document;

extension type _JsEventTarget(JSObject _) implements JSObject {
  external void addEventListener(String type, JSFunction listener);
  external void removeEventListener(String type, JSFunction listener);
}

extension type _JsDocument(JSObject _) implements _JsEventTarget {
  external String get visibilityState;
}

/// Subscribes to browser `window.focus` and `document.visibilitychange` events
/// to detect when the user returns to the Vlasne Web tab.
class WindowFocusListener {
  /// Creates and immediately attaches browser focus/visibility listeners.
  WindowFocusListener({required this._onFocus}) {
    _focusHandler = (() => _onFocus()).toJS;
    _visibilityHandler = (() {
      if (_document.visibilityState == 'visible') {
        _onFocus();
      }
    }).toJS;
    _window.addEventListener('focus', _focusHandler);
    _document.addEventListener('visibilitychange', _visibilityHandler);
  }

  final VoidCallback _onFocus;
  late final JSFunction _focusHandler;
  late final JSFunction _visibilityHandler;
  bool _disposed = false;

  /// Removes registered browser event listeners.
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _window.removeEventListener('focus', _focusHandler);
    _document.removeEventListener('visibilitychange', _visibilityHandler);
  }
}
