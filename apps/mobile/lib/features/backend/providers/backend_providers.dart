import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zera/core/config/environment_config.dart';
import 'package:zera/core/network/api_client.dart';
import 'package:zera/core/network/interceptors/error_interceptor.dart';
import 'package:zera/core/network/interceptors/request_interceptor.dart';
import 'package:zera/core/network/network_config.dart';
import 'package:zera/features/backend/application/backend_connection_notifier.dart';
import 'package:zera/features/backend/application/backend_reachability.dart';
import 'package:zera/features/backend/data/backend_service.dart';

final environmentConfigProvider = Provider<EnvironmentConfig>((ref) {
  return EnvironmentConfig.fromDartDefines();
});

final networkConfigProvider = Provider<NetworkConfig>((ref) {
  return const NetworkConfig();
});

final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(environmentConfigProvider);
  final network = ref.watch(networkConfigProvider);
  final dio = Dio(network.baseOptions(env.apiBaseUrl));
  dio.interceptors.addAll([RequestInterceptor(), ErrorInterceptor()]);
  ref.onDispose(() => dio.close(force: true));
  return dio;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  final dio = ref.watch(dioProvider);
  return ApiClient(dio);
});

final backendServiceProvider = Provider<BackendService>((ref) {
  return BackendService(ref.watch(apiClientProvider));
});

final backendConnectionProvider =
    NotifierProvider<BackendConnectionNotifier, BackendConnectionState>(
      BackendConnectionNotifier.new,
    );

final backendAvailabilityProvider = Provider<bool>((ref) {
  return ref.watch(backendConnectionProvider).reachability ==
      BackendReachability.connected;
});

final backendCapabilitiesProvider = Provider((ref) {
  return ref.watch(backendConnectionProvider).capabilities;
});
