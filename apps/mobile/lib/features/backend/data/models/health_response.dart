class HealthResponse {
  const HealthResponse({
    required this.status,
    required this.application,
    required this.version,
    this.environment,
    this.timestamp,
  });

  final String status;
  final String application;
  final String version;
  final String? environment;
  final DateTime? timestamp;

  factory HealthResponse.fromJson(Map<String, dynamic> json) {
    DateTime? parsedTime;
    final rawTs = json['timestamp'];
    if (rawTs is String && rawTs.isNotEmpty) {
      parsedTime = DateTime.tryParse(rawTs);
    }
    return HealthResponse(
      status: json['status'] as String? ?? 'unknown',
      application: json['application'] as String? ?? '',
      version: json['version'] as String? ?? '',
      environment: json['environment'] as String?,
      timestamp: parsedTime,
    );
  }
}
