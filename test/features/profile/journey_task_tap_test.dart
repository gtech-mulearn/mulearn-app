import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/app/journey_task_route.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/journey_screen.dart';
import 'package:mulearn_app/features/tasks/domain/entities/task_catalog_item.dart';
import 'package:mulearn_app/features/tasks/presentation/providers/tasks_controller.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// "Pick any task and start": a task in a level opens its page, found in the
/// task catalogue by hashtag (the levels list carries no task id).
void main() {
  Future<void> pump(WidgetTester tester) async {
    Map<String, dynamic> task(String name, String hashtag) => {
      'task_name': name,
      'active': true,
      'completed': false,
      'karma': 100,
      'hashtag': hashtag,
    };
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/profile/get-user-levels/': (_) =>
          const FakeResponse(200, <String, dynamic>{}),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
    });
    adapter.routes['GET /api/v1/dashboard/profile/get-user-levels/'] = (_) =>
        FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {'general': <String>[]},
          'response': [
            {
              'name': 'lvl1',
              'karma': 200,
              'tasks': [
                task('Introduce yourself', '#MY-INTRO'),
                task('Unlisted task', '#not-in-catalogue'),
              ],
            },
          ],
        });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        tasksControllerProvider.overrideWith(
          (_) async => [
            TaskCatalogItem(
              id: 't1',
              title: 'Introduce yourself',
              karma: 100,
              completed: false,
              category: TaskCategory.values.first,
              hashtag: '#my-intro',
            ),
          ],
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) =>
              const JourneyScreen(taskRouteFor: journeyTaskRoute),
        ),
        GoRoute(
          path: '/tasks/:id',
          builder: (_, s) => Text('task page ${s.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1170, 4000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
    await tester.tap(find.text('Level 1').last);
    await tester.pumpAndSettle();
  }

  testWidgets("a level's tasks scroll to the sheet's edge, uncut", (
    tester,
  ) async {
    await pump(tester);

    final list = find.ancestor(
      of: find.text('Unlisted task'),
      matching: find.byType(ListView),
    );
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    expect(tester.getBottomLeft(list.first).dy, screen.height);
  });

  testWidgets('a task in the catalogue opens its page', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Introduce yourself'));
    await tester.pumpAndSettle();

    expect(find.text('task page t1'), findsOneWidget);
  });

  testWidgets('one that is not listed there stays put', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Unlisted task'));
    await tester.pumpAndSettle();

    expect(find.textContaining('task page'), findsNothing);
    expect(find.text('Unlisted task'), findsOneWidget);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
