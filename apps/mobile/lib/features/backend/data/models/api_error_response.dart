class ApiErrorDetail {
  const ApiErrorDetail({
    required this.code,
    required this.message,
    required this.requestId,
  });

  final String code;
  final String message;
  final String requestId;

  factory ApiErrorDetail.fromJson(Map<String, dynamic> json) {
    return ApiErrorDetail(
      code: json['code'] as String? ?? 'UNKNOWN',
      message: json['message'] as String? ?? '',
      requestId: json['request_id'] as String? ?? '',
    );
  }
}

class ApiErrorResponse {
  const ApiErrorResponse({required this.error});

  final ApiErrorDetail error;

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) {
    final errorJson = json['error'];
    if (errorJson is! Map<String, dynamic>) {
      throw const FormatException('Missing error object');
    }
    return ApiErrorResponse(error: ApiErrorDetail.fromJson(errorJson));
  }
}
