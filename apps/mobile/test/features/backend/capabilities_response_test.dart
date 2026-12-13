import 'package:flutter_test/flutter_test.dart';
import 'package:zera/features/backend/data/models/capabilities_response.dart';

void main() {
  test('parses capabilities with AI disabled', () {
    final model = CapabilitiesResponse.fromJson({
      'backend_available': true,
      'version': '0.1.0',
      'features': {
        'ai_chat': false,
        'voice_processing': false,
        'ollama': false,
      },
    });
    expect(model.backendAvailable, isTrue);
    expect(model.features.aiChat, isFalse);
  });

  test('tracks unknown future flags', () {
    final model = CapabilitiesResponse.fromJson({
      'backend_available': true,
      'version': '0.1.0',
      'features': {'ai_chat': false, 'future_module': true},
    });
    expect(model.features.unknownFlags['future_module'], isTrue);
  });
}
