import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_filter.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_tasks_providers.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'mentor_test_support.dart';

const _tasks = '$mentorBase/tasks/';
const _failure = FakeResponse(-1, null);

/// Paging through the proposed tasks, and reloading them meanwhile.
void main() {
  final list = mentorTasksControllerProvider(const MentorTaskFilter());
  late FakeHttpAdapter adapter;
  late ProviderContainer container;

  Map<String, dynamic> task(String id) {
    final page = loadFixtureResponse('serializer/mentor_tasks')! as Map;
    return {...(page['data'] as List).last as Map<String, dynamic>, 'id': id};
  }

  int pageOf(Uri uri) => int.parse(uri.queryParameters['pageIndex']!);

  /// Four pages of 20 tasks; the pages in [failing] never arrive.
  void serve({Set<int> failing = const {}}) =>
      adapter.routes['GET $_tasks'] = (o) {
        final page = pageOf(o.uri);
        if (failing.contains(page)) return _failure;
        return FakeResponse(
          200,
          pagedEnvelope([
            for (var i = 1; i <= 20; i++) task('page $page, task $i'),
          ], isNext: page < 4),
        );
      };

  /// Holds the next replies back until [release] is called.
  Completer<void> hold() {
    final reply = Completer<void>();
    adapter.holds['GET $_tasks'] = reply.future;
    return reply;
  }

  MentorTasksView view() => container.read(list).value!;
  Future<void> loadMore() => container.read(list.notifier).loadMore();
  List<int> asked() => [for (final r in adapter.requests) pageOf(r.uri)];

  setUp(() async {
    adapter = FakeHttpAdapter({});
    serve();
    container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(container.dispose);
    container.listen(list, (_, __) {});
    await container.read(list.future);
  });

  test('loads every page in turn, then asks for no more', () async {
    for (var i = 0; i < 5; i++) {
      await loadMore();
    }

    expect(asked(), [1, 2, 3, 4]);
    expect(view().paged.items, hasLength(80));
    expect(view().paged.hasMore, isFalse);
  });

  test('a page that fails says so, keeps the tasks and can be tried '
      'again', () async {
    serve(failing: {2});
    await loadMore();

    expect(view().paged.loadMoreError, isNotNull);
    expect(view().paged.isLoadingMore, isFalse);
    expect(view().paged.items, hasLength(20));

    serve();
    await loadMore();
    expect(asked(), [1, 2, 2]);
    expect(view().paged.loadMoreError, isNull);
    expect(view().paged.items, hasLength(40));
  });

  test('a task that moved to the next page shows once', () async {
    adapter.routes['GET $_tasks'] = (_) => FakeResponse(
      200,
      pagedEnvelope([task('page 1, task 20'), task('page 2, task 1')]),
    );
    await loadMore();

    final ids = [for (final task in view().paged.items) task.id];
    expect(ids, hasLength(21));
    expect(ids.last, 'page 2, task 1');
  });

  for (final (what, failing) in [
    ('lands', <int>{}),
    ('fails', {3}),
  ]) {
    test('a page asked for before a reload is dropped when it $what', () async {
      await loadMore();
      final late = hold();
      final loading = loadMore();
      await pumpEventQueue();
      expect(asked().last, 3);

      final reload = hold();
      container.invalidate(list);
      final fresh = container.read(list.future);
      await pumpEventQueue();
      final before = asked().length;
      await loadMore();
      expect(
        asked(),
        hasLength(before),
        reason: 'no next page while page 1 is on its way',
      );
      reload.complete();
      await fresh;

      serve(failing: failing);
      late.complete();
      await loading;
      expect(view().paged.items, hasLength(20));
      expect(view().paged.isLoadingMore, isFalse);
      expect(view().paged.loadMoreError, isNull);

      serve();
      await loadMore();
      expect(asked().last, 2);
      expect(view().paged.items, hasLength(40));
    });
  }

  test('a failed reload keeps the tasks, and paging goes on', () async {
    final late = hold();
    final loading = loadMore();
    await pumpEventQueue();
    unawaited(adapter.holds.remove('GET $_tasks'));
    serve(failing: {1});
    await expectLater(container.refresh(list.future), throwsA(anything));
    expect(view().paged.isLoadingMore, isFalse);
    late.complete();
    await loading;
    expect(view().paged.items, hasLength(20));

    for (var i = 0; i < 3; i++) {
      await loadMore();
    }
    expect(view().paged.items, hasLength(80));
  });
}
