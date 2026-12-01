import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/app/app.dart';
import 'package:mulearn_app/app/app_router.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:mulearn_app/features/splash/presentation/screens/splash_screen.dart';

import '../support/fake_http_adapter.dart';
import '../support/fake_secure_storage.dart';

/// Seen on a release build (2026-11-30): opening the app signed out left the
/// splash screen's white status-bar icons on the light sign-in screen.
void main() {
  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  Future<GoRouter> pumpFromSplash(
    WidgetTester tester, {
    Brightness phone = Brightness.light,
  }) async {
    tester.platformDispatcher.platformBrightnessTestValue = phone;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
        GoRoute(path: '/sign-in', builder: (_, _) => const SignInScreen()),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          goRouterProvider.overrideWithValue(router),
          secureStorageProvider.overrideWithValue(FakeSecureStorage()),
          dioProvider.overrideWithValue(fakeDio(FakeHttpAdapter(const {}))),
        ],
        child: const MulearnApp(),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> open(WidgetTester tester, GoRouter router, String path) async {
    router.go(path);
    await tester.pumpAndSettle();
  }

  testWidgets('sign-in after the splash has dark icons in light mode', (
    tester,
  ) async {
    final router = await pumpFromSplash(tester);
    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.light);

    await open(tester, router, '/sign-in');

    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.dark);
    // iOS reads the brightness of the bar's background instead.
    expect(SystemChrome.latestStyle?.statusBarBrightness, Brightness.light);
  });

  testWidgets('sign-in has light icons in dark mode', (tester) async {
    final router = await pumpFromSplash(tester, phone: Brightness.dark);

    await open(tester, router, '/sign-in');

    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.light);
    expect(SystemChrome.latestStyle?.statusBarBrightness, Brightness.dark);
  });

  testWidgets('a screen with its own style still wins over the default', (
    tester,
  ) async {
    final router = await pumpFromSplash(tester);
    await open(tester, router, '/sign-in');

    await open(tester, router, '/');

    expect(SystemChrome.latestStyle?.statusBarIconBrightness, Brightness.light);
  });
}
