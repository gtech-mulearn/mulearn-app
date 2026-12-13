import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/current_user.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/admin_approvals_routes.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/widgets/approval_row.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/widgets/approval_sheets.dart';

import '../../support/fake_http_adapter.dart';

const _roles = '/api/v1/dashboard/user/verification/';
const _mentors = '/api/v1/dashboard/mentor/list/';
const _mentorChanges = '/api/v1/dashboard/mentor/change-requests/';
const _mentorVerify = '/api/v1/dashboard/mentor/verify/';
const _tasks = '/api/v1/dashboard/task/pending/';
const _organisations = '/api/v1/dashboard/organisation/verify/list/';
const _organisationVerify = '/api/v1/dashboard/organisation/verify/';
const _colleges = '/api/v1/dashboard/organisation/institutes/college/';
const _igs = '/api/v1/dashboard/ig/request/';

/// The signed-in admin.
const _myId = 'user-admin';
const _myMuid = 'test-admin@mulearn';

Map<String, dynamic> _envelope(
  Map<String, dynamic> response, {
  String? message,
}) => {
  'hasError': false,
  'statusCode': 200,
  'message': {
    'general': [?message],
  },
  'response': response,
};

/// [rows] paged as `CommonUtils.get_paginated_queryset` pages them.
FakeResponse _page(
  List<Map<String, dynamic>> all,
  RequestOptions o, {
  String key = 'data',
}) {
  final q = o.uri.queryParameters;
  // The backend's search: any text on the row containing it.
  var rows = all;
  if (q['search'] case final search?) {
    final needle = search.toLowerCase();
    rows = [
      for (final r in all)
        if (r.values.any(
          (v) => v is String && v.toLowerCase().contains(needle),
        ))
          r,
    ];
  }
  final perPage = int.parse(q['perPage']!);
  final index = int.parse(q['pageIndex']!);
  final pages = rows.isEmpty ? 1 : (rows.length / perPage).ceil();
  return FakeResponse(
    200,
    _envelope({
      key: rows.skip((index - 1) * perPage).take(perPage).toList(),
      'pagination': {
        'count': rows.length,
        'totalPages': pages,
        'isNext': index < pages,
        'isPrev': index > 1,
        'nextPage': index < pages ? index + 1 : null,
      },
    }),
  );
}

// Rows built from the backend serializers' fields; nobody real.

Map<String, dynamic> _roleRow(String id, String role, String name) => {
  'id': id,
  'role_title': role,
  'full_name': name,
  'muid': 'test-${id.hashCode}@mulearn',
  'email': 'user@example.com',
  'mobile': '9999999999',
  'created_at': '2026-11-13T07:00:00Z',
  'district': {'name': 'Test District'},
  'organizations': [
    {'org_title': 'Test College of Engineering'},
  ],
};

Map<String, dynamic> _mentorRow(
  String id,
  String name, {
  String muid = 'test-mentor@mulearn',
}) => {
  'id': id,
  'user_full_name': name,
  'user_email': 'user@example.com',
  'muid': muid,
  'reason': 'I like helping people learn.',
  'mentor_tier': 'IG_MENTOR',
  'org_name': null,
  'created_at': '2026-11-12T09:00:00Z',
};

Map<String, dynamic> _taskRow(
  String id,
  String title, {
  String requesterId = 'user-mentor',
}) => {
  'id': id,
  'title': title,
  'karma': 200,
  'hashtag': '#$id',
  'description': 'Ship something small.',
  'ig': {'name': 'Coders'},
  'type': {'title': 'Task'},
  'requested_by': {'id': requesterId, 'full_name': 'Test Mentor'},
  'company_name': null,
  'requested_at': '2026-11-13T08:30:00Z',
  'created_at': '2026-11-13T08:30:00Z',
};

Map<String, dynamic> _organisationRow(String id, String title) => {
  'id': id,
  'title': title,
  'org_type': 'College',
  'graduation_year': 2028,
  'department': 'Computer Science',
  'created_by': 'Test Learner',
  'created_by_muid': 'test-learner@mulearn',
  'created_by_email': 'user@example.com',
  'created_at': '2026-11-10T09:00:00Z',
};

Map<String, dynamic> _igRow(String id, String name) => {
  'id': id,
  'name': name,
  'code': 'TST',
  'category': 'coder',
  'about': 'A group for testing.',
  'requester_name': 'Test Company User',
  'requester_muid': 'test-company@mulearn',
  'created_by': 'Test Company User',
  'company_name': 'Test Company',
  'created_at': '2026-11-11T09:00:00Z',
};

/// The Admin workspace's Approvals inbox (docs/admin-workspace.md).
void main() {
  late FakeHttpAdapter adapter;
  // What the fake backend holds; a decision takes its request out.
  late List<Map<String, dynamic>> roles;
  late List<Map<String, dynamic>> mentors;
  late List<Map<String, dynamic>> mentorChanges;
  late List<Map<String, dynamic>> tasks;
  late List<Map<String, dynamic>> organisations;
  late List<Map<String, dynamic>> igs;

  /// Answers [method] [path] by taking request [id] out of [rows()].
  void decides(
    String method,
    String path,
    List<Map<String, dynamic>> Function() rows,
    String id,
  ) {
    adapter.routes['$method $path'] = (_) {
      rows().removeWhere((r) => r['id'] == id);
      return FakeResponse(200, _envelope({}, message: 'Done'));
    };
  }

  setUp(() {
    roles = [_roleRow('link-1', 'Enabler', 'Asha Test')];
    mentors = [_mentorRow('mentor-1', 'Ben Sample')];
    mentorChanges = [];
    tasks = [_taskRow('task-1', 'Build a CLI')];
    organisations = [_organisationRow('uorg-1', 'New Test College')];
    igs = [];
    adapter = FakeHttpAdapter({
      'GET $_roles': (o) => _page([
        for (final r in roles)
          if (r['role_title'] == o.uri.queryParameters['role']) r,
      ], o),
      'GET $_mentors': (o) => _page(mentors, o),
      'GET $_mentorChanges': (o) => _page(mentorChanges, o),
      'GET $_tasks': (o) => _page(tasks, o, key: 'tasks'),
      'GET $_organisations': (o) => _page(organisations, o),
      'GET $_igs': (o) => _page(igs, o),
      'GET $_colleges': (o) => FakeResponse(
        200,
        _envelope({
          'data': [
            {
              'id': 'org-9',
              'title': 'Model Test College',
              'district': 'Test District',
              'state': 'Kerala',
            },
          ],
          'pagination': {'count': 1, 'totalPages': 1, 'isNext': false},
        }),
      ),
    });
    decides('PATCH', '${_roles}link-1/', () => roles, 'link-1');
    decides('DELETE', '${_roles}link-1/', () => roles, 'link-1');
    decides('PATCH', '${_mentorVerify}mentor-1/', () => mentors, 'mentor-1');
    for (final id in ['task-1', 'task-2', 'task-3']) {
      decides('PATCH', '/api/v1/dashboard/task/$id/review/', () => tasks, id);
    }
    decides(
      'POST',
      '${_organisationVerify}uorg-1/',
      () => organisations,
      'uorg-1',
    );
    decides('PATCH', '${_igs}ig-1/', () => igs, 'ig-1');
  });

  Map<String, dynamic> bodyOf(String method, String path) {
    final r = adapter.requests.lastWhere(
      (RequestOptions r) => r.method == method && r.uri.path == path,
    );
    return (r.data is String ? jsonDecode(r.data as String) : r.data)
        as Map<String, dynamic>;
  }

  Iterable<RequestOptions> sent(String method, String path) =>
      adapter.requests.where((r) => r.method == method && r.uri.path == path);

  /// One-row requests: the counts.
  int countsOf(String path) => sent(
    'GET',
    path,
  ).where((r) => r.uri.queryParameters['perPage'] == '1').length;

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester) async {
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
        currentUserProvider.overrideWith(
          (ref) async =>
              const CurrentUser(muid: _myMuid, fullName: 'Test Admin'),
        ),
        myProfilePayloadProvider.overrideWith((ref) async => {'id': _myId}),
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: AdminTool.values.toSet(),
            isVerifiedAdmin: true,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: RoutePaths.adminApprovals,
      routes: adminApprovalsRoutes(),
    );
    addTearDown(router.dispose);
    // A phone's width, tall enough for every row.
    tester.view.physicalSize = const Size(1080, 6000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  /// Lets a toast run out, so no timer outlives the test.
  Future<void> drainToast(WidgetTester tester) =>
      tester.pump(const Duration(seconds: 7));

  Finder rowOf(String text) => find.ancestor(
    of: find.textContaining(text),
    matching: find.byType(ApprovalRow),
  );

  Future<void> tapIn(WidgetTester tester, Finder scope, String label) async {
    final button = find.descendant(
      of: scope,
      matching: find.widgetWithText(MuButton, label),
    );
    expect(button, findsOneWidget, reason: label);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await settle(tester);
  }

  Future<void> openChip(WidgetTester tester, String label) async {
    final chip = find.widgetWithText(MuFilterChip, label);
    await tester.ensureVisible(chip);
    await tester.tap(chip);
    await settle(tester);
  }

  Finder sheet<T extends Widget>() => find.byType(T);

  testWidgets('a chip per queue with its count; none for an empty queue', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('All (4)'), findsOneWidget);
    expect(find.text('Roles (1)'), findsOneWidget);
    expect(find.text('Mentors (1)'), findsOneWidget);
    expect(find.text('Tasks (1)'), findsOneWidget);
    expect(find.text('Organisations (1)'), findsOneWidget);
    expect(find.textContaining('IG requests'), findsNothing);

    // All: each queue's requests under its count.
    for (final heading in ['ROLES (1)', 'MENTORS (1)', 'TASKS (1)']) {
      expect(find.text(heading), findsOneWidget, reason: heading);
    }
    expect(find.text('ORGANISATIONS (1)'), findsOneWidget);
    expect(find.textContaining('See all'), findsNothing);
  });

  testWidgets('each row says what is asked, by whom and when', (tester) async {
    await pump(tester);

    expect(
      find.textContaining('Asha Test asked for the Enabler role'),
      findsOneWidget,
    );
    expect(
      find.text('Test College of Engineering · Asked 13 Nov 2026'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Ben Sample applied as an IG Mentor'),
      findsOneWidget,
    );
    expect(find.text('Applied 12 Nov 2026'), findsOneWidget);
    expect(find.textContaining('Build a CLI from Test Mentor'), findsOneWidget);
    expect(find.text('#task-1 · Coders · Asked 13 Nov 2026'), findsOneWidget);
    expect(find.text('+200'), findsOneWidget);
    expect(
      find.textContaining('New Test College added by Test Learner'),
      findsOneWidget,
    );
    expect(
      find.text('College · Computer Science · Asked 10 Nov 2026'),
      findsOneWidget,
    );

    // A screen reader hears the row in one go, then its buttons.
    final semantics = tester.ensureSemantics();
    final row = tester.getSemantics(find.byType(MuFeedRow).first);
    expect(
      row.label,
      startsWith(
        'Asha Test, asked for the Enabler role, '
        'Test College of Engineering · Asked 13 Nov 2026',
      ),
    );
    final buttons = <String>[];
    row.visitChildren((child) {
      buttons.add(child.label);
      return true;
    });
    expect(buttons, ['Approve', 'Reject']);
    semantics.dispose();
  });

  testWidgets('tapping a row shows the whole request, with its decisions', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.textContaining('Ben Sample applied'));
    await settle(tester);
    final details = sheet<RequestDetailsSheet>();
    expect(details, findsOneWidget);
    expect(find.text('I like helping people learn.'), findsOneWidget);
    expect(find.text('user@example.com'), findsOneWidget);
    // When they applied, with the year and the time.
    expect(find.textContaining('Thu 12 Nov 2026 · '), findsOneWidget);

    await tapIn(tester, details, 'Approve');
    expect(details, findsNothing);
    expect(bodyOf('PATCH', '${_mentorVerify}mentor-1/'), {
      'status': 'APPROVED',
    });
    await drainToast(tester);
  });

  testWidgets('approving a role request verifies it and recounts', (
    tester,
  ) async {
    await pump(tester);
    final before = countsOf(_roles);

    await tapIn(tester, rowOf('Asha Test'), 'Approve');

    expect(bodyOf('PATCH', '${_roles}link-1/'), {'verified': true});
    expect(find.text('Request approved'), findsOneWidget);
    expect(find.textContaining('Asha Test'), findsNothing);
    // Its list is counted again, and with it the total.
    expect(countsOf(_roles), greaterThan(before));
    expect(find.text('All (3)'), findsOneWidget);
    expect(find.textContaining('Roles'), findsNothing);
    await drainToast(tester);
  });

  testWidgets('rejecting a role request deletes it, but asks first', (
    tester,
  ) async {
    await pump(tester);

    await tapIn(tester, rowOf('Asha Test'), 'Reject');
    expect(find.text('Reject this request?'), findsOneWidget);
    expect(
      find.text(
        'Asha Test won’t get the Enabler role, and the request is deleted.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Cancel'));
    await settle(tester);
    expect(sent('DELETE', '${_roles}link-1/'), isEmpty);
    expect(find.textContaining('Asha Test asked'), findsOneWidget);

    await tapIn(tester, rowOf('Asha Test'), 'Reject');
    await tester.tap(find.text('Reject request'));
    await settle(tester);
    expect(sent('DELETE', '${_roles}link-1/'), hasLength(1));
    expect(find.text('Request rejected'), findsOneWidget);
    expect(find.textContaining('Asha Test'), findsNothing);
    await drainToast(tester);
  });

  testWidgets('approving a mentor application', (tester) async {
    await pump(tester);

    await tapIn(tester, rowOf('Ben Sample'), 'Approve');

    expect(bodyOf('PATCH', '${_mentorVerify}mentor-1/'), {
      'status': 'APPROVED',
    });
    expect(find.text('Request approved'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('your own request has no decisions, and says why', (
    tester,
  ) async {
    // Matched by muID (in any case) for a mentor application, by user id
    // for a task.
    mentors = [
      _mentorRow('mentor-1', 'Ben Sample'),
      _mentorRow('mentor-2', 'Cara Admin', muid: 'Test-Admin@mulearn'),
    ];
    tasks = [
      _taskRow('task-1', 'Build a CLI'),
      _taskRow('task-2', 'Run a workshop', requesterId: _myId),
    ];
    await pump(tester);

    Finder buttonIn(Finder row, String label) => find.descendant(
      of: row,
      matching: find.widgetWithText(MuButton, label),
    );
    Finder noteIn(Finder row) =>
        find.descendant(of: row, matching: find.text(ownRequestNote));

    for (final own in ['Cara Admin', 'Run a workshop']) {
      expect(buttonIn(rowOf(own), 'Approve'), findsNothing, reason: own);
      expect(buttonIn(rowOf(own), 'Reject'), findsNothing, reason: own);
      expect(noteIn(rowOf(own)), findsOneWidget, reason: own);
    }
    // Everyone else's still have theirs.
    for (final other in ['Ben Sample', 'Build a CLI']) {
      expect(buttonIn(rowOf(other), 'Approve'), findsOneWidget, reason: other);
      expect(noteIn(rowOf(other)), findsNothing, reason: other);
    }

    // The whole request says so too, with nothing to press.
    final own = find.descendant(
      of: rowOf('Cara Admin'),
      matching: find.textContaining('Cara Admin'),
    );
    await tester.ensureVisible(own.first);
    await tester.tap(own.first);
    await settle(tester);
    final details = sheet<RequestDetailsSheet>();
    expect(details, findsOneWidget);
    expect(
      find.descendant(of: details, matching: find.text(ownRequestNote)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: details, matching: find.byType(MuButton)),
      findsNothing,
    );
    expect(sent('PATCH', '${_mentorVerify}mentor-2/'), isEmpty);
    await drainToast(tester);
  });

  testWidgets("a request that doesn't say who asked offers no decisions", (
    tester,
  ) async {
    organisations = [
      {
        ..._organisationRow('uorg-1', 'New Test College'),
        'created_by_muid': null,
      },
    ];
    await pump(tester);

    final row = rowOf('New Test College');
    expect(
      find.descendant(of: row, matching: find.text(unknownOwnerNote)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: row, matching: find.byType(MuButton)),
      findsNothing,
    );
  });

  test('whose a request is stays unknown while either side is missing', () {
    const task = TaskRequest(
      id: 'task-1',
      title: 'Build a CLI',
      karma: 10,
      requesterId: ' User-1 ',
    );
    expect(ownerOf(task, myId: 'user-1'), RequestOwner.mine);
    expect(ownerOf(task, myId: 'user-2'), RequestOwner.someoneElse);
    // The admin's own profile hasn't loaded.
    expect(ownerOf(task, myMuid: 'test-admin@mulearn'), RequestOwner.unknown);
    // The request doesn't say who asked.
    expect(
      ownerOf(
        const TaskRequest(id: 'task-2', title: 'Run a workshop', karma: 10),
        myId: 'user-1',
      ),
      RequestOwner.unknown,
    );
  });

  testWidgets('rejecting a mentor application needs a note', (tester) async {
    await pump(tester);

    await tapIn(tester, rowOf('Ben Sample'), 'Reject');
    final reason = sheet<ReasonSheet>();
    expect(find.text('Reject Ben Sample’s application?'), findsOneWidget);
    await tapIn(tester, reason, 'Reject application');
    expect(find.text('A note is required to reject.'), findsOneWidget);
    expect(sent('PATCH', '${_mentorVerify}mentor-1/'), isEmpty);

    await tester.enterText(
      find.descendant(of: reason, matching: find.byType(TextField)),
      '  Not enough experience yet.  ',
    );
    await tapIn(tester, reason, 'Reject application');

    expect(bodyOf('PATCH', '${_mentorVerify}mentor-1/'), {
      'status': 'REJECTED',
      'verification_note': 'Not enough experience yet.',
    });
    expect(find.text('Request rejected'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('a task: approve, request changes, or reject with a reason', (
    tester,
  ) async {
    tasks = [
      _taskRow('task-1', 'Build a CLI'),
      _taskRow('task-2', 'Write a blog post'),
      _taskRow('task-3', 'Record a demo'),
    ];
    await pump(tester);
    await openChip(tester, 'Tasks (3)');
    String review(String id) => '/api/v1/dashboard/task/$id/review/';

    await tapIn(tester, rowOf('Build a CLI'), 'Approve');
    expect(bodyOf('PATCH', review('task-1')), {'action': 'approve'});
    await drainToast(tester);

    await tapIn(tester, rowOf('Write a blog post'), 'Request changes');
    final changes = sheet<ReasonSheet>();
    await tapIn(tester, changes, 'Request changes');
    expect(find.text('Say what needs to change.'), findsOneWidget);
    expect(sent('PATCH', review('task-2')), isEmpty);
    await tester.enterText(
      find.descendant(of: changes, matching: find.byType(TextField)),
      'Add a word count.',
    );
    await tapIn(tester, changes, 'Request changes');
    expect(bodyOf('PATCH', review('task-2')), {
      'action': 'request_changes',
      'reason': 'Add a word count.',
    });
    expect(find.text('Changes requested'), findsOneWidget);
    await drainToast(tester);

    await tapIn(tester, rowOf('Record a demo'), 'Reject');
    final rejection = sheet<ReasonSheet>();
    await tapIn(tester, rejection, 'Reject task');
    expect(find.text('A reason is required to reject.'), findsOneWidget);
    expect(sent('PATCH', review('task-3')), isEmpty);
    await tester.enterText(
      find.descendant(of: rejection, matching: find.byType(TextField)),
      'Duplicate of another task.',
    );
    await tapIn(tester, rejection, 'Reject task');
    expect(bodyOf('PATCH', review('task-3')), {
      'action': 'reject',
      'reason': 'Duplicate of another task.',
    });
    expect(find.text('Nothing waiting'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('approving an organisation maps it to one in the directory', (
    tester,
  ) async {
    await pump(tester);

    await tapIn(tester, rowOf('New Test College'), 'Approve');
    final map = sheet<MapOrganisationSheet>();
    expect(find.text('Approve “New Test College”?'), findsOneWidget);

    // Nothing is sent until one is picked.
    await tapIn(tester, map, 'Approve');
    expect(find.text('Pick the college to map it to.'), findsOneWidget);
    expect(sent('POST', '${_organisationVerify}uorg-1/'), isEmpty);

    await tester.tap(find.text('Search by name'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, 'Model');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    expect(
      sent('GET', _colleges).single.uri.queryParameters['search'],
      'Model',
    );
    await tester.tap(find.text('Model Test College · Test District, Kerala'));
    await settle(tester);
    await tapIn(tester, map, 'Approve');

    expect(bodyOf('POST', '${_organisationVerify}uorg-1/'), {
      'verified': true,
      'org_id': 'org-9',
    });
    expect(find.text('Request approved'), findsOneWidget);
    expect(find.textContaining('New Test College'), findsNothing);
    await drainToast(tester);
  });

  testWidgets(
    'pull to refresh shows a request that came in as the list emptied',
    (tester) async {
      await pump(tester);
      await openChip(tester, 'Tasks (1)');

      // A new request arrives as the last one is approved: the recount finds
      // it, but the list on screen has just emptied.
      adapter.routes['PATCH /api/v1/dashboard/task/task-1/review/'] = (_) {
        tasks = [_taskRow('task-2', 'Write a parser')];
        return FakeResponse(200, _envelope({}, message: 'Done'));
      };
      await tapIn(tester, rowOf('Build a CLI'), 'Approve');
      expect(find.textContaining('Write a parser'), findsNothing);

      unawaited(tester.widget<MuRefresh>(find.byType(MuRefresh)).onRefresh());
      await settle(tester);
      expect(find.textContaining('Write a parser'), findsOneWidget);
      await drainToast(tester);
    },
  );

  testWidgets('rejecting an organisation asks first', (tester) async {
    await pump(tester);

    await tapIn(tester, rowOf('New Test College'), 'Reject');
    expect(find.text('It won’t be added to the directory.'), findsOneWidget);
    await tester.tap(find.text('Reject request'));
    await settle(tester);

    expect(bodyOf('POST', '${_organisationVerify}uorg-1/'), {
      'verified': false,
    });
    await drainToast(tester);
  });

  testWidgets('the backend’s reason for refusing is shown', (tester) async {
    adapter.routes['POST ${_organisationVerify}uorg-1/'] = (_) =>
        const FakeResponse(400, {
          'hasError': true,
          'statusCode': 400,
          'message': {
            'general': [
              {
                'org_id': ['Select the organization to map this request to.'],
              },
            ],
          },
          'response': <String, dynamic>{},
        });
    await pump(tester);

    await tapIn(tester, rowOf('New Test College'), 'Approve');
    await tester.tap(find.text('Search by name'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, 'Model');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    await tester.tap(find.text('Model Test College · Test District, Kerala'));
    await settle(tester);
    await tapIn(tester, sheet<MapOrganisationSheet>(), 'Approve');

    expect(
      find.text('Select the organization to map this request to.'),
      findsOneWidget,
    );
    // Still waiting: the list was loaded again, and it is still there.
    expect(find.textContaining('New Test College added by'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('an IG request: approve, or reject after asking', (tester) async {
    igs = [_igRow('ig-1', 'Rust Crew')];
    await pump(tester);
    expect(find.text('IG requests (1)'), findsOneWidget);
    expect(
      find.textContaining(
        'Rust Crew requested by Test Company User (Test Company)',
      ),
      findsOneWidget,
    );
    expect(
      sent('GET', _igs).last.uri.queryParameters,
      containsPair('status', 'requested'),
    );

    await tapIn(tester, rowOf('Rust Crew'), 'Reject');
    expect(
      find.text(
        'The interest group won’t be created, and Test Company User is told.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Cancel'));
    await settle(tester);
    expect(sent('PATCH', '${_igs}ig-1/'), isEmpty);

    await tapIn(tester, rowOf('Rust Crew'), 'Approve');
    expect(bodyOf('PATCH', '${_igs}ig-1/'), {'status': 'active'});
    expect(find.textContaining('IG requests'), findsNothing);
    await drainToast(tester);
  });

  testWidgets('rejecting an IG request', (tester) async {
    igs = [_igRow('ig-1', 'Rust Crew')];
    await pump(tester);

    await tapIn(tester, rowOf('Rust Crew'), 'Reject');
    await tester.tap(find.text('Reject request'));
    await settle(tester);

    expect(bodyOf('PATCH', '${_igs}ig-1/'), {'status': 'rejected'});
    await drainToast(tester);
  });

  testWidgets('"See all" opens a queue with every request in it', (
    tester,
  ) async {
    tasks = [for (var i = 1; i <= 5; i++) _taskRow('task-$i', 'Task $i')];
    await pump(tester);

    expect(find.text('TASKS (5)'), findsOneWidget);
    expect(find.textContaining('Task 3 from'), findsOneWidget);
    expect(find.textContaining('Task 4 from'), findsNothing);

    await tester.tap(find.text('See all'));
    await settle(tester);
    for (var i = 1; i <= 5; i++) {
      expect(find.textContaining('Task $i from'), findsOneWidget);
    }
    expect(find.text('ROLES (1)'), findsNothing);
  });

  testWidgets('Roles and Mentors are split by kind', (tester) async {
    roles.add(_roleRow('link-2', 'Campus Lead', 'Chitra Test'));
    mentorChanges = [_mentorRow('change-1', 'Dev Sample')];
    await pump(tester);

    expect(find.text('Roles (2)'), findsOneWidget);
    await openChip(tester, 'Roles (2)');
    expect(find.text('CAMPUS LEAD (1)'), findsOneWidget);
    expect(find.text('ENABLER (1)'), findsOneWidget);

    await openChip(tester, 'Mentors (2)');
    expect(find.text('AFFILIATION CHANGES (1)'), findsOneWidget);
    expect(find.text('NEW APPLICATIONS (1)'), findsOneWidget);
    expect(
      find.textContaining('Dev Sample asked to change their IG Mentor'),
      findsOneWidget,
    );
  });

  testWidgets('the search narrows every queue to the matching requests', (
    tester,
  ) async {
    roles.add(_roleRow('link-2', 'Campus Lead', 'Chitra Test'));
    await pump(tester);
    final field = find.descendant(
      of: find.byType(MuSearchField),
      matching: find.byType(TextField),
    );

    await tester.enterText(field, 'chitra');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    expect(find.textContaining('Chitra Test asked'), findsOneWidget);
    expect(find.textContaining('Asha Test asked'), findsNothing);
    expect(find.textContaining('Ben Sample applied'), findsNothing);
    expect(
      adapter.requests.where(
        (r) => r.uri.queryParameters['search'] == 'chitra',
      ),
      isNotEmpty,
    );

    await tester.enterText(field, 'nobody');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    expect(find.text('No matches'), findsOneWidget);

    await openChip(tester, 'Roles (2)');
    expect(find.text('No matches'), findsOneWidget);

    await tester.enterText(field, '');
    await tester.pump();
    await settle(tester);
    expect(find.textContaining('Asha Test asked'), findsOneWidget);
    expect(find.textContaining('Chitra Test asked'), findsOneWidget);
  });

  testWidgets('a search that fails shows no rows from the one before', (
    tester,
  ) async {
    for (final path in [_roles, _mentors, _mentorChanges, _tasks]) {
      final ok = adapter.routes['GET $path']!;
      adapter.routes['GET $path'] = (o) =>
          o.uri.queryParameters['search'] == 'broken'
          ? FakeResponse(500, _envelope({}))
          : ok(o);
    }
    await pump(tester);
    expect(find.textContaining('Asha Test asked'), findsOneWidget);
    final field = find.descendant(
      of: find.byType(MuSearchField),
      matching: find.byType(TextField),
    );

    await tester.enterText(field, 'broken');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    expect(find.textContaining('Asha Test asked'), findsNothing);
    expect(find.textContaining('Ben Sample applied'), findsNothing);
    expect(find.text('Retry'), findsWidgets);
  });

  testWidgets('Roles can be narrowed to one role', (tester) async {
    roles
      ..add(_roleRow('link-2', 'Campus Lead', 'Chitra Test'))
      ..add(_roleRow('link-3', 'Campus Lead', 'Divya Test'));
    await pump(tester);

    await openChip(tester, 'Roles (3)');
    // A chip per role with requests waiting; none for the empty ones.
    expect(find.widgetWithText(MuFilterChip, 'All roles'), findsOneWidget);
    expect(
      find.widgetWithText(MuFilterChip, 'Campus Lead (2)'),
      findsOneWidget,
    );
    expect(find.widgetWithText(MuFilterChip, 'Enabler (1)'), findsOneWidget);
    expect(find.textContaining('Lead Enabler'), findsNothing);

    await openChip(tester, 'Campus Lead (2)');
    expect(find.textContaining('Chitra Test asked'), findsOneWidget);
    expect(find.textContaining('Divya Test asked'), findsOneWidget);
    expect(find.textContaining('Asha Test asked'), findsNothing);
    // One role needs no heading.
    expect(find.text('CAMPUS LEAD (2)'), findsNothing);

    await openChip(tester, 'All roles');
    expect(find.textContaining('Asha Test asked'), findsOneWidget);
    expect(find.text('CAMPUS LEAD (2)'), findsOneWidget);

    // Another queue starts on all its lists again.
    await openChip(tester, 'Campus Lead (2)');
    await openChip(tester, 'Mentors (1)');
    await openChip(tester, 'Roles (3)');
    expect(
      tester
          .widget<MuFilterChip>(find.widgetWithText(MuFilterChip, 'All roles'))
          .selected,
      isTrue,
    );
  });

  testWidgets('a list that fails to load offers Retry', (tester) async {
    adapter.routes['GET $_tasks'] = (_) => const FakeResponse(-1, null);
    await pump(tester);

    // The other queues are there; Tasks has a chip without a number.
    expect(find.textContaining('Asha Test asked'), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);
    expect(find.text('TASKS'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Retry'), findsOneWidget);

    await openChip(tester, 'Tasks');
    expect(find.text('Something went wrong'), findsOneWidget);

    adapter.routes['GET $_tasks'] = (o) => _page(tasks, o, key: 'tasks');
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settle(tester);
    expect(find.textContaining('Build a CLI from'), findsOneWidget);
    expect(find.text('Tasks (1)'), findsOneWidget);
  });

  testWidgets('when nothing can be counted, the whole inbox offers Retry', (
    tester,
  ) async {
    final working = Map.of(adapter.routes);
    for (final path in [
      _roles,
      _mentors,
      _mentorChanges,
      _tasks,
      _organisations,
      _igs,
    ]) {
      adapter.routes['GET $path'] = (_) => const FakeResponse(-1, null);
    }
    await pump(tester);
    expect(find.text('Something went wrong'), findsOneWidget);

    adapter.routes.addAll(working);
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settle(tester);
    expect(find.text('All (4)'), findsOneWidget);
    expect(find.textContaining('Asha Test asked'), findsOneWidget);
  });

  testWidgets('with nothing waiting, it says so', (tester) async {
    roles = [];
    mentors = [];
    tasks = [];
    organisations = [];
    await pump(tester);

    expect(find.text('All'), findsOneWidget);
    expect(find.byType(MuFilterChip), findsOneWidget);
    expect(find.text('Nothing waiting'), findsOneWidget);
  });
}
