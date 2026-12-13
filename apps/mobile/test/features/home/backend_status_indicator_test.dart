import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zera/features/backend/application/backend_reachability.dart';
import 'package:zera/features/backend/providers/backend_providers.dart';
import 'package:zera/features/home/presentation/widgets/backend_status_indicator.dart';

import '../../helpers/test_provider_overrides.dart';

void main() {
  testWidgets('renders local mode when disconnected', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: idleBackendOverrides,
        child: const MaterialApp(home: Scaffold(body: BackendStatusIndicator())),
      ),
    );
    expect(find.text('Local mode'), findsOneWidget);
  });

  testWidgets('renders connected label when provider reports connected', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendConnectionProvider.overrideWith(() => _ConnectedNotifier()),
        ],
        child: const MaterialApp(
          home: Scaffold(body: BackendStatusIndicator()),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Backend connected'), findsOneWidget);
    expect(find.text('API v0.1.0'), findsOneWidget);
  });
}

class _ConnectedNotifier extends IdleBackendConnectionNotifier {
  @override
  BackendConnectionState build() {
    return const BackendConnectionState(
      reachability: BackendReachability.connected,
      backendVersion: '0.1.0',
    );
  }
}
