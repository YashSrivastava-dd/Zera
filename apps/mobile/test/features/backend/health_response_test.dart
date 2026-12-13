import 'package:flutter_test/flutter_test.dart';
import 'package:zera/features/backend/data/models/health_response.dart';

void main() {
  test('parses root health JSON', () {
    final model = HealthResponse.fromJson({
      'status': 'healthy',
      'application': 'ZERA',
      'version': '0.1.0',
    });
    expect(model.status, 'healthy');
    expect(model.application, 'ZERA');
    expect(model.version, '0.1.0');
    expect(model.environment, isNull);
  });

  test('parses versioned health timestamp', () {
    final model = HealthResponse.fromJson({
      'status': 'healthy',
      'application': 'ZERA',
      'version': '0.1.0',
      'environment': 'development',
      'timestamp': '2026-12-13T14:32:32.499449Z',
    });
    expect(model.environment, 'development');
    expect(model.timestamp, isNotNull);
  });
}
