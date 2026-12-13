import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zera/core/theme/app_theme.dart';
import 'package:zera/features/backend/application/backend_reachability.dart';
import 'package:zera/features/backend/providers/backend_providers.dart';

class BackendStatusIndicator extends ConsumerWidget {
  const BackendStatusIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connection = ref.watch(backendConnectionProvider);
    final notifier = ref.read(backendConnectionProvider.notifier);

    final (Color color, String label) = _labelFor(connection);

    return Material(
      color: Colors.white.withValues(alpha: 0.04),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Theme.of(context).textTheme.titleSmall),
                  if (connection.reachability ==
                          BackendReachability.connected &&
                      connection.backendVersion != null)
                    Text(
                      'API v${connection.backendVersion}',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: AppTheme.secondaryText),
                    ),
                  if (connection.userMessage != null &&
                      connection.reachability == BackendReachability.error)
                    Text(
                      connection.userMessage!,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: AppTheme.secondaryText),
                    ),
                ],
              ),
            ),
            if (connection.reachability != BackendReachability.checking)
              TextButton(
                onPressed: () => notifier.refresh(userInitiated: true),
                child: const Text('Retry'),
              ),
          ],
        ),
      ),
    );
  }

  (Color, String) _labelFor(BackendConnectionState connection) {
    return switch (connection.reachability) {
      BackendReachability.connected => (
        AppTheme.accentEmerald,
        'Backend connected',
      ),
      BackendReachability.checking => (Colors.amber, 'Checking connection'),
      BackendReachability.error => (Colors.redAccent, 'Connection error'),
      BackendReachability.disconnected ||
      BackendReachability.unknown => (Colors.grey, 'Local mode'),
    };
  }
}
