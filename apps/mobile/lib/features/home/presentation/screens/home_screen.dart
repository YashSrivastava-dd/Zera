import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zera/core/constants/app_constants.dart';
import 'package:zera/core/theme/app_theme.dart';
import 'package:zera/features/dev/presentation/screens/diagnostics_screen.dart';
import 'package:zera/features/home/presentation/widgets/backend_status_indicator.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const String routePath = '/';
  static const String routeName = 'home';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              if (kDebugMode)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.push(DiagnosticsScreen.routePath),
                    child: const Text('Diagnostics'),
                  ),
                ),
              const Spacer(),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppTheme.accentBlue, AppTheme.accentEmerald],
                ).createShader(bounds),
                child: Text(
                  AppConstants.appName,
                  style: textTheme.headlineLarge?.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                AppConstants.taglineLine1,
                style: textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                AppConstants.taglineLine2,
                style: textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              const BackendStatusIndicator(),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
