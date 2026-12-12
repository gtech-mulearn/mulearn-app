import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';

import '../../support/fake_http_adapter.dart';

const _roles = '/api/v1/dashboard/user/verification/';
const _mentors = '/api/v1/dashboard/mentor/list/';
const _mentorChanges = '/api/v1/dashboard/mentor/change-requests/';
const _tasks = '/api/v1/dashboard/task/pending/';
const _organisations = '/api/v1/dashboard/organisation/verify/list/';
const _igs = '/api/v1/dashboard/ig/request/';

/// A page of a paged list as `CommonUtils.get_paginated_queryset` returns
/// it: only the total matters to a count.
FakeResponse _page(int count, {String rows = 'data'}) => FakeResponse(200, {
  'hasError': false,
  'statusCode': 200,
  'message': {'general': <String>[]},
  'response': {
    rows: <Object>[],
    'pagination': {
      'count': count,
      'totalPages': count == 0 ? 1 : count,
      'isNext': count > 1,
      'isPrev': false,
      'nextPage': count > 1 ? 2 : null,
    },
  },
});

WorkspaceAccess _access(Set<AdminTool> tools) => WorkspaceAccess(
  mentor: WorkspaceState.hidden,
  campus: WorkspaceState.hidden,
  enablerCampuses: WorkspaceState.hidden,
  campusLead: false,
  admin: tools.isEmpty ? WorkspaceState.hidden : WorkspaceState.open,
  adminTools: tools,
  isVerifiedAdmin: tools.contains(AdminTool.approvals),
);

/// The count behind the Admin home's Approvals row and Home's Admin card.
void main() {
  late FakeHttpAdapter adapter;
  // How many wait in each list, on the fake backend.
  late int tasks;
  late int igs;

  setUp(() {
    const byRole = {'Campus Lead': 1, 'Enabler': 3};
    tasks = 4;
    igs = 6;
    adapter = FakeHttpAdapter({
      'GET $_roles': (o) => _page(byRole[o.uri.queryParameters['role']] ?? 0),
      'GET $_mentors': (_) => _page(2),
      'GET $_mentorChanges': (_) => _page(1),
      'GET $_tasks': (_) => _page(tasks, rows: 'tasks'),
      'GET $_organisations': (_) => _page(5),
      'GET $_igs': (_) => _page(igs),
    });
  });

  ProviderContainer container(WorkspaceAccess? access) {
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        workspaceAccessProvider.overrideWith((ref) async => access),
      ],
    );
    addTearDown(c.dispose);
    // Kept listened to, as the Admin home does, so nothing is disposed
    // between reads.
    final sub = c.listen(approvalsWaitingProvider, (_, __) {});
    addTearDown(sub.close);
    return c;
  }

  test('adds up the five queues from one-row pages', () async {
    final c = container(_access(AdminTool.values.toSet()));

    // Roles 1 + 3, mentors 2 + 1, tasks 4, organisations 5, IG requests 6.
    expect(await c.read(approvalsWaitingProvider.future), 22);
    expect(
      await c.read(approvalQueueCountProvider(ApprovalQueue.roles).future),
      4,
    );
    expect(
      await c.read(approvalQueueCountProvider(ApprovalQueue.mentors).future),
      3,
    );

    final requests = adapter.requests;
    expect(requests, hasLength(10));
    for (final r in requests) {
      expect(r.method, 'GET');
      expect(r.uri.queryParameters['perPage'], '1', reason: '${r.uri}');
      expect(r.uri.queryParameters['pageIndex'], '1', reason: '${r.uri}');
    }
    expect(
      {
        for (final r in requests)
          if (r.uri.path == _roles) r.uri.queryParameters['role'],
      },
      {
        'Campus Lead',
        'Lead Enabler',
        'Zonal Campus Lead',
        'District Campus Lead',
        'Enabler',
      },
    );
    String? query(String path, String key) => requests
        .singleWhere((r) => r.uri.path == path)
        .uri
        .queryParameters[key];
    expect(query(_mentors, 'status'), 'PENDING');
    expect(query(_mentorChanges, 'status'), isNull);
    expect(query(_igs, 'status'), 'requested');
  });

  test(
    'a decision recounts its own list; a refresh recounts them all',
    () async {
      final c = container(_access(AdminTool.values.toSet()));
      expect(await c.read(approvalsWaitingProvider.future), 22);
      expect(adapter.requests, hasLength(10));

      // A task was decided: the inbox invalidates the Tasks count only.
      tasks = 3;
      igs = 7;
      c.invalidate(approvalListCountProvider(ApprovalList.tasks));
      expect(await c.read(approvalsWaitingProvider.future), 21);
      expect(adapter.requests, hasLength(11));
      expect(adapter.requests.last.uri.path, _tasks);

      // The Admin home's pull-to-refresh asks again for every list.
      expect(await c.refresh(approvalsWaitingProvider.future), 22);
      expect(adapter.requests, hasLength(21));
    },
  );

  test('is null, and asks nothing, without the Approvals tool', () async {
    final c = container(_access({AdminTool.tasks, AdminTool.errorLog}));

    expect(await c.read(approvalsWaitingProvider.future), isNull);
    expect(adapter.requests, isEmpty);
  });

  test('is null when signed out', () async {
    final c = container(null);

    expect(await c.read(approvalsWaitingProvider.future), isNull);
    expect(adapter.requests, isEmpty);
  });

  test('fails when any queue cannot be counted', () async {
    adapter.routes['GET $_tasks'] = (_) => const FakeResponse(-1, null);
    final c = container(_access(AdminTool.values.toSet()));

    await expectLater(
      c.read(approvalsWaitingProvider.future),
      throwsA(isA<ApiException>()),
    );
  });

  test('a reply without pagination is an error, not a zero', () async {
    adapter.routes['GET $_organisations'] = (_) => const FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {'general': <String>[]},
      'response': {'data': <Object>[]},
    });
    final c = container(_access(AdminTool.values.toSet()));

    await expectLater(
      c.read(approvalsWaitingProvider.future),
      throwsA(isA<ApiException>()),
    );
  });
}
