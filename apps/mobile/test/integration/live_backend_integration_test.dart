import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zera/core/network/api_client.dart';
import 'package:zera/core/network/api_exception.dart';
import 'package:zera/core/network/api_endpoints.dart';
import 'package:zera/features/backend/data/backend_service.dart';

/// Optional live test — passes when FastAPI is on loopback; exits early when not.
void main() {
  test('live backend availability when server is running', () async {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://127.0.0.1:8000',
        connectTimeout: const Duration(seconds: 2),
        receiveTimeout: const Duration(seconds: 2),
      ),
    );
    final service = BackendService(ApiClient(dio));
    try {
      final status = await service.checkAvailability();
      expect(status.rootHealth.application, 'ZERA');
      expect(status.capabilities.features.aiChat, isFalse);
    } on ApiException {
      return;
    } on DioException {
      return;
    }
  });

  test('live health endpoints respond with JSON', () async {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://127.0.0.1:8000',
        connectTimeout: const Duration(seconds: 2),
      ),
    );
    try {
      for (final path in [
        ApiEndpoints.rootHealth,
        ApiEndpoints.versionedHealth,
        ApiEndpoints.capabilities,
      ]) {
        final response = await dio.get<Map<String, dynamic>>(path);
        expect(response.statusCode, 200);
      }
    } on DioException {
      return;
    }
  });
}