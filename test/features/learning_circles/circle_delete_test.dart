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

const _other = LearningCircle(
  id: 'b1f0c2d3-0000-4000-8000-000000000002',
  ig: 'Web Development',
  title: 'React Study Group',
  totalMembers: 5,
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

    test('a deleted circle stays hidden when the refresh fails', () async {
      when(() => repo.deleteCircle(_id)).thenAnswer((_) async {});
      final c = await container();
      // The delete lands, but both lists fail to refetch.
      when(
        () => repo.getMyCircles(),
      ).thenThrow(const ApiException(message: 'Server error', statusCode: 500));
      when(
        () => repo.getCircles(pageIndex: 1),
      ).thenThrow(const ApiException(message: 'Server error', statusCode: 500));

      final ok = await c
          .read(circleActionsControllerProvider.notifier)
          .deleteCircle(_id);
      await expectLater(c.read(myCirclesProvider.future), throwsA(anything));
      await expectLater(
        c.read(circlesListControllerProvider(const CircleFilter()).future),
        throwsA(anything),
      );

      expect(ok, isTrue);
      final deleted = c.read(deletedCirclesProvider);
      final mine = c.read(myCirclesProvider);
      // The old rows are kept, deleted circle included...
      expect(mine.value, [_circle]);
      // ...but what the screen shows leaves it out.
      expect(withoutDeleted(mine.value!, deleted), isEmpty);
      final shown = shownCircles(
        c.read(circlesListControllerProvider(const CircleFilter())),
        deleted: deleted,
      );
      expect(shown?.items, isEmpty);
      expect(shown?.loadMoreError, isNotNull, reason: 'with a retry');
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

    test('a page that lands after the delete refresh is dropped', () async {
      // Page 1 says there's more; page 2 (with the circle) is still on its
      // way when the delete refreshes the catalogue.
      when(() => repo.getCircles(pageIndex: 1)).thenAnswer((_) async {
        catalogueCalls++;
        return catalogueCalls == 1
            ? const LearningCirclePage(circles: [_other], hasNext: true)
            : const LearningCirclePage(circles: [_other], hasNext: false);
      });
      final page2 = Completer<LearningCirclePage>();
      when(() => repo.getCircles(pageIndex: 2)).thenAnswer((_) => page2.future);
      when(() => repo.deleteCircle(_id)).thenAnswer((_) async {});
      final c = await container();
      final list = circlesListControllerProvider(const CircleFilter());

      final loading = c.read(list.notifier).loadMore();
      await c.read(circleActionsControllerProvider.notifier).deleteCircle(_id);
      await c.read(list.future);
      page2.complete(
        const LearningCirclePage(circles: [_circle], hasNext: false),
      );
      await loading;

      final shown = c.read(list).value!;
      expect(shown.items.map((x) => x.id), [_other.id]);
      expect(shown.isLoadingMore, isFalse);
    });

    test(
      'no page is asked for while the delete refresh reloads page 1',
      () async {
        final refreshed = Completer<LearningCirclePage>();
        when(() => repo.getCircles(pageIndex: 1)).thenAnswer((_) {
          catalogueCalls++;
          return catalogueCalls == 1
              ? Future.value(
                  const LearningCirclePage(circles: [_other], hasNext: true),
                )
              : refreshed.future;
        });
        when(() => repo.getCircles(pageIndex: 2)).thenAnswer(
          (_) async =>
              const LearningCirclePage(circles: [_circle], hasNext: false),
        );
        when(() => repo.deleteCircle(_id)).thenAnswer((_) async {});
        final c = await container();
        final list = circlesListControllerProvider(const CircleFilter());

        await c
            .read(circleActionsControllerProvider.notifier)
            .deleteCircle(_id);
        // A scroll while page 1 reloads, over the old rows.
        expect(c.read(list).isLoading, isTrue);
        final scrolled = c.read(list.notifier).loadMore();
        refreshed.complete(
          const LearningCirclePage(circles: [_other], hasNext: true),
        );
        await scrolled;
        await c.read(list.future);

        verifyNever(() => repo.getCircles(pageIndex: 2));
        expect(c.read(list).value!.items.map((x) => x.id), [_other.id]);
      },
    );

    test(
      "a page from before a refresh doesn't free the next one early",
      () async {
        when(() => repo.getCircles(pageIndex: 1)).thenAnswer(
          (_) async =>
              const LearningCirclePage(circles: [_other], hasNext: true),
        );
        final pages = <Completer<LearningCirclePage>>[];
        when(() => repo.getCircles(pageIndex: 2)).thenAnswer((_) {
          final page = Completer<LearningCirclePage>();
          pages.add(page);
          return page.future;
        });
        final c = await container();
        final list = circlesListControllerProvider(const CircleFilter());

        final old = c.read(list.notifier).loadMore();
        c.invalidate(list);
        await c.read(list.future);
        final current = c.read(list.notifier).loadMore();
        expect(pages, hasLength(2));

        pages[0].complete(
          const LearningCirclePage(circles: [_circle], hasNext: false),
        );
        await old;
        // The newer request is still the one in flight: no third request.
        expect(identical(c.read(list.notifier).loadMore(), current), isTrue);
        expect(pages, hasLength(2));

        pages[1].complete(
          const LearningCirclePage(circles: [], hasNext: false),
        );
        await current;
        expect(c.read(list).value!.items.map((x) => x.id), [_other.id]);
      },
    );

    test(
      'a failed reload after a delete leaves a retry, not a spinner',
      () async {
        when(() => repo.getCircles(pageIndex: 1)).thenAnswer((_) async {
          catalogueCalls++;
          if (catalogueCalls == 2) throw const ApiException(message: 'Down');
          return const LearningCirclePage(circles: [_other], hasNext: true);
        });
        final page2 = Completer<LearningCirclePage>();
        when(
          () => repo.getCircles(pageIndex: 2),
        ).thenAnswer((_) => page2.future);
        when(() => repo.deleteCircle(_id)).thenAnswer((_) async {});
        final c = await container();
        final list = circlesListControllerProvider(const CircleFilter());

        // Page 2 is on its way when the delete reloads page 1, which fails.
        final paging = c.read(list.notifier).loadMore();
        expect(c.read(list).value!.isLoadingMore, isTrue);
        await c
            .read(circleActionsControllerProvider.notifier)
            .deleteCircle(_id);
        await expectLater(c.read(list.future), throwsA(isA<ApiException>()));
        page2.complete(
          const LearningCirclePage(circles: [_circle], hasNext: false),
        );
        await paging;

        final shown = shownCircles(c.read(list))!;
        expect(shown.isLoadingMore, isFalse);
        expect(shown.loadMoreError, isA<ApiException>());
        expect(shown.items.map((x) => x.id), isNot(contains(_circle.id)));

        // The footer's retry loads page 1 again.
        await c.read(list.notifier).loadMore();
        expect(catalogueCalls, 3);
        verify(() => repo.getCircles(pageIndex: 2)).called(1);
        final state = c.read(list);
        expect(state.hasError, isFalse);
        expect(shownCircles(state)!.loadMoreError, isNull);
        expect(state.value!.items.map((x) => x.id), [_other.id]);
      },
    );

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
    late ProviderContainer container;

    /// What the circle's info endpoint answers; the fixture when null.
    FakeResponse? detailReply;

    Future<GoRouter> pump(
      WidgetTester tester, {
      required String initialLocation,
      FakeResponse? detail,
    }) async {
      detailReply = detail;
      adapter = FakeHttpAdapter({
        'GET $_base/info/$_id/': (_) =>
            detailReply ?? FakeResponse(200, loadFixture('dev/circle_detail')),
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
      container = ProviderContainer(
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
            path: '/profile',
            builder: (_, _) => const Text('member profile'),
          ),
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

    testWidgets('closing the sheet mid-delete still leaves the circle', (
      tester,
    ) async {
      final router = await pump(tester, initialLocation: '/');
      unawaited(router.push('/circles/$_id'));
      await settle(tester);
      final reply = Completer<void>();
      adapter.holds['DELETE $_base/delete/$_id/'] = reply.future;

      await tester.tap(find.byTooltip('Edit circle'));
      await settle(tester);
      await tester.tap(find.text('Delete circle'));
      await settle(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Delete'));
      await settle(tester);
      // The delete is running; the user drags the sheet away.
      expect(adapter.requests.where((r) => r.method == 'DELETE'), hasLength(1));
      await tester.tapAt(const Offset(10, 10));
      await settle(tester);
      expect(find.text('Delete circle'), findsNothing);
      expect(find.byType(LearningCircleDetailScreen), findsOneWidget);

      reply.complete();
      await settle(tester);
      await tester.pumpAndSettle();

      expect(find.byType(LearningCircleDetailScreen), findsNothing);
      expect(find.text('home'), findsOneWidget);
      expect(find.text('Circle deleted'), findsOneWidget);
      await drainToast(tester);
    });

    testWidgets('a page opened over the circle mid-delete closes with it', (
      tester,
    ) async {
      final router = await pump(tester, initialLocation: '/');
      unawaited(router.push('/circles/$_id'));
      await settle(tester);
      final reply = Completer<void>();
      adapter.holds['DELETE $_base/delete/$_id/'] = reply.future;

      await tester.tap(find.byTooltip('Edit circle'));
      await settle(tester);
      await tester.tap(find.text('Delete circle'));
      await settle(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Delete'));
      await settle(tester);
      // The delete is running; the user closes the sheet and opens a
      // member's profile.
      await tester.tapAt(const Offset(10, 10));
      await settle(tester);
      unawaited(router.push('/profile'));
      await settle(tester);
      expect(find.text('member profile'), findsOneWidget);

      reply.complete();
      await settle(tester);
      await tester.pumpAndSettle();

      expect(find.byType(LearningCircleDetailScreen), findsNothing);
      expect(find.text('member profile'), findsNothing);
      expect(find.text('home'), findsOneWidget);
      await drainToast(tester);
    });

    testWidgets('a sheet still closing when the delete ends closes once', (
      tester,
    ) async {
      final router = await pump(tester, initialLocation: '/');
      unawaited(router.push('/circles/$_id'));
      await settle(tester);
      final reply = Completer<void>();
      adapter.holds['DELETE $_base/delete/$_id/'] = reply.future;

      await tester.tap(find.byTooltip('Edit circle'));
      await settle(tester);
      await tester.tap(find.text('Delete circle'));
      await settle(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Delete'));
      await settle(tester);
      // The user dismisses the sheet; the delete ends while it slides away.
      await tester.tapAt(const Offset(10, 10));
      await tester.pump(const Duration(milliseconds: 20));
      expect(find.text('Delete circle'), findsOneWidget);
      reply.complete();
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 1));
      }
      await settle(tester);
      await tester.pumpAndSettle();

      expect(find.byType(LearningCircleDetailScreen), findsNothing);
      expect(find.text('home'), findsOneWidget);
      expect(find.text('circles'), findsNothing);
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

    testWidgets('a loaded circle that refreshes with a 404 says it is gone', (
      tester,
    ) async {
      await pump(tester, initialLocation: '/circles/$_id');
      expect(find.text('Figma to Production'), findsWidgets);

      detailReply = _notFound;
      container.invalidate(circleDetailProvider(_id));
      await settle(tester);

      expect(find.text('This circle no longer exists'), findsOneWidget);
      expect(find.byTooltip('Edit circle'), findsNothing);
    });

    testWidgets('a loaded circle keeps its details when a refresh fails', (
      tester,
    ) async {
      await pump(tester, initialLocation: '/circles/$_id');

      detailReply = const FakeResponse(503, {
        'hasError': true,
        'statusCode': 503,
        'message': {
          'general': ['Try again later'],
        },
        'response': <String, dynamic>{},
      });
      container.invalidate(circleDetailProvider(_id));
      await settle(tester);

      expect(find.text('This circle no longer exists'), findsNothing);
      expect(find.text('Figma to Production'), findsWidgets);
    });

    testWidgets('a circle that no longer exists says so', (tester) async {
      await pump(tester, initialLocation: '/circles/$_id', detail: _notFound);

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

const _notFound = FakeResponse(404, {
  'hasError': true,
  'statusCode': 404,
  'message': {
    'general': ['Learning Circle not found'],
  },
  'response': <String, dynamic>{},
});
