import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zera/features/dev/presentation/screens/diagnostics_screen.dart';
import 'package:zera/features/home/presentation/screens/home_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: HomeScreen.routePath,
    routes: [
      GoRoute(
        path: HomeScreen.routePath,
        name: HomeScreen.routeName,
        builder: (context, state) => const HomeScreen(),
      ),
      if (kDebugMode)
        GoRoute(
          path: DiagnosticsScreen.routePath,
          name: DiagnosticsScreen.routeName,
          builder: (context, state) => const DiagnosticsScreen(),
        ),
    ],
  );
});
