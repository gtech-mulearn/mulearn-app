import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/providers/approval_list_controller.dart';

import '../../support/fake_http_adapter.dart';

const _tasks = '/api/v1/dashboard/task/pending/';

Map<String, dynamic> _task(int n) => {
  'id': 'task-$n',
  'title': 'Task $n',
  'karma': 50,
  'created_at': '2026-11-13T08:00:00Z',
};

/// Paging a list the Admin is deciding their way down: each decision
/// moves the rows after it up a place on the server.
void main() {
  late List<Map<String, dynamic>> waiting;
  late FakeHttpAdapter adapter;

  setUp(() {
    waiting = [for (var n = 1; n <= 45; n++) _task(n)];
    adapter = FakeHttpAdapter({
      'GET $_tasks': (o) {
        final perPage = int.parse(o.uri.queryParameters['perPage']!);
        final index = int.parse(o.uri.queryParameters['pageIndex']!);
        final pages = (waiting.length / perPage).ceil();
        return FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {'general': <String>[]},
          'response': {
            'tasks': waiting.skip((index - 1) * perPage).take(perPage).toList(),
            'pagination': {
              'count': waiting.length,
              'totalPages': pages,
              'isNext': index < pages,
            },
          },
        });
      },
    });
    for (var n = 1; n <= 45; n++) {
      adapter.routes['PATCH /api/v1/dashboard/task/task-$n/review/'] = (_) {
        waiting.removeWhere((t) => t['id'] == 'task-$n');
        return const FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {
            'general': ['Task approved and is now live.'],
          },
          'response': <String, dynamic>{},
        });
      };
    }
  });

  test(
    'after decisions, the next page starts where the rows held end',
    () async {
      final c = ProviderContainer(
        retry: (_, __) => null,
        overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
      );
      addTearDown(c.dispose);
      final provider = approvalListControllerProvider(ApprovalList.tasks);
      final sub = c.listen(provider, (_, __) {});
      addTearDown(sub.close);
      List<String> ids() => [
        for (final r in c.read(provider).value!.paged.items) r.id,
      ];

      final first = await c.read(provider.future);
      expect(first.paged.items, hasLength(20));
      expect(first.count, 45);

      final notifier = c.read(provider.notifier);
      for (final r in first.paged.items.take(5).toList()) {
        await notifier.decide(r, const Approve());
      }
      expect(ids(), [for (var n = 6; n <= 20; n++) 'task-$n']);
      expect(c.read(provider).value!.count, 40);

      // 15 held of the 40 left: the first page again, which now starts at
      // the first held row, so nothing is skipped.
      await notifier.loadMore();
      expect(adapter.requests.last.uri.queryParameters['pageIndex'], '1');
      expect(ids(), [for (var n = 6; n <= 25; n++) 'task-$n']);

      await notifier.loadMore();
      expect(adapter.requests.last.uri.queryParameters['pageIndex'], '2');
      expect(ids(), [for (var n = 6; n <= 45; n++) 'task-$n']);
      expect(c.read(provider).value!.paged.hasMore, isFalse);
    },
  );

  test('a refused decision reloads the list and keeps the error', () async {
    adapter.routes['PATCH /api/v1/dashboard/task/task-1/review/'] = (_) =>
        const FakeResponse(400, {
          'hasError': true,
          'statusCode': 400,
          'message': {
            'general': [
              "Only pending tasks can be reviewed. Current status: 'approved'.",
            ],
          },
          'response': <String, dynamic>{},
        });
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(c.dispose);
    final provider = approvalListControllerProvider(ApprovalList.tasks);
    final sub = c.listen(provider, (_, __) {});
    addTearDown(sub.close);
    final first = await c.read(provider.future);
    final loads = adapter.requests.length;

    await expectLater(
      c
          .read(provider.notifier)
          .decide(first.paged.items.first, const Approve()),
      throwsA(
        isA<ApiException>().having(
          (e) => e.message,
          'message',
          contains('Only pending tasks can be reviewed.'),
        ),
      ),
    );
    await c.read(provider.future);
    expect(
      adapter.requests.skip(loads).where((r) => r.method == 'GET'),
      isNotEmpty,
    );
  });

  /// A list of 20 rows held, of 45 waiting, and a way to read their ids.
  Future<
    ({
      ProviderContainer c,
      ApprovalListController notifier,
      List<String> Function() ids,
    })
  >
  opened() async {
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(c.dispose);
    final provider = approvalListControllerProvider(ApprovalList.tasks);
    final sub = c.listen(provider, (_, __) {});
    addTearDown(sub.close);
    await c.read(provider.future);
    return (
      c: c,
      notifier: c.read(provider.notifier),
      ids: () => [for (final r in c.read(provider).value!.paged.items) r.id],
    );
  }

  List<String> tasks(int to, {int skip = 0}) => [
    for (var n = 1; n <= to; n++)
      if (n != skip) 'task-$n',
  ];

  Iterable<RequestOptions> sent(String method) =>
      adapter.requests.where((r) => r.method == method);

  test(
    'a decision waits for the page on its way, so no row is skipped',
    () async {
      final (:c, :notifier, :ids) = await opened();
      final page = Completer<void>();
      adapter.holds['GET $_tasks'] = page.future;

      final loading = notifier.loadMore();
      await pumpEventQueue();
      final deciding = notifier.decide(
        c
            .read(approvalListControllerProvider(ApprovalList.tasks))
            .value!
            .paged
            .items[4],
        const Approve(),
      );
      await pumpEventQueue();
      expect(sent('PATCH'), isEmpty);

      page.complete();
      await loading;
      await deciding;
      // Page 2 was read before task-5 left, so it starts at task-21.
      expect(ids(), tasks(40, skip: 5));

      await notifier.loadMore();
      await notifier.loadMore();
      expect(ids(), tasks(45, skip: 5));
    },
  );

  test('a page waits for a decision on its way', () async {
    final (:c, :notifier, :ids) = await opened();
    const review = 'PATCH /api/v1/dashboard/task/task-5/review/';
    final decision = Completer<void>();
    adapter.holds[review] = decision.future;

    final deciding = notifier.decide(
      c
          .read(approvalListControllerProvider(ApprovalList.tasks))
          .value!
          .paged
          .items[4],
      const Approve(),
    );
    await pumpEventQueue();
    final loading = notifier.loadMore();
    await pumpEventQueue();
    expect(sent('GET'), hasLength(1));
    expect(
      c
          .read(approvalListControllerProvider(ApprovalList.tasks))
          .value!
          .paged
          .isLoadingMore,
      isTrue,
    );

    decision.complete();
    await deciding;
    await loading;
    // Worked out after task-5 left: page 1 again, which now ends at task-21.
    expect(sent('GET').last.uri.queryParameters['pageIndex'], '1');
    expect(ids(), tasks(21, skip: 5));
  });

  test('a decision that lands after the search changed reloads the list '
      'on show for the new search', () async {
    final (:c, :notifier, :ids) = await opened();
    const review = 'PATCH /api/v1/dashboard/task/task-5/review/';
    final decision = Completer<void>();
    adapter.holds[review] = decision.future;
    final deciding = notifier.decide(
      c
          .read(approvalListControllerProvider(ApprovalList.tasks))
          .value!
          .paged
          .items[4],
      const Approve(),
    );
    await pumpEventQueue();

    // The page watches the search, so it stays put.
    final searching = c.listen(approvalSearchProvider, (_, __) {});
    addTearDown(searching.close);
    c.read(approvalSearchProvider.notifier).set('Task');
    final searched = approvalListControllerProvider(
      ApprovalList.tasks,
      search: 'Task',
    );
    final sub = c.listen(searched, (_, __) {});
    addTearDown(sub.close);
    await c.read(searched.future);
    List<String> shown() => [
      for (final r in c.read(searched).value!.paged.items) r.id,
    ];
    expect(shown(), contains('task-5'));

    decision.complete();
    await deciding;
    await c.read(searched.future);
    expect(shown(), isNot(contains('task-5')));
  });

  test('a page asked for before a reload is dropped when it lands', () async {
    final (:c, :notifier, :ids) = await opened();
    final provider = approvalListControllerProvider(ApprovalList.tasks);
    await notifier.loadMore();
    expect(ids(), tasks(40));

    final stale = Completer<void>();
    adapter.holds['GET $_tasks'] = stale.future;
    final loading = notifier.loadMore();
    await pumpEventQueue();
    expect(sent('GET').last.uri.queryParameters['pageIndex'], '3');

    final reload = Completer<void>();
    adapter.holds['GET $_tasks'] = reload.future;
    c.invalidate(provider);
    final fresh = c.read(provider.future);
    await pumpEventQueue();
    final asked = sent('GET').length;
    // No page while page 1 reloads.
    await notifier.loadMore();
    expect(sent('GET'), hasLength(asked));

    reload.complete();
    await fresh;
    stale.complete();
    await loading;
    // Page 3 was asked for from the list before the reload; on the fresh
    // one it would leave a gap.
    expect(ids(), tasks(20));
    expect(c.read(provider).value!.paged.isLoadingMore, isFalse);

    await notifier.loadMore();
    expect(sent('GET').last.uri.queryParameters['pageIndex'], '2');
    expect(ids(), tasks(40));
  });

  test('a decision waiting for a page still goes out if the list reloads '
      'and is closed meanwhile', () async {
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(c.dispose);
    final provider = approvalListControllerProvider(ApprovalList.tasks);
    final sub = c.listen(provider, (_, __) {});
    await c.read(provider.future);
    final notifier = c.read(provider.notifier);
    final page = Completer<void>();
    adapter.holds['GET $_tasks'] = page.future;
    final loading = notifier.loadMore();
    await pumpEventQueue();
    final deciding = notifier.decide(
      c.read(provider).value!.paged.items[4],
      const Approve(),
    );
    await pumpEventQueue();
    expect(sent('PATCH'), isEmpty);

    // Pulled to refresh, then Approvals closed.
    unawaited(adapter.holds.remove('GET $_tasks'));
    await c.refresh(provider.future);
    sub.close();
    await pumpEventQueue();
    expect(c.read(provider.exists), isFalse);

    page.complete();
    await loading;
    await deciding;
    expect(
      sent('PATCH').single.uri.path,
      '/api/v1/dashboard/task/task-5/review/',
    );
  });

  test('a reload that fails while a page is on its way keeps its error and '
      'lets the list load more', () async {
    final (:c, :notifier, :ids) = await opened();
    final provider = approvalListControllerProvider(ApprovalList.tasks);
    final serve = adapter.routes['GET $_tasks']!;
    final page = Completer<void>();
    adapter.holds['GET $_tasks'] = page.future;
    final loading = notifier.loadMore();
    await pumpEventQueue();
    expect(c.read(provider).value!.paged.isLoadingMore, isTrue);

    // Pulled to refresh while page 2 is on its way, and the reload fails.
    unawaited(adapter.holds.remove('GET $_tasks'));
    adapter.routes['GET $_tasks'] = (_) => const FakeResponse(500, {
      'hasError': true,
      'statusCode': 500,
      'message': {
        'general': ['Something went wrong'],
      },
      'response': <String, dynamic>{},
    });
    await expectLater(c.refresh(provider.future), throwsA(anything));
    // The reload let go of page 2, which belonged to the rows from before:
    // it kept them on screen with its error, no longer waiting.
    expect(c.read(provider).hasError, isTrue);
    expect(c.read(provider).value!.paged.isLoadingMore, isFalse);

    page.complete();
    await loading;
    // Page 2 lands and is dropped; the list still says it couldn't reload.
    expect(ids(), tasks(20));
    expect(c.read(provider).hasError, isTrue);
    expect(c.read(provider).value!.paged.isLoadingMore, isFalse);

    adapter.routes['GET $_tasks'] = serve;
    await notifier.loadMore();
    expect(ids(), tasks(40));
  });

  test('a decision waiting for a page that a reload drops waits for the '
      'reload too', () async {
    final (:c, :notifier, :ids) = await opened();
    final provider = approvalListControllerProvider(ApprovalList.tasks);
    final page = Completer<void>();
    adapter.holds['GET $_tasks'] = page.future;
    final loading = notifier.loadMore();
    await pumpEventQueue();
    final deciding = notifier.decide(
      c.read(provider).value!.paged.items[4],
      const Approve(),
    );
    await pumpEventQueue();

    // Pulled to refresh while page 2 is on its way; page 1 takes a while.
    final reload = Completer<void>();
    adapter.holds['GET $_tasks'] = reload.future;
    c.invalidate(provider);
    final fresh = c.read(provider.future);
    page.complete();
    await loading;
    await pumpEventQueue();
    // Page 2 was dropped. The decision waits for the rows page 1 brings:
    // taken out of the rows from before, it would come back with them.
    expect(sent('PATCH'), isEmpty);

    reload.complete();
    await fresh;
    await deciding;
    expect(
      sent('PATCH').single.uri.path,
      '/api/v1/dashboard/task/task-5/review/',
    );
    expect(ids(), tasks(20, skip: 5));
    expect(c.read(provider).value!.count, 44);
  });

  test('a decision that lands while page 1 reloads stays out of it, even if '
      'page 1 was read before the server let go of it', () async {
    final (:c, :notifier, :ids) = await opened();
    final provider = approvalListControllerProvider(ApprovalList.tasks);
    const review = 'PATCH /api/v1/dashboard/task/task-5/review/';
    final decision = Completer<void>();
    adapter.holds[review] = decision.future;
    // Taken, but page 1's reply below was read just before: it still has
    // task-5.
    adapter.routes[review] = (_) => const FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {
        'general': ['Task approved and is now live.'],
      },
      'response': <String, dynamic>{},
    });
    final deciding = notifier.decide(
      c.read(provider).value!.paged.items[4],
      const Approve(),
    );
    await pumpEventQueue();
    expect(sent('PATCH'), hasLength(1));

    // Pulled to refresh with the decision on its way, and it lands first.
    // Someone else's request arrived meanwhile.
    waiting.add(_task(46));
    final reload = Completer<void>();
    adapter.holds['GET $_tasks'] = reload.future;
    c.invalidate(provider);
    expect(c.read(provider).isLoading, isTrue);
    decision.complete();
    await deciding;
    reload.complete();
    await pumpEventQueue();
    expect(ids(), tasks(20, skip: 5));
    // Page 1 counted 46 waiting, task-5 among them.
    expect(c.read(provider).value!.count, 45);
  });
}
