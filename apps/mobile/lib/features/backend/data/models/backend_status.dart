import 'package:zera/features/backend/data/models/capabilities_response.dart';
import 'package:zera/features/backend/data/models/health_response.dart';

/// Aggregated view from health + capabilities checks.
class BackendStatus {
  const BackendStatus({
    required this.rootHealth,
    required this.versionedHealth,
    required this.capabilities,
    required this.latencyMs,
  });

  final HealthResponse rootHealth;
  final HealthResponse versionedHealth;
  final CapabilitiesResponse capabilities;
  final int latencyMs;

  String get backendVersion => versionedHealth.version;

  bool get isAiChatOperational =>
      capabilities.backendAvailable && capabilities.features.aiChat;
}
