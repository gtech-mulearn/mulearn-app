import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:mulearn_app/features/profile/presentation/screens/public_profile_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// The backend ranks mentors among mentors and enablers among enablers
/// (`get_karma_rank`), so only everyone else's rank is a place on the
/// Students board. The tile must say which rank it is, and open that board
/// only when the number is from it.
void main() {
  Future<void> pump(
    WidgetTester tester, {
    required List<String> roles,
    String at = '/me',
  }) async {
    FakeResponse profile() {
      final body = loadFixture('dev/user_profile');
      final response = Map<String, dynamic>.of(
        body['response'] as Map<String, dynamic>,
      );
      response['roles'] = roles;
      response['role_verification'] = <dynamic>[];
      response['rank'] = 9;
      return FakeResponse(200, {...body, 'response': response});
    }

    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture('dev/user_info')),
      'GET /api/v1/dashboard/profile/user-profile/': (_) => profile(),
      'GET /api/v1/dashboard/profile/user-profile/someone@mulearn/': (_) =>
          profile(),
      'GET /api/v1/dashboard/profile/': (_) =>
          FakeResponse(200, loadFixture('dev/editable_profile')),
    });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: at,
      routes: [
        GoRoute(path: '/me', builder: (_, _) => const ProfileScreen()),
        GoRoute(
          path: '/u/:muid',
          builder: (_, s) =>
              PublicProfileScreen(muid: s.pathParameters['muid']!),
        ),
        GoRoute(
          path: '/leaderboard',
          builder: (_, _) => const Text('the students board'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 6000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          theme: MuThemeData.light(),
          routerConfig: router,
        ),
      ),
    );
    await settle(tester);
  }

  testWidgets("a learner's rank opens the Students board", (tester) async {
    await pump(tester, roles: ['Student']);

    await tester.tap(find.text('Rank'));
    await settle(tester);

    expect(find.text('the students board'), findsOneWidget);
  });

  testWidgets('the profile scrolls with no status-bar inset', (tester) async {
    await pump(tester, roles: ['Student']);

    await tester.drag(find.text('Karma').first, const Offset(0, -400));
    await settle(tester);

    expect(tester.takeException(), isNull);
  });

  for (final role in ['Mentor', 'Enabler']) {
    testWidgets("a $role's rank is named and opens no board", (tester) async {
      await pump(tester, roles: ['Student', role]);

      expect(find.text('$role rank'), findsOneWidget);
      expect(find.text('Rank'), findsNothing);
      await tester.tap(find.text('$role rank'));
      await settle(tester);

      expect(find.text('the students board'), findsNothing);
    });
  }

  testWidgets("someone else's rank doesn't leave their profile", (
    tester,
  ) async {
    await pump(tester, roles: ['Student'], at: '/u/someone@mulearn');

    await tester.tap(find.text('Rank'));
    await settle(tester);

    expect(find.text('the students board'), findsNothing);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
