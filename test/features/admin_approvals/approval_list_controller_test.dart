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
}
