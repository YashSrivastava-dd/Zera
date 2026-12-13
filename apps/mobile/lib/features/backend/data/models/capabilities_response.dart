class FeatureFlags {
  const FeatureFlags({
    this.aiChat = false,
    this.voiceProcessing = false,
    this.ollama = false,
    this.semanticMemory = false,
    this.cloudAi = false,
    this.dailyPlanning = false,
    this.financialAnalysis = false,
    this.healthInsights = false,
    this.spiritualLearning = false,
    this.vedicAstrology = false,
    this.unknownFlags = const {},
  });

  final bool aiChat;
  final bool voiceProcessing;
  final bool ollama;
  final bool semanticMemory;
  final bool cloudAi;
  final bool dailyPlanning;
  final bool financialAnalysis;
  final bool healthInsights;
  final bool spiritualLearning;
  final bool vedicAstrology;
  final Map<String, bool> unknownFlags;

  static const _knownKeys = {
    'ai_chat',
    'voice_processing',
    'ollama',
    'semantic_memory',
    'cloud_ai',
    'daily_planning',
    'financial_analysis',
    'health_insights',
    'spiritual_learning',
    'vedic_astrology',
  };

  factory FeatureFlags.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const FeatureFlags();
    }
    bool flag(String key) => json[key] == true;
    final unknown = <String, bool>{};
    for (final entry in json.entries) {
      if (!_knownKeys.contains(entry.key) && entry.value is bool) {
        unknown[entry.key] = entry.value as bool;
      }
    }
    return FeatureFlags(
      aiChat: flag('ai_chat'),
      voiceProcessing: flag('voice_processing'),
      ollama: flag('ollama'),
      semanticMemory: flag('semantic_memory'),
      cloudAi: flag('cloud_ai'),
      dailyPlanning: flag('daily_planning'),
      financialAnalysis: flag('financial_analysis'),
      healthInsights: flag('health_insights'),
      spiritualLearning: flag('spiritual_learning'),
      vedicAstrology: flag('vedic_astrology'),
      unknownFlags: unknown,
    );
  }
}

class CapabilitiesResponse {
  const CapabilitiesResponse({
    required this.backendAvailable,
    required this.version,
    required this.features,
  });

  final bool backendAvailable;
  final String version;
  final FeatureFlags features;

  factory CapabilitiesResponse.fromJson(Map<String, dynamic> json) {
    final featuresJson = json['features'];
    return CapabilitiesResponse(
      backendAvailable: json['backend_available'] == true,
      version: json['version'] as String? ?? '',
      features: FeatureFlags.fromJson(
        featuresJson is Map<String, dynamic>
            ? featuresJson
            : featuresJson is Map
            ? Map<String, dynamic>.from(featuresJson)
            : null,
      ),
    );
  }
}
