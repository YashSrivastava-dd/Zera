import 'package:flutter/foundation.dart';

/// Compile-time environment (see --dart-define).
enum AppEnvironment { development, testing, production }

/// Centralised app environment; no secrets — only public base URLs.
class EnvironmentConfig {
  EnvironmentConfig({
    required this.environment,
    required String apiBaseUrl,
    required this.autoConnectOnStartup,
  }) : apiBaseUrl = normalizeBaseUrl(apiBaseUrl);

  final AppEnvironment environment;
  final String apiBaseUrl;
  final bool autoConnectOnStartup;

  static const String _envKey = 'ZERA_ENV';
  static const String _apiBaseUrlKey = 'API_BASE_URL';
  static const String _autoConnectKey = 'ZERA_AUTO_CONNECT';

  factory EnvironmentConfig.fromDartDefines() {
    const envRaw = String.fromEnvironment(_envKey, defaultValue: 'development');
    const baseUrl = String.fromEnvironment(
      _apiBaseUrlKey,
      defaultValue: 'http://127.0.0.1:8000',
    );
    const autoConnect = bool.fromEnvironment(
      _autoConnectKey,
      defaultValue: true,
    );

    return EnvironmentConfig(
      environment: _parseEnvironment(envRaw),
      apiBaseUrl: normalizeBaseUrl(baseUrl),
      autoConnectOnStartup: autoConnect,
    );
  }

  static AppEnvironment _parseEnvironment(String raw) {
    switch (raw.toLowerCase()) {
      case 'testing':
      case 'test':
        return AppEnvironment.testing;
      case 'production':
      case 'prod':
        return AppEnvironment.production;
      case 'development':
      case 'dev':
      default:
        return AppEnvironment.development;
    }
  }

  static String normalizeBaseUrl(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) {
      return 'http://127.0.0.1:8000';
    }
    return trimmed.endsWith('/')
        ? trimmed.substring(0, trimmed.length - 1)
        : trimmed;
  }

  bool get isProduction => environment == AppEnvironment.production;

  bool get showDiagnostics => kDebugMode && !isProduction;

  String get safeDisplayBaseUrl {
    try {
      final uri = Uri.parse(apiBaseUrl);
      return uri.hasPort
          ? '${uri.scheme}://${uri.host}:${uri.port}'
          : '${uri.scheme}://${uri.host}';
    } catch (_) {
      return apiBaseUrl;
    }
  }
}
