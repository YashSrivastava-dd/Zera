import 'package:zera/features/backend/application/backend_connection_notifier.dart';
import 'package:zera/features/backend/application/backend_reachability.dart';
import 'package:zera/features/backend/providers/backend_providers.dart';

/// Prevents network I/O during widget tests.
class IdleBackendConnectionNotifier extends BackendConnectionNotifier {
  @override
  BackendConnectionState build() {
    return const BackendConnectionState(
      reachability: BackendReachability.disconnected,
    );
  }

  @override
  Future<void> refresh({bool userInitiated = false}) async {}
}

final idleBackendOverrides = [
  backendConnectionProvider.overrideWith(IdleBackendConnectionNotifier.new),
];
