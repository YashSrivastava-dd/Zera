import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zera/app/app.dart';
import 'package:zera/core/config/app_config.dart';
import 'package:zera/core/constants/app_constants.dart';
import 'package:zera/features/home/presentation/screens/home_screen.dart';

import 'helpers/test_provider_overrides.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpZeraApp(WidgetTester tester, {MediaQueryData? media}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: idleBackendOverrides,
        child: MediaQuery(
          data: media ?? MediaQueryData.fromView(tester.view),
          child: const ZeraApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('application launches successfully', (tester) async {
    await pumpZeraApp(tester);
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('ZERA branding is visible', (tester) async {
    await pumpZeraApp(tester);
    expect(find.text(AppConstants.appName), findsOneWidget);
  });

  testWidgets('application tagline is visible', (tester) async {
    await pumpZeraApp(tester);
    expect(find.text(AppConstants.taglineLine1), findsOneWidget);
    expect(find.text(AppConstants.taglineLine2), findsOneWidget);
  });

  testWidgets('initial navigation resolves to home', (tester) async {
    await pumpZeraApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('startup works without backend connectivity', (tester) async {
    expect(AppConfig.enableRemoteSync, isFalse);
    expect(AppConfig.enableCloudAi, isFalse);
    await pumpZeraApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('compact screen sizes do not overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await pumpZeraApp(tester);
    expect(tester.takeException(), isNull);
    expect(find.text(AppConstants.appName), findsOneWidget);
  });

  testWidgets('increased text scaling does not break layout', (tester) async {
    await pumpZeraApp(
      tester,
      media: MediaQueryData.fromView(tester.view)
          .copyWith(textScaler: const TextScaler.linear(2.0)),
    );
    expect(tester.takeException(), isNull);
    expect(find.text(AppConstants.taglineLine1), findsOneWidget);
  });
}
