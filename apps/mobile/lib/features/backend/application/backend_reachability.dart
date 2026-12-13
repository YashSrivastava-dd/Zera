import 'package:zera/features/backend/data/models/capabilities_response.dart';

enum BackendReachability { unknown, checking, connected, disconnected, error }

class BackendConnectionState {
  const BackendConnectionState({
    required this.reachability,
    this.backendVersion,
    this.userMessage,
    this.capabilities,
    this.lastSuccessAt,
    this.latencyMs,
  });

  final BackendReachability reachability;
  final String? backendVersion;
  final String? userMessage;
  final CapabilitiesResponse? capabilities;
  final DateTime? lastSuccessAt;
  final int? latencyMs;

  bool get isAiAvailable => capabilities?.features.aiChat == true;

  BackendConnectionState copyWith({
    BackendReachability? reachability,
    String? backendVersion,
    String? userMessage,
    CapabilitiesResponse? capabilities,
    DateTime? lastSuccessAt,
    int? latencyMs,
    bool clearError = false,
  }) {
    return BackendConnectionState(
      reachability: reachability ?? this.reachability,
      backendVersion: backendVersion ?? this.backendVersion,
      userMessage: clearError ? null : (userMessage ?? this.userMessage),
      capabilities: capabilities ?? this.capabilities,
      lastSuccessAt: lastSuccessAt ?? this.lastSuccessAt,
      latencyMs: latencyMs ?? this.latencyMs,
    );
  }

  static const initial = BackendConnectionState(
    reachability: BackendReachability.unknown,
  );
}
