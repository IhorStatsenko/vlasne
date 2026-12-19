import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/sync_status_banner.dart';

/// Holds the current preview/session [SyncBannerState] for [SyncStatusBanner].
class SyncBannerStateNotifier extends Notifier<SyncBannerState> {
  @override
  SyncBannerState build() => SyncBannerState.none;

  /// Updates the displayed connectivity/session banner state.
  void setState(SyncBannerState nextState) {
    state = nextState;
  }
}

/// Provides the active [SyncBannerState] (defaults to [SyncBannerState.none]).
final syncBannerStateProvider =
    NotifierProvider<SyncBannerStateNotifier, SyncBannerState>(
      SyncBannerStateNotifier.new,
    );
