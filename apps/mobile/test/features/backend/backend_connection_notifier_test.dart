import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zera/core/network/api_client.dart';
import 'package:zera/core/network/api_exception.dart';
import 'package:zera/features/backend/application/backend_reachability.dart';
import 'package:zera/features/backend/data/backend_service.dart';
import 'package:zera/features/backend/data/models/backend_status.dart';
import 'package:zera/features/backend/data/models/capabilities_response.dart';
import 'package:zera/features/backend/data/models/health_response.dart';
import 'package:zera/core/config/environment_config.dart';
import 'package:zera/features/backend/providers/backend_providers.dart';

class _FakeBackendService extends BackendService {
  _FakeBackendService(this._handler)
    : super(ApiClient(Dio(BaseOptions(baseUrl: 'http://test'))));

  final Future<BackendStatus> Function()? _handler;

  @override
  Future<BackendStatus> checkAvailability({CancelToken? cancelToken}) {
    return _handler!();
  }
}

BackendStatus _sampleStatus() {
  const health = HealthResponse(
    status: 'healthy',
    application: 'ZERA',
    version: '0.1.0',
    environment: 'development',
  );
  return BackendStatus(
    rootHealth: health,
    versionedHealth: health,
    capabilities: const CapabilitiesResponse(
      backendAvailable: true,
      version: '0.1.0',
      features: FeatureFlags(),
    ),
    latencyMs: 12,
  );
}

void main() {
  test('connected state after successful availability check', () async {
    final container = ProviderContainer(
      overrides: [
        environmentConfigProvider.overrideWithValue(
          EnvironmentConfig(
            environment: AppEnvironment.testing,
            apiBaseUrl: 'http://127.0.0.1:8000',
            autoConnectOnStartup: false,
          ),
        ),
        backendServiceProvider.overrideWithValue(
          _FakeBackendService(() async => _sampleStatus()),
        ),
      ],
    );
    addTearDown(container.dispose);

    final sub = container.listen(backendConnectionProvider, (_, _) {});
    addTearDown(sub.close);

    await container.read(backendConnectionProvider.notifier).refresh();
    final state = container.read(backendConnectionProvider);
    expect(state.reachability, BackendReachability.connected);
    expect(state.backendVersion, '0.1.0');
    expect(state.isAiAvailable, isFalse);
  });

  test('disconnected on unavailable backend', () async {
    final container = ProviderContainer(
      overrides: [
        environmentConfigProvider.overrideWithValue(
          EnvironmentConfig(
            environment: AppEnvironment.testing,
            apiBaseUrl: 'http://127.0.0.1:8000',
            autoConnectOnStartup: false,
          ),
        ),
        backendServiceProvider.overrideWithValue(
          _FakeBackendService(
            () async => throw const ApiException(
              kind: ApiExceptionKind.unavailable,
              userMessage: 'Cannot reach the ZERA backend right now.',
            ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    await container.read(backendConnectionProvider.notifier).refresh();
    expect(
      container.read(backendConnectionProvider).reachability,
      BackendReachability.disconnected,
    );
  });
}
