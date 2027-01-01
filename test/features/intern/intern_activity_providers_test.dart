import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/merged_pages.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/intern/domain/entities/activity_kind.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_activity_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _sheets = 'GET $internBase/timesheets/';
const _reviews = 'GET $internBase/monthly-reviews/';
const _tasks = 'GET $internBase/tasks/mine/';

/// The intern's activity, put together from three lists.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeHttpAdapter adapter;
  late ProviderContainer container;

  setUp(() {
    adapter = internAdapter();
    container = ProviderContainer.test(
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(
          TokenStorage(FakeSecureStorage()),
        ),
        clockProvider.overrideWithValue(() => internTestNow),
      ],
    );
  });

  /// Makes the backend have [rows] at [route], two on a page.
  void serve(String route, List<Map<String, dynamic>> rows) =>
      adapter.routes[route] = (request) {
        final end = 2 * int.parse(request.uri.queryParameters['pageIndex']!);
        return FakeResponse(
          200,
          internPageOf(
            rows.skip(end - 2).take(2).toList(),
            hasNext: end < rows.length,
            count: rows.length,
          ),
        );
      };

  /// Timesheets of these days of December, logged at 10:30 on each.
  void serveSheets(List<int> days) => serve(_sheets, [
    for (final day in days)
      {
        ...loadFixtureResponse('serializer/intern_timesheet')!
            as Map<String, dynamic>,
        'id': 'sheet-$day',
        'entry_date': '2026-12-$day',
        'created_at': '2026-12-${day}T05:00:00Z',
      },
  ]);

  /// Submitted tasks that changed at 11:30 on these days of December.
  void serveTasks(List<int> days) => serve(_tasks, [
    for (final day in days)
      internTaskJson('task-dark', {
        'id': 'task-$day',
        'updated_at': '2026-12-${day}T06:00:00Z',
      }),
  ]);

  /// Five timesheets, four tasks and no review.
  void serveSeveralPages() {
    serveSheets([29, 28, 27, 26, 25]);
    serveTasks([29, 26, 24, 20]);
    serve(_reviews, const []);
  }

  FakeResponse down(Object? _) => internRefusal('Down.', status: 500);

  /// Everything the activity said since it was shown, the latest last.
  List<AsyncValue<MergedPages<InternActivity>>> show([ActivityKind? kind]) {
    final said = <AsyncValue<MergedPages<InternActivity>>>[];
    container.listen(
      internActivityControllerProvider(kind),
      (_, now) => said.add(now),
      fireImmediately: true,
    );
    return said;
  }

  InternActivityController controller() =>
      container.read(internActivityControllerProvider(null).notifier);

  Future<void> settle() => pumpEventQueue(times: 100);

  /// What the end of the list does, and what comes of it.
  Future<void> loadMore() async {
    await controller().loadMore();
    await settle();
  }

  List<String> ids(AsyncValue<MergedPages<InternActivity>> activity) => [
    for (final each in activity.requireValue.rows.items)
      switch (each) {
        LoggedTimesheet(:final sheet) => sheet.id,
        SentReview(:final review) => review.id,
        SubmittedTask(:final task) => task.id,
      },
  ];

  /// The pages asked for since the last time, such as "timesheets 2".
  List<String> asked() {
    String list(Uri uri) => uri.path.split('$internBase/').last;
    final pages = [
      for (final RequestOptions(:uri) in adapter.requests)
        if (uri.queryParameters['pageIndex'] case final page?)
          '${list(uri).split('/').first} $page',
    ];
    adapter.requests.clear();
    return pages;
  }

  test('is the recorded lists as one, newest first', () async {
    final said = show();
    expect(said.last.isLoading, isTrue);
    await settle();
    expect(ids(said.last), [
      'sheet-dec-29',
      'task-survey',
      'task-footer',
      'task-dark',
      'sheet-dec-28',
      'sheet-dec-22',
      'task-empty',
      'task-card',
      'task-otp',
      'review-nov',
      'sheet-nov-27',
      'sheet-nov-26',
      'task-staging',
    ]);
    expect(said.last.requireValue.rows.hasMore, isFalse);
    expect(
      asked(),
      unorderedEquals(['timesheets 1', 'monthly-reviews 1', 'tasks 1']),
    );
  });

  for (final (kind, page, first) in [
    (ActivityKind.timesheet, 'timesheets 1', 'sheet-dec-29'),
    (ActivityKind.review, 'monthly-reviews 1', 'review-nov'),
    (ActivityKind.task, 'tasks 1', 'task-survey'),
  ]) {
    test('only the ${kind.name}s need only their list', () async {
      final said = show(kind);
      await settle();
      expect(ids(said.last).first, first);
      expect(ids(said.last), everyElement(startsWith(first.split('-').first)));
      expect(asked(), [page]);
    });
  }

  test('one kind is there at once after everything was', () async {
    show();
    await settle();
    asked();
    final said = show(ActivityKind.task);
    expect(said.single.isLoading, isFalse);
    expect(ids(said.single), contains('task-otp'));
    await settle();
    expect(asked(), isEmpty);
  });

  group('page by page', () {
    test('it goes on with the list that ends first', () async {
      serveSeveralPages();
      final said = show();
      await settle();
      // The task of the 26th is there, but the sheets of the 27th aren't.
      expect(ids(said.last), ['task-29', 'sheet-29', 'sheet-28']);
      asked();

      await loadMore();
      expect(ids(said.last).skip(3), ['sheet-27', 'task-26']);
      expect(asked(), ['timesheets 2']);

      await loadMore();
      expect(ids(said.last).skip(5), ['sheet-26']);
      expect(asked(), ['tasks 2']);

      await loadMore();
      expect(ids(said.last).skip(6), ['sheet-25', 'task-24', 'task-20']);
      expect(said.last.requireValue.rows.hasMore, isFalse);
      expect(asked(), ['timesheets 3']);

      await loadMore();
      expect(asked(), isEmpty);
    });

    for (final (kind, page) in [
      (ActivityKind.timesheet, 'timesheets 2'),
      (ActivityKind.review, 'monthly-reviews 2'),
      (ActivityKind.task, 'tasks 2'),
    ]) {
      test('only the ${kind.name}s go on with their own list', () async {
        serveSheets([29, 28, 27]);
        serveTasks([29, 28, 27]);
        serve(_reviews, [
          for (final month in [11, 10, 9])
            internReviewJson('intern_review', {'id': 'review-$month'}),
        ]);
        final said = show(kind);
        await settle();
        expect(ids(said.last), hasLength(2));
        asked();

        await container
            .read(internActivityControllerProvider(kind).notifier)
            .loadMore();
        await settle();
        expect(ids(said.last), hasLength(3));
        expect(asked(), [page]);
      });
    }

    test('tasks that aren’t submitted are passed over', () async {
      serveSheets([29, 28]);
      serve(_reviews, const []);
      serve(_tasks, [
        for (final id in [
          'task-icons',
          'task-notes',
          'task-otp',
          'task-search',
        ])
          internTaskJson(id),
      ]);
      final said = show();
      await settle();
      // The first page has none that was, so nothing is known yet.
      expect(ids(said.last), isEmpty);
      expect(said.last.requireValue.rows.hasMore, isTrue);
      asked();

      await loadMore();
      expect(ids(said.last), ['sheet-29', 'sheet-28', 'task-otp']);
      expect(said.last.requireValue.rows.hasMore, isFalse);
      expect(asked(), ['tasks 2']);
    });

    test('its rows stay while a page comes in', () async {
      serveSeveralPages();
      final said = show();
      await settle();
      said.clear();
      await loadMore();
      expect(said.map((each) => each.isLoading), everyElement(isFalse));
      expect(said.map((each) => each.requireValue.rows.isLoadingMore), [
        true,
        false,
      ]);
    });

    test('a page that doesn’t come is asked for again', () async {
      serveSeveralPages();
      final said = show();
      await settle();
      adapter.routes[_sheets] = down;
      await loadMore();
      expect(said.last.hasError, isFalse);
      expect(ids(said.last), hasLength(3));
      expect(said.last.requireValue.rows.loadMoreError, isNotNull);
      asked();

      serveSheets([29, 28, 27, 26, 25]);
      await loadMore();
      expect(ids(said.last), hasLength(5));
      expect(asked(), ['timesheets 2']);
    });

    test('nothing more is asked for while it loads', () async {
      serveSeveralPages();
      show();
      await loadMore();
      expect(
        asked(),
        unorderedEquals(['timesheets 1', 'monthly-reviews 1', 'tasks 1']),
      );
    });
  });

  group('when something changes', () {
    test('a row is new without a moment of loading', () async {
      final said = show();
      await settle();
      said.clear();
      final tasks = container.read(allInternTasksProvider.notifier);
      final card = container
          .read(allInternTasksProvider)
          .requireValue
          .paged
          .items
          .singleWhere((task) => task.id == 'task-card');
      tasks.replaceRow(card.copyWith(updatedAt: DateTime.utc(2026, 12, 30, 4)));
      await settle();
      // It changed last, so it comes first.
      expect(ids(said.last).first, 'task-card');
      tasks.removeRow(card);
      await settle();
      expect(ids(said.last), isNot(contains('task-card')));
      expect(said.map((each) => each.isLoading), everyElement(isFalse));
    });

    for (final (what, answer) in [
      ('loads again', null),
      ('couldn’t be loaded', down),
    ]) {
      test('a row is new at once, also while another list $what', () async {
        final said = show();
        await settle();
        if (answer != null) adapter.routes[_reviews] = answer;
        final held = Completer<void>();
        if (answer == null) adapter.holds[_reviews] = held.future;
        container.read(reviewActionsProvider.notifier).reload();
        await settle();

        final tasks = container.read(allInternTasksProvider.notifier);
        final card = container
            .read(allInternTasksProvider)
            .requireValue
            .paged
            .items
            .singleWhere((task) => task.id == 'task-card');
        tasks.replaceRow(
          card.copyWith(updatedAt: DateTime.utc(2026, 12, 30, 4)),
        );
        await settle();
        expect(ids(said.last).first, 'task-card');
        expect(ids(said.last), contains('review-nov'));
        // The page still says that it loads, or couldn't.
        expect(said.last.isLoading, answer == null);
        expect(said.last.hasError, answer != null);
        tasks.removeRow(card);
        await settle();
        expect(ids(said.last), isNot(contains('task-card')));
        expect(ids(said.last), contains('review-nov'));

        held.complete();
        await settle();
        expect(said.last.isLoading, isFalse);
      });
    }

    test('a task the Lead sent back isn’t part of it any more', () async {
      final said = show();
      await settle();
      final card = container
          .read(allInternTasksProvider)
          .requireValue
          .paged
          .items
          .singleWhere((task) => task.id == 'task-dark');
      expect(ids(said.last), contains('task-dark'));
      container
          .read(allInternTasksProvider.notifier)
          .replaceRow(card.copyWith(status: InternTaskStatus.inProgress));
      await settle();
      expect(ids(said.last), isNot(contains('task-dark')));
      expect(ids(said.last), contains('task-footer'));
    });

    test('a list that is loaded again is new here, too', () async {
      final said = show();
      await settle();
      asked();
      adapter.routes[_reviews] = (_) => FakeResponse(
        200,
        internPageOf([
          internReviewJson('intern_review_pending'),
          internReviewJson('intern_review'),
        ]),
      );
      container.read(reviewActionsProvider.notifier).reload();
      await settle();
      expect(ids(said.last), containsAll(['review-dec', 'review-nov']));
      expect(asked(), ['monthly-reviews 1']);
    });
  });

  group('when a list can’t be loaded', () {
    test('there is nothing until it is', () async {
      adapter.routes[_reviews] = down;
      final said = show();
      await settle();
      expect(said.last.hasError, isTrue);
      expect(said.last.hasValue, isFalse);

      adapter.routes[_reviews] = internAdapter().routes[_reviews]!;
      await controller().reload();
      await settle();
      expect(said.last.hasError, isFalse);
      expect(ids(said.last), contains('review-nov'));
    });

    test('again, its rows stay, and the end loads the lists', () async {
      serveSeveralPages();
      final said = show();
      await settle();
      adapter.routes[_tasks] = down;
      await expectLater(controller().reload(), throwsA(anything));
      await settle();
      expect(said.last.hasError, isTrue);
      expect(ids(said.last), hasLength(3));
      asked();

      serveTasks([29, 26, 24, 20]);
      final held = Completer<void>();
      adapter.holds[_tasks] = held.future;
      await loadMore();
      // The end is built again and again meanwhile.
      await loadMore();
      expect(
        asked(),
        unorderedEquals(['timesheets 1', 'monthly-reviews 1', 'tasks 1']),
      );
      expect(ids(said.last), hasLength(3));
      held.complete();
      await settle();
      expect(said.last.hasError, isFalse);
      expect(said.last.isLoading, isFalse);
      await loadMore();
      expect(ids(said.last), hasLength(5));
    });

    test('again, whoever looks next gets its rows, too', () async {
      show(ActivityKind.timesheet);
      show(ActivityKind.task);
      container.listen(internReviewsControllerProvider, (_, _) {});
      await settle();
      adapter.routes[_reviews] = down;
      container.read(reviewActionsProvider.notifier).reload();
      await settle();
      final said = show();
      await settle();
      expect(said.last.hasError, isTrue);
      expect(ids(said.last), hasLength(13));
    });

    test('everything is known to fail at once', () async {
      adapter.routes[_reviews] = down;
      final held = Completer<void>();
      adapter.holds[_sheets] = held.future;
      final said = show();
      await settle();
      expect(said.last.hasError, isTrue);
      held.complete();
      await settle();
    });

    test('a failure of loading it all again is not lost', () async {
      final said = show();
      await settle();
      adapter.routes[_tasks] = down;
      container.invalidate(internTasksControllerProvider);
      await settle();
      expect(said.last.hasError, isTrue);
      expect(ids(said.last), contains('review-nov'));
    });
  });
}
