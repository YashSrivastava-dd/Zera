import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zera/app/router/app_router.dart';
import 'package:zera/core/constants/app_constants.dart';
import 'package:zera/core/theme/app_theme.dart';

class ZeraApp extends ConsumerWidget {
  const ZeraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: AppTheme.dark,
      routerConfig: router,
    );
  }
}
