import 'package:dio/dio.dart';
import 'package:zera/core/network/api_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: ApiException.fromDio(err),
        type: err.type,
        response: err.response,
      ),
    );
  }
}
