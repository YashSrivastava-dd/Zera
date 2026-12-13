import 'package:dio/dio.dart';
import 'package:zera/core/network/api_client.dart';
import 'package:zera/core/network/api_endpoints.dart';
import 'package:zera/core/network/api_exception.dart';
import 'package:zera/features/backend/data/models/backend_status.dart';
import 'package:zera/features/backend/data/models/capabilities_response.dart';
import 'package:zera/features/backend/data/models/health_response.dart';

class BackendService {
  BackendService(this._client);

  final ApiClient _client;

  Future<HealthResponse> getHealth({CancelToken? cancelToken}) async {
    final json = await _client.getJson(
      ApiEndpoints.rootHealth,
      cancelToken: cancelToken,
    );
    return HealthResponse.fromJson(json);
  }

  Future<HealthResponse> getVersionedHealth({CancelToken? cancelToken}) async {
    final json = await _client.getJson(
      ApiEndpoints.versionedHealth,
      cancelToken: cancelToken,
    );
    return HealthResponse.fromJson(json);
  }

  Future<CapabilitiesResponse> getCapabilities({
    CancelToken? cancelToken,
  }) async {
    final json = await _client.getJson(
      ApiEndpoints.capabilities,
      cancelToken: cancelToken,
    );
    return CapabilitiesResponse.fromJson(json);
  }

  Future<BackendStatus> checkAvailability({CancelToken? cancelToken}) async {
    final stopwatch = Stopwatch()..start();
    try {
      final root = await getHealth(cancelToken: cancelToken);
      final versioned = await getVersionedHealth(cancelToken: cancelToken);
      final capabilities = await getCapabilities(cancelToken: cancelToken);
      stopwatch.stop();
      return BackendStatus(
        rootHealth: root,
        versionedHealth: versioned,
        capabilities: capabilities,
        latencyMs: stopwatch.elapsedMilliseconds,
      );
    } on ApiException {
      stopwatch.stop();
      rethrow;
    } catch (_) {
      stopwatch.stop();
      throw const ApiException(
        kind: ApiExceptionKind.parseError,
        userMessage: 'Could not understand the backend response.',
      );
    }
  }
}
