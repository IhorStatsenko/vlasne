import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/models/enums.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/providers/user_settings_provider.dart';
import '../models/fx_rate_models.dart';
import '../services/fx_converter.dart';
import '../services/fx_rates_repository.dart';

/// Clock function provider used for deterministic FX cache TTL evaluation.
final fxClockProvider = Provider<DateTime Function()>((Ref ref) {
  return () => DateTime.now().toUtc();
});

/// Dedicated [http.Client] provider for public FX rate requests.
final fxHttpClientProvider = Provider<http.Client>((Ref ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

/// Provides the [FxRatesRepository] backed by Drift and HTTP.
final fxRatesRepositoryProvider = Provider<FxRatesRepository>((Ref ref) {
  return FxRatesRepository(
    database: ref.watch(appDatabaseProvider),
    httpClient: ref.watch(fxHttpClientProvider),
    clock: ref.watch(fxClockProvider),
  );
});

/// Active [FxRateSource] synced with persisted `user_settings`.
final activeFxSourceProvider = Provider<FxRateSource>((Ref ref) {
  return ref.watch(fxRateSourceProvider);
});

/// Async Riverpod controller managing FX rate loading, source switching, and
/// manual/pull-to-refresh updates.
class FxRatesController extends AsyncNotifier<FxRatesState> {
  @override
  Future<FxRatesState> build() async {
    final source = ref.watch(activeFxSourceProvider);
    final repository = ref.read(fxRatesRepositoryProvider);
    return _loadRates(repository, source, force: false);
  }

  /// Switches the active [FxRateSource] and persists it to `user_settings`.
  ///
  /// Updating `user_settings` updates [activeFxSourceProvider], which rebuilds
  /// this controller and loads rates for the selected source (respecting TTL).
  Future<void> selectSource(FxRateSource source) async {
    final currentSource = ref.read(activeFxSourceProvider);
    if (source == currentSource) {
      return;
    }

    await ref.read(userSettingsProvider.notifier).updateFxRateSource(source);
  }

  /// Refreshes rates for the active [FxRateSource].
  ///
  /// When [force] is `true`, bypasses the 24-hour cache TTL. Existing quotes
  /// are preserved during loading and kept on fallback errors.
  Future<void> refresh({bool force = false}) async {
    final source = ref.read(activeFxSourceProvider);
    final repository = ref.read(fxRatesRepositoryProvider);
    final previous = state.value;

    if (previous != null) {
      state = AsyncData(
        previous.copyWith(
          activeSource: source,
          isLoading: true,
          clearErrorMessage: true,
        ),
      );
    }

    final next = await _loadRates(
      repository,
      source,
      force: force,
      fallbackQuotes: previous?.activeSource == source ? previous : null,
    );
    if (!ref.mounted) return;
    if (ref.read(activeFxSourceProvider) != source) return;
    state = AsyncData(next);
  }

  Future<FxRatesState> _loadRates(
    FxRatesRepository repository,
    FxRateSource source, {
    required bool force,
    FxRatesState? fallbackQuotes,
  }) async {
    try {
      return await repository.fetchRates(source, force: force);
    } on FxFetchException catch (error) {
      if (fallbackQuotes != null && fallbackQuotes.hasQuotes) {
        return fallbackQuotes.copyWith(
          isLoading: false,
          isFromCache: true,
          errorMessage: error.message,
        );
      }
      return FxRatesState(
        activeSource: source,
        quotes: const <FxRateQuote>[],
        isLoading: false,
        isFromCache: false,
        errorMessage: error.message,
      );
    } catch (error) {
      if (fallbackQuotes != null && fallbackQuotes.hasQuotes) {
        return fallbackQuotes.copyWith(
          isLoading: false,
          isFromCache: true,
          errorMessage: error.toString(),
        );
      }
      return FxRatesState(
        activeSource: source,
        quotes: const <FxRateQuote>[],
        isLoading: false,
        isFromCache: false,
        errorMessage: error.toString(),
      );
    }
  }
}

/// Provides reactive FX rate state and actions.
final fxRatesControllerProvider =
    AsyncNotifierProvider<FxRatesController, FxRatesState>(
      FxRatesController.new,
    );

/// Provides an [FxConverter] derived from the currently loaded USD/UAH and
/// EUR/UAH rates, or `null` if quotes are not yet available.
final fxConverterProvider = Provider<FxConverter?>((Ref ref) {
  final state = ref.watch(fxRatesControllerProvider).value;
  if (state == null) return null;
  final usd = state.usdToUah;
  final eur = state.eurToUah;
  if (usd == null || eur == null) return null;
  return FxConverter(usdToUah: usd, eurToUah: eur);
});
