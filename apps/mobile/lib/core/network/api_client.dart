import 'package:dio/dio.dart';
import 'package:zera/core/network/api_exception.dart';

class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Dio get dio => _dio;

  Future<Map<String, dynamic>> getJson(
    String path, {
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<Object>(path, cancelToken: cancelToken);
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return data;
      }
      if (data is Map) {
        return Map<String, dynamic>.from(data);
      }
      throw const ApiException(
        kind: ApiExceptionKind.parseError,
        userMessage: 'The server response was not recognized.',
      );
    } on DioException catch (e) {
      if (e.error is ApiException) {
        throw e.error! as ApiException;
      }
      throw ApiException.fromDio(e);
    }
  }

  void cancelRequests(CancelToken token) {
    if (!token.isCancelled) {
      token.cancel('disposed');
    }
  }
}
