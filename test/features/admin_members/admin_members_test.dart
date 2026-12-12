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
import 'package:mulearn_app/features/admin_members/domain/member_sort.dart';
import 'package:mulearn_app/features/admin_members/presentation/admin_members_routes.dart';

import '../../support/fake_http_adapter.dart';

const _base = '/api/v1/dashboard';
const _members = '$_base/user/';
const _pending = '$_base/user/verification/';
const _search = '$_base/user/search/';
const _roles = '$_base/roles/';
const _userRole = '$_base/roles/user-role/';

const _memberId = '0b7c4b8e-0000-4000-8000-000000000001';
const _member = '$_base/user/$_memberId/';
const _adminId = '0b7c4b8e-0000-4000-8000-0000000000aa';

Map<String, dynamic> _envelope(Object? response, [String message = '']) => {
  'hasError': false,
  'statusCode': 200,
  'message': {
    'general': message.isEmpty ? <String>[] : [message],
  },
  'response': response,
};

Map<String, dynamic> _page(List<Map<String, dynamic>> data) => _envelope({
  'data': data,
  'pagination': {
    'count': data.length,
    'totalPages': 1,
    'isNext': false,
    'isPrev': false,
    'nextPage': null,
  },
});

/// `UserDashboardSerializer`.
const _memberRow = {
  'id': _memberId,
  'full_name': 'Test Member',
  'muid': 'test-member@mulearn',
  'discord_id': null,
  'email': 'test.member@example.com',
  'mobile': '9000000001',
  'created_at': '2026-01-10T09:00:00Z',
  'karma': 1250,
  'level': 'lvl3',
};

/// `UserDetailsSerializer`: role link ids only, one per link (Student is
/// linked twice, once per interest group).
const _memberDetail = {
  'user_id': _memberId,
  'full_name': 'Test Member',
  'email': 'test.member@example.com',
  'mobile': '9000000001',
  'gender': null,
  'discord_id': null,
  'dob': null,
  'role': ['role-student', 'role-campus-lead', 'role-student'],
  'organizations': null,
  'interest_groups': <String>[],
  'district': null,
};

/// The role catalogue (`RoleAPI`), with the four roles added elsewhere.
const _catalogue = [
  {'id': 'role-associate', 'title': 'Associate'},
  {'id': 'role-campus-lead', 'title': 'Campus Lead'},
  {'id': 'role-company', 'title': 'Company'},
  {'id': 'role-intern', 'title': 'Intern'},
  {'id': 'role-intern-lead', 'title': 'Intern Lead'},
  {'id': 'role-lead-enabler', 'title': 'Lead Enabler'},
  {'id': 'role-mentor', 'title': 'Mentor'},
  {'id': 'role-student', 'title': 'Student'},
];

/// Admin workspace: Members (docs/admin-workspace.md). The list searches
/// and sorts on the server; a member's page adds and removes roles one at a
/// time, never on the Admin's own page.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_members': (_) => _page([_memberRow]).reply,
      'GET $_member': (_) => _envelope(_memberDetail).reply,
      'GET $_pending': (_) => _page([
        {
          'id': 'link-1',
          'user_id': _memberId,
          'muid': 'test-member@mulearn',
          'email': 'test.member@example.com',
          'verified': false,
          'role_id': 'role-campus-lead',
          'role_title': 'Campus Lead',
        },
      ]).reply,
      'GET $_search': (_) => _page([
        {
          'id': _memberId,
          'full_name': 'Test Member',
          'muid': 'test-member@mulearn',
          'profile_pic': null,
          'karma': '1250',
          'organizations': [
            {
              'id': 'org-1',
              'title': 'Test College of Engineering',
              'code': 'TCE',
              'org_type': 'College',
            },
          ],
          'interest_groups': [
            {'id': 'ig-1', 'name': 'Web Development'},
          ],
        },
      ]).reply,
      'GET $_roles': (_) => _page(_catalogue).reply,
    });
  });

  List<Map<String, String>> listQueries() => [
    for (final r in adapter.requests)
      if (r.method == 'GET' && r.uri.path == _members)
        Map.of(r.uri.queryParameters),
  ];

  int count(String method, String path) => adapter.requests
      .where((r) => r.method == method && r.uri.path == path)
      .length;

  Map<String, dynamic> bodyOf(String method, String path) {
    final r = adapter.requests.lastWhere(
      (RequestOptions r) => r.method == method && r.uri.path == path,
    );
    return (r.data is String ? jsonDecode(r.data as String) : r.data)
        as Map<String, dynamic>;
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> drainToast(WidgetTester tester) =>
      tester.pump(const Duration(seconds: 4));

  Future<void> pump(
    WidgetTester tester,
    String location, {
    String myId = _adminId,
  }) async {
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        workspaceAccessProvider.overrideWith(
          (ref) async => const WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: {AdminTool.members},
            isVerifiedAdmin: true,
          ),
        ),
        myProfilePayloadProvider.overrideWith((ref) async => {'id': myId}),
        currentUserProvider.overrideWith(
          (ref) async => CurrentUser(
            muid: myId == _memberId
                ? 'test-member@mulearn'
                : 'test-admin@mulearn',
            fullName: 'Test Admin',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        ...adminMembersRoutes(),
        GoRoute(
          path: RoutePaths.adminOrganisation,
          builder: (_, s) => Text('organisation ${s.pathParameters['code']}'),
        ),
        GoRoute(
          path: '/u/:muid',
          builder: (_, s) => Text('profile ${s.pathParameters['muid']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 5000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  test('each sort asks the backend for its order', () {
    expect(MemberSort.values.map((s) => (s.label, s.query)), [
      ('Newest', '-created_at'),
      ('Karma', '-karma'),
      ('Name', 'full_name'),
    ]);
    expect(rolesAddedElsewhere, {
      'Mentor',
      'Company',
      'Intern',
      'Intern Lead',
      'Suspended',
    });
  });

  test('add role leaves out Suspended and the roles of one interest group', () {
    for (final title in [
      'Suspended',
      'Mentor',
      'WEB IGLead',
      'WEB CampusIGLead',
      'WEB CampusIGCoLead',
    ]) {
      expect(offeredInAddRole(title), isFalse, reason: title);
    }
    for (final title in ['IG Lead', 'Campus Lead', 'Fellow', 'Student']) {
      expect(offeredInAddRole(title), isTrue, reason: title);
    }
  });

  testWidgets('the list asks for newest first, then searches and sorts', (
    tester,
  ) async {
    await pump(tester, RoutePaths.adminMembers);

    expect(listQueries().single, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-created_at',
    });
    expect(find.text('Test Member'), findsOneWidget);
    expect(find.text('test-member@mulearn · Level 3'), findsOneWidget);
    expect(find.text('1,250'), findsOneWidget);
    expect(find.text('1 member'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '  test   member ');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    expect(listQueries().last, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-created_at',
      'search': 'test member',
    });

    await tester.tap(find.widgetWithText(MuFilterChip, 'Karma'));
    await settle(tester);
    expect(listQueries().last, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-karma',
      'search': 'test member',
    });
  });

  testWidgets('a search with no match says so', (tester) async {
    await pump(tester, RoutePaths.adminMembers);
    adapter.routes['GET $_members'] = (_) => _page([]).reply;

    await tester.enterText(find.byType(TextField), 'nobody');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);

    expect(find.text('No members found'), findsOneWidget);
  });

  testWidgets('a row opens the member: details, roles, organisations', (
    tester,
  ) async {
    await pump(tester, RoutePaths.adminMembers);

    await tester.tap(find.text('Test Member'));
    await settle(tester);

    expect(find.text('test.member@example.com'), findsOneWidget);
    expect(find.text('test-member@mulearn'), findsOneWidget);
    expect(find.text('1,250'), findsOneWidget);
    expect(find.text('Level 3'), findsOneWidget);
    // The member is looked up by email for their muID, karma and level, and
    // for the role links waiting for approval.
    expect(listQueries().last, {
      'pageIndex': '1',
      'perPage': '50',
      'search': 'test.member@example.com',
    });
    final pending = adapter.requests.lastWhere((r) => r.uri.path == _pending);
    expect(pending.uri.queryParameters['search'], 'test.member@example.com');

    // One row per role, by name, whether verified or waiting.
    expect(find.text('Campus Lead'), findsOneWidget);
    expect(find.text('Waiting for approval'), findsOneWidget);
    expect(find.text('Student'), findsOneWidget);
    expect(find.text('Verified'), findsOneWidget);

    expect(find.text('Test College of Engineering'), findsOneWidget);
    expect(find.text('College · TCE'), findsOneWidget);
    expect(find.text('Web Development'), findsOneWidget);
    final search = adapter.requests.lastWhere((r) => r.uri.path == _search);
    expect(search.uri.queryParameters['search'], 'test-member@mulearn');

    await tester.tap(find.text('Test College of Engineering'));
    await settle(tester);
    expect(find.text('organisation TCE'), findsOneWidget);
  });

  testWidgets('the public profile is one tap away', (tester) async {
    await pump(tester, RoutePaths.adminMemberPath(_memberId));

    await tester.tap(find.byTooltip('Public profile'));
    await settle(tester);

    expect(find.text('profile test-member@mulearn'), findsOneWidget);
  });

  testWidgets('a role waiting on a later page of the lookup reads as waiting', (
    tester,
  ) async {
    // Fifty other people's links match the email search before the
    // member's own.
    adapter.routes['GET $_pending'] = (o) {
      final first = o.uri.queryParameters['pageIndex'] == '1';
      Map<String, dynamic> link(String id, String userId) => {
        'id': id,
        'user_id': userId,
        'muid': '$userId@mulearn',
        'email': 'test.member@example.com',
        'verified': false,
        'role_id': 'role-campus-lead',
        'role_title': 'Campus Lead',
      };
      return _envelope({
        'data': first
            ? [for (var i = 0; i < 50; i++) link('other-link-$i', 'other-$i')]
            : [link('link-1', _memberId)],
        'pagination': {
          'count': 51,
          'totalPages': 2,
          'isNext': first,
          'isPrev': !first,
          'nextPage': first ? 2 : null,
        },
      }).reply;
    };
    await pump(tester, RoutePaths.adminMembers);

    await tester.tap(find.text('Test Member'));
    await settle(tester);

    expect(find.text('Waiting for approval'), findsOneWidget);
    expect(
      [
        for (final r in adapter.requests)
          if (r.uri.path == _pending) r.uri.queryParameters['pageIndex'],
      ],
      ['1', '2'],
    );
  });

  testWidgets('add role offers only roles that can be added here, sends '
      'one POST and reloads the member', (tester) async {
    adapter.routes['POST $_userRole'] = (_) =>
        FakeResponse(200, _envelope(null, 'Role Added Successfully'));
    await pump(tester, RoutePaths.adminMemberPath(_memberId));
    expect(count('GET', _member), 1);

    await tester.tap(find.widgetWithText(MuButton, 'Add role'));
    await settle(tester);
    expect(find.text('Add a role'), findsOneWidget);
    expect(find.text('Test Member gets it straight away.'), findsOneWidget);

    await tester.tap(find.text('Pick a role'));
    await settle(tester);
    expect(find.text('Associate'), findsOneWidget);
    expect(find.text('Lead Enabler'), findsOneWidget);
    for (final title in ['Mentor', 'Company', 'Intern', 'Intern Lead']) {
      expect(find.text(title), findsNothing, reason: title);
    }
    // Held roles: only their rows on the page behind the sheets.
    expect(find.text('Student'), findsOneWidget);
    expect(find.text('Campus Lead'), findsOneWidget);

    await tester.tap(find.text('Lead Enabler'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Add role').last);
    await settle(tester);

    expect(bodyOf('POST', _userRole), {
      'user_id': _memberId,
      'role_id': 'role-lead-enabler',
    });
    expect(count('POST', _userRole), 1);
    expect(count('GET', _member), 2);
    expect(find.text('Role added'), findsOneWidget);
    expect(find.text('Add a role'), findsNothing);
    await drainToast(tester);
  });

  testWidgets('add role needs a role picked before any request', (
    tester,
  ) async {
    await pump(tester, RoutePaths.adminMemberPath(_memberId));

    await tester.tap(find.widgetWithText(MuButton, 'Add role'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Add role').last);
    await settle(tester);

    expect(find.text('Pick a role.'), findsOneWidget);
    expect(count('POST', _userRole), 0);
  });

  testWidgets("a refused add keeps the sheet open with the backend's reason", (
    tester,
  ) async {
    adapter.routes['POST $_userRole'] = (_) => const FakeResponse(403, {
      'hasError': true,
      'statusCode': 403,
      'message': {
        'general': ["You can't change your own roles. Ask another admin."],
      },
      'response': <String, dynamic>{},
    });
    await pump(tester, RoutePaths.adminMemberPath(_memberId));

    await tester.tap(find.widgetWithText(MuButton, 'Add role'));
    await settle(tester);
    await tester.tap(find.text('Pick a role'));
    await settle(tester);
    await tester.tap(find.text('Associate'));
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Add role').last);
    await settle(tester);

    expect(
      find.text("You can't change your own roles. Ask another admin."),
      findsOneWidget,
    );
    expect(find.text('Add a role'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('remove asks first, naming the role and the member, then '
      'sends DELETE and reloads', (tester) async {
    adapter.routes['DELETE $_userRole'] = (_) =>
        FakeResponse(200, _envelope(null, 'User Role deleted successfully'));
    await pump(tester, RoutePaths.adminMemberPath(_memberId));

    // Rows go by name: Campus Lead, then Student.
    await tester.tap(find.widgetWithText(MuButton, 'Remove').last);
    await settle(tester);
    expect(find.text('Remove Student from Test Member?'), findsOneWidget);
    await tester.tap(find.widgetWithText(MuButton, 'Cancel'));
    await settle(tester);
    expect(count('DELETE', _userRole), 0);

    await tester.tap(find.widgetWithText(MuButton, 'Remove').last);
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Remove role'));
    await settle(tester);

    expect(bodyOf('DELETE', _userRole), {
      'user_id': _memberId,
      'role_id': 'role-student',
    });
    expect(count('DELETE', _userRole), 1);
    expect(count('GET', _member), 2);
    expect(find.text('Role removed'), findsOneWidget);
    await drainToast(tester);
  });

  testWidgets('while a removal is on its way, no role can be changed again', (
    tester,
  ) async {
    adapter.routes['DELETE $_userRole'] = (_) =>
        FakeResponse(200, _envelope(null, 'User Role deleted successfully'));
    final removing = Completer<void>();
    adapter.holds['DELETE $_userRole'] = removing.future;
    await pump(tester, RoutePaths.adminMemberPath(_memberId));

    bool enabled(String label) => tester
        .widgetList<MuButton>(find.widgetWithText(MuButton, label))
        .any((b) => b.onPressed != null);
    await tester.tap(find.widgetWithText(MuButton, 'Remove').last);
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Remove role'));
    await settle(tester);
    expect(enabled('Remove'), isFalse);
    expect(enabled('Add role'), isFalse);

    removing.complete();
    await settle(tester);
    expect(find.text('Role removed'), findsOneWidget);
    expect(count('DELETE', _userRole), 1);
    expect(enabled('Remove'), isTrue);
    expect(enabled('Add role'), isTrue);
    await drainToast(tester);
  });

  testWidgets('when the role list fails, Retry asks again', (tester) async {
    adapter.routes['GET $_roles'] = (_) => const FakeResponse(-1, null);
    await pump(tester, RoutePaths.adminMemberPath(_memberId));

    expect(find.text("The list of roles couldn't load."), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Add role'), findsNothing);

    adapter.routes['GET $_roles'] = (_) => _page(_catalogue).reply;
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settle(tester);

    expect(find.text('Student'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Add role'), findsOneWidget);
  });

  testWidgets('on their own page an Admin has no role controls', (
    tester,
  ) async {
    await pump(tester, RoutePaths.adminMemberPath(_memberId), myId: _memberId);

    expect(find.text('Student'), findsOneWidget);
    expect(find.widgetWithText(MuButton, 'Add role'), findsNothing);
    expect(find.widgetWithText(MuButton, 'Remove'), findsNothing);
    expect(
      find.text("You can't change your own roles. Ask another admin."),
      findsOneWidget,
    );
  });
}

extension on Map<String, dynamic> {
  FakeResponse get reply => FakeResponse(200, this);
}
