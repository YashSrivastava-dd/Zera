import 'package:dio/dio.dart';

/// Adds lightweight, non-sensitive request metadata. Never logs bodies.
class RequestInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra.putIfAbsent('started_at', DateTime.now);
    handler.next(options);
  }
}
