import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zera/core/network/api_exception.dart';
import 'package:zera/features/backend/application/backend_reachability.dart';
import 'package:zera/features/backend/providers/backend_providers.dart';

class BackendConnectionNotifier extends Notifier<BackendConnectionState> {
  CancelToken? _cancelToken;
  bool _inFlight = false;

  @override
  BackendConnectionState build() {
    ref.onDispose(_dispose);
    final env = ref.read(environmentConfigProvider);
    if (env.autoConnectOnStartup) {
      Future.microtask(() => refresh());
    } else {
      return const BackendConnectionState(
        reachability: BackendReachability.disconnected,
      );
    }
    return BackendConnectionState.initial;
  }

  void _dispose() {
    _cancelToken?.cancel();
    _cancelToken = null;
  }

  Future<void> refresh({bool userInitiated = false}) async {
    if (_inFlight) {
      return;
    }
    _inFlight = true;
    _cancelToken?.cancel();
    _cancelToken = CancelToken();
    final token = _cancelToken!;

    state = state.copyWith(
      reachability: BackendReachability.checking,
      clearError: true,
    );

    try {
      final service = ref.read(backendServiceProvider);
      final status = await service.checkAvailability(cancelToken: token);
      if (token.isCancelled) {
        return;
      }
      state = BackendConnectionState(
        reachability: BackendReachability.connected,
        backendVersion: status.backendVersion,
        capabilities: status.capabilities,
        lastSuccessAt: DateTime.now().toUtc(),
        latencyMs: status.latencyMs,
      );
    } on ApiException catch (e) {
      if (token.isCancelled || e.kind == ApiExceptionKind.cancelled) {
        return;
      }
      final nextReachability = userInitiated || state.lastSuccessAt != null
          ? BackendReachability.error
          : BackendReachability.disconnected;
      state = BackendConnectionState(
        reachability: nextReachability,
        userMessage: e.userMessage,
        lastSuccessAt: state.lastSuccessAt,
        backendVersion: state.backendVersion,
        capabilities: state.capabilities,
        latencyMs: state.latencyMs,
      );
    } catch (_) {
      if (token.isCancelled) {
        return;
      }
      state = BackendConnectionState(
        reachability: BackendReachability.error,
        userMessage: 'Unable to verify the backend.',
        lastSuccessAt: state.lastSuccessAt,
        backendVersion: state.backendVersion,
        capabilities: state.capabilities,
      );
    } finally {
      _inFlight = false;
    }
  }
}
