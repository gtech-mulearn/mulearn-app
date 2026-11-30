import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/profile_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// Your own profile lists the groups the server says you're in
/// (`ig-edit`), also when `user-profile` leaves them out.
void main() {
  Future<void> pump(
    WidgetTester tester, {
    required String level,
    required List<String> joined,
  }) async {
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture('dev/user_info')),
      'GET /api/v1/dashboard/profile/user-profile/': (_) {
        final body = loadFixture('dev/user_profile');
        final response = Map<String, dynamic>.of(
          body['response'] as Map<String, dynamic>,
        );
        response['level'] = level;
        response['max_interest_groups'] = level == 'lvl5' ? 6 : 3;
        response['interest_groups'] = <dynamic>[];
        return FakeResponse(200, {...body, 'response': response});
      },
      'GET /api/v1/dashboard/profile/ig-edit/': (_) => FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': [
          for (final name in joined) {'id': name, 'name': name},
        ],
      }),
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
      routes: [
        GoRoute(path: '/', builder: (_, _) => const ProfileScreen()),
        GoRoute(
          path: '/interest-groups/:id',
          builder: (_, s) => Text('group ${s.pathParameters['id']}'),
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
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets('groups missing from the profile still show', (tester) async {
    await pump(tester, level: 'lvl4', joined: ['Web Development', 'AI']);

    expect(find.text('Web Development'), findsOneWidget);
    expect(find.text('AI'), findsOneWidget);
    expect(find.textContaining('Interest Groups to get'), findsNothing);
  });

  testWidgets('a group chip opens its group', (tester) async {
    await pump(tester, level: 'lvl1', joined: ['AI']);

    await tester.tap(find.text('AI'));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(find.text('group AI'), findsOneWidget);
  });

  testWidgets('badges are called badges, not tasks done', (tester) async {
    await pump(tester, level: 'lvl1', joined: []);

    expect(find.text('Tasks done'), findsNothing);
    expect(find.text('Badges'), findsOneWidget);
  });

  testWidgets('with none, the invitation names your limit', (tester) async {
    await pump(tester, level: 'lvl5', joined: []);

    expect(
      find.text('Join up to 6 Interest Groups to get their tasks.'),
      findsOneWidget,
    );
  });
}
