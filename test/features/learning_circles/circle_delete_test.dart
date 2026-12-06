import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mulearn_app/core/auth/current_user_claims.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/circle_filter.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/learning_circle.dart';
import 'package:mulearn_app/features/learning_circles/domain/entities/learning_circle_page.dart';
import 'package:mulearn_app/features/learning_circles/domain/repositories/learning_circles_repository.dart';
import 'package:mulearn_app/features/learning_circles/presentation/providers/learning_circles_controller.dart';
import 'package:mulearn_app/features/learning_circles/presentation/screens/learning_circle_detail_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

class MockLearningCirclesRepository extends Mock
    implements LearningCirclesRepository {}

const _id = '463e9e4a-7255-431d-95f9-5bd181a48d12';
const _base = '/api/v1/dashboard/learningcircle';
const _creator = 'fixture-user@mulearn';

const _circle = LearningCircle(
  id: _id,
  ig: 'Ui Ux',
  title: 'Figma to Production',
  totalMembers: 3,
);

/// #238: deleting a circle drops it from "Your circles" and the catalogue,
/// and closes the circle's screen.
void main() {
  group('CircleActionsController.deleteCircle', () {
    late MockLearningCirclesRepository repo;
    late int myCirclesCalls;
    late int catalogueCalls;

    setUp(() {
      repo = MockLearningCirclesRepository();
      myCirclesCalls = 0;
      catalogueCalls = 0;
      when(() => repo.getMyCircles()).thenAnswer((_) async {
        myCirclesCalls++;
        return [_circle];
      });
      when(() => repo.getCircles(pageIndex: 1)).thenAnswer((_) async {
        catalogueCalls++;
        return const LearningCirclePage(circles: [_circle], hasNext: false);
      });
    });

    Future<ProviderContainer> container({bool listenToActions = true}) async {
      final c = ProviderContainer(
        retry: (_, _) => null,
        overrides: [learningCirclesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(c.dispose);
      c
        ..listen(myCirclesProvider, (_, _) {})
        ..listen(
          circlesListControllerProvider(const CircleFilter()),
          (_, _) {},
        );
      if (listenToActions) c.listen(circleActionsControllerProvider, (_, _) {});
      await c.read(myCirclesProvider.future);
      await c.read(circlesListControllerProvider(const CircleFilter()).future);
      return c;
    }

    test('a successful delete refetches my circles and the catalogue, '
        'but not the deleted circle', () async {
      when(() => repo.deleteCircle(_id)).thenAnswer((_) async {});
      final c = await container();

      final ok = await c
          .read(circleActionsControllerProvider.notifier)
          .deleteCircle(_id);
      await c.read(myCirclesProvider.future);
      await c.read(circlesListControllerProvider(const CircleFilter()).future);

      expect(ok, isTrue);
      expect(myCirclesCalls, 2);
      expect(catalogueCalls, 2);
      verifyNever(() => repo.getCircleDetail(any()));
    });

    test('a failed delete refreshes nothing', () async {
      when(
        () => repo.deleteCircle(_id),
      ).thenThrow(const ApiException(message: 'Not allowed', statusCode: 403));
      final c = await container();

      final ok = await c
          .read(circleActionsControllerProvider.notifier)
          .deleteCircle(_id);
      await c.read(myCirclesProvider.future);

      expect(ok, isFalse);
      expect(c.read(circleActionsControllerProvider).hasError, isTrue);
      expect(myCirclesCalls, 1);
      expect(catalogueCalls, 1);
    });

    test('the lists still refresh when the screen closes mid-delete', () async {
      final reply = Completer<void>();
      when(() => repo.deleteCircle(_id)).thenAnswer((_) => reply.future);
      final c = await container(listenToActions: false);
      final sub = c.listen(circleActionsControllerProvider, (_, _) {});

      final delete = c
          .read(circleActionsControllerProvider.notifier)
          .deleteCircle(_id);
      sub.close(); // the sheet that started it is gone
      await Future<void>.delayed(Duration.zero);
      reply.complete();

      expect(await delete, isTrue);
      await c.read(myCirclesProvider.future);
      expect(myCirclesCalls, 2);
    });
  });

  group('deleting from the circle screen', () {
    late FakeHttpAdapter adapter;

    Future<GoRouter> pump(
      WidgetTester tester, {
      required String initialLocation,
      FakeResponse? detail,
    }) async {
      adapter = FakeHttpAdapter({
        'GET $_base/info/$_id/': (_) =>
            detail ?? FakeResponse(200, loadFixture('dev/circle_detail')),
        'GET $_base/members/$_id/': (_) =>
            FakeResponse(200, loadFixture('dev/circle_members')),
        'GET $_base/meeting/list/$_id/': (_) =>
            FakeResponse(200, loadFixture('dev/meeting_list_page1')),
        'DELETE $_base/delete/$_id/': (_) => const FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {
            'general': ['Learning Circle deleted successfully'],
          },
          'response': <String, dynamic>{},
        }),
      });
      final tokens = TokenStorage(FakeSecureStorage());
      await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
      final container = ProviderContainer(
        retry: (_, _) => null,
        overrides: [
          dioProvider.overrideWithValue(fakeDio(adapter)),
          tokenStorageProvider.overrideWithValue(tokens),
          currentUserMuidProvider.overrideWith((_) async => _creator),
        ],
      );
      addTearDown(container.dispose);
      final router = GoRouter(
        initialLocation: initialLocation,
        routes: [
          GoRoute(path: '/', builder: (_, _) => const Text('home')),
          GoRoute(path: '/circles', builder: (_, _) => const Text('circles')),
          GoRoute(
            path: '/circles/:id',
            builder: (_, state) => LearningCircleDetailScreen(
              circleId: state.pathParameters['id']!,
            ),
          ),
        ],
      );
      addTearDown(router.dispose);
      tester.view.physicalSize = const Size(1080, 12000);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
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
      return router;
    }

    Future<void> deleteIt(WidgetTester tester) async {
      await tester.tap(find.byTooltip('Edit circle'));
      await settle(tester);
      await tester.tap(find.text('Delete circle'));
      await settle(tester);
      expect(find.text('Delete Figma to Production?'), findsOneWidget);
      await tester.tap(find.widgetWithText(MuButton, 'Delete'));
      await settle(tester);
      await tester.pumpAndSettle();
    }

    Future<void> drainToast(WidgetTester tester) async {
      await tester.pump(const Duration(seconds: 10));
      await tester.pump(const Duration(seconds: 1));
    }

    testWidgets('after deleting, the circle screen is popped', (tester) async {
      final router = await pump(tester, initialLocation: '/');
      unawaited(router.push('/circles/$_id'));
      await settle(tester);
      expect(find.text('Figma to Production'), findsWidgets);

      await deleteIt(tester);

      expect(adapter.requests.where((r) => r.method == 'DELETE'), hasLength(1));
      expect(find.byType(LearningCircleDetailScreen), findsNothing);
      expect(find.text('home'), findsOneWidget);
      expect(find.text('Circle deleted'), findsOneWidget);
      expect(
        adapter.requests.where((r) => r.uri.path == '$_base/info/$_id/'),
        hasLength(1),
        reason: "the deleted circle isn't refetched",
      );
      await drainToast(tester);
    });

    testWidgets('opened from a link, it goes to the circles list', (
      tester,
    ) async {
      await pump(tester, initialLocation: '/circles/$_id');

      await deleteIt(tester);

      expect(find.byType(LearningCircleDetailScreen), findsNothing);
      expect(find.text('circles'), findsOneWidget);
      await drainToast(tester);
    });

    testWidgets('a circle that no longer exists says so', (tester) async {
      await pump(
        tester,
        initialLocation: '/circles/$_id',
        detail: const FakeResponse(404, {
          'hasError': true,
          'statusCode': 404,
          'message': {
            'general': ['Learning Circle not found'],
          },
          'response': <String, dynamic>{},
        }),
      );

      expect(find.text('This circle no longer exists'), findsOneWidget);
      await tester.tap(find.widgetWithText(MuButton, 'Go back'));
      await settle(tester);
      expect(find.text('circles'), findsOneWidget);
    });
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
