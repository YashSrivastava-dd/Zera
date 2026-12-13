/// Runtime configuration without secrets (no backend credentials in the client).
abstract final class AppConfig {
  static const bool enableCloudAi = false;
  static const bool enableRemoteSync = false;
  static const String apiVersion = 'v1';
}
