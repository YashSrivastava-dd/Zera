import 'package:dio/dio.dart';

enum ApiExceptionKind {
  unavailable,
  timeout,
  cancelled,
  badResponse,
  parseError,
  unauthorized,
  forbidden,
  notFound,
  validation,
  server,
  unknown,
}

/// Typed API failure without leaking response bodies in messages.
class ApiException implements Exception {
  const ApiException({
    required this.kind,
    required this.userMessage,
    this.statusCode,
  });

  final ApiExceptionKind kind;
  final String userMessage;
  final int? statusCode;

  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const ApiException(
          kind: ApiExceptionKind.timeout,
          userMessage: 'The server took too long to respond.',
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          kind: ApiExceptionKind.unavailable,
          userMessage: 'Cannot reach the ZERA backend right now.',
        );
      case DioExceptionType.cancel:
        return const ApiException(
          kind: ApiExceptionKind.cancelled,
          userMessage: 'Request was cancelled.',
        );
      case DioExceptionType.badResponse:
        return _fromStatus(error.response?.statusCode);
      default:
        return const ApiException(
          kind: ApiExceptionKind.unknown,
          userMessage: 'Something went wrong while contacting the server.',
        );
    }
  }

  static ApiException _fromStatus(int? code) {
    if (code == 400) {
      return const ApiException(
        kind: ApiExceptionKind.badResponse,
        statusCode: 400,
        userMessage: 'The request could not be processed.',
      );
    }
    if (code == 401) {
      return const ApiException(
        kind: ApiExceptionKind.unauthorized,
        statusCode: 401,
        userMessage: 'Authentication is required.',
      );
    }
    if (code == 403) {
      return const ApiException(
        kind: ApiExceptionKind.forbidden,
        statusCode: 403,
        userMessage: 'You do not have permission for this action.',
      );
    }
    if (code == 404) {
      return const ApiException(
        kind: ApiExceptionKind.notFound,
        statusCode: 404,
        userMessage: 'The requested endpoint was not found.',
      );
    }
    if (code == 422) {
      return const ApiException(
        kind: ApiExceptionKind.validation,
        statusCode: 422,
        userMessage: 'The server rejected the request format.',
      );
    }
    if (code != null && code >= 500 && code < 600) {
      return ApiException(
        kind: ApiExceptionKind.server,
        statusCode: code,
        userMessage: 'The server encountered an error.',
      );
    }
    return ApiException(
      kind: ApiExceptionKind.badResponse,
      statusCode: code,
      userMessage: 'The server returned an unexpected response.',
    );
  }

  @override
  String toString() => 'ApiException($kind, $statusCode)';
}
