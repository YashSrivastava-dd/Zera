import 'package:flutter_test/flutter_test.dart';
import 'package:zera/core/config/environment_config.dart';

void main() {
  test('default development base URL is loopback', () {
    final config = EnvironmentConfig(
      environment: AppEnvironment.development,
      apiBaseUrl: 'http://127.0.0.1:8000',
      autoConnectOnStartup: true,
    );
    expect(config.apiBaseUrl, 'http://127.0.0.1:8000');
    expect(config.safeDisplayBaseUrl, 'http://127.0.0.1:8000');
  });

  test('strips trailing slash from base URL', () {
    final config = EnvironmentConfig(
      environment: AppEnvironment.development,
      apiBaseUrl: 'http://127.0.0.1:8000/',
      autoConnectOnStartup: false,
    );
    expect(config.apiBaseUrl, 'http://127.0.0.1:8000');
  });
}
