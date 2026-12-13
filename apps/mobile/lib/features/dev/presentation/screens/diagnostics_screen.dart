import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zera/core/constants/app_constants.dart';
import 'package:zera/core/theme/app_theme.dart';
import 'package:zera/features/backend/providers/backend_providers.dart';

class DiagnosticsScreen extends ConsumerWidget {
  const DiagnosticsScreen({super.key});

  static const String routePath = '/dev/diagnostics';
  static const String routeName = 'diagnostics';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(environmentConfigProvider);
    final connection = ref.watch(backendConnectionProvider);
    final notifier = ref.read(backendConnectionProvider.notifier);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Diagnostics'),
        backgroundColor: AppTheme.background,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tile('App', AppConstants.appName),
          _tile('App version', '0.1.0+1'),
          _tile('Environment', env.environment.name),
          _tile('Backend URL', env.safeDisplayBaseUrl),
          _tile('Reachability', connection.reachability.name),
          _tile('Backend version', connection.backendVersion ?? '—'),
          _tile(
            'Last success (UTC)',
            connection.lastSuccessAt?.toIso8601String() ?? '—',
          ),
          _tile('Latency (ms)', connection.latencyMs?.toString() ?? '—'),
          _tile(
            'AI chat (capabilities)',
            connection.isAiAvailable ? 'enabled' : 'disabled',
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => notifier.refresh(userInitiated: true),
            child: const Text('Run health check'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => notifier.refresh(userInitiated: true),
            child: const Text('Retry connection'),
          ),
        ],
      ),
    );
  }

  Widget _tile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.secondaryText)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: AppTheme.primaryText)),
        ],
      ),
    );
  }
}
