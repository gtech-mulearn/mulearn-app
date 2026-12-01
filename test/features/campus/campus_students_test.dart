import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_student.dart';
import 'package:mulearn_app/features/campus/domain/student_filter.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_overview_screen.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_student_screen.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_students_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _base = '/api/v1/dashboard/campus';
const _org = 'ad3a3793-d780-4ec1-b03e-fac92e0faa0d';

/// The Students list and the student lookup: the campus leaderboard.
const _students = '$_base/$_org/leaderboard/';

/// The overview's top five.
const _details = '$_base/student-details/';
const _qa = 'qastudentone@mulearn';

/// Plan 4, Task 9 (K2): the campus's students — search, sort, alumni — and
/// one student's activity.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_students': (o) => FakeResponse(
        200,
        loadFixture(
          o.queryParameters.containsKey('search')
              ? 'dev/campus_students_search'
              : 'dev/campus_students_page1',
        ),
      ),
      'GET $_details': (_) =>
          FakeResponse(200, loadFixture('dev/campus_students_page1')),
      'GET $_base/students/qastudentone%40mulearn/activity/': (_) =>
          FakeResponse(200, loadFixture('serializer/campus_student_activity')),
      'GET $_base/home-summary/': (_) =>
          FakeResponse(200, loadFixture('dev/campus_home_summary')),
      'GET $_base/weekly-karma/': (_) =>
          FakeResponse(200, loadFixture('dev/campus_weekly_karma')),
    });
  });

  List<Map<String, dynamic>> queries() => [
    for (final r in adapter.requests)
      if (r.uri.path == _students) Map.of(r.uri.queryParameters),
  ];

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<GoRouter> pump(
    WidgetTester tester,
    String location, {
    bool manager = false,
  }) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.open,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: manager,
            campusChapters: manager,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(
          path: '/campus',
          builder: (_, __) => const CampusOverviewScreen(),
        ),
        GoRoute(
          path: '/campus/students',
          builder: (_, __) => const CampusStudentsScreen(),
        ),
        GoRoute(
          path: '/campus/students/:muid',
          builder: (_, s) => CampusStudentScreen(
            muid: s.pathParameters['muid']!,
            student: s.extra is CampusStudent
                ? s.extra! as CampusStudent
                : null,
          ),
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
    return router;
  }

  test('each sort asks the backend for its order', () {
    expect(StudentSort.values.map((s) => (s.label, s.query)), [
      ('Karma', '-karma'),
      ('Level', '-level'),
      ('Newest', '-join_date'),
      ('Name', 'full_name'),
    ]);
  });

  testWidgets(
    'the list shows how many, and each student with level and groups',
    (tester) async {
      await pump(tester, '/campus/students');

      expect(find.text('23 students'), findsOneWidget);
      expect(find.text(_qa), findsOneWidget);
      expect(find.textContaining('Level 1'), findsWidgets);
      expect(find.textContaining('3 groups'), findsWidgets);
      expect(queries().first, containsPair('sortBy', '-karma'));
    },
  );

  testWidgets('search waits for a pause, then asks once', (tester) async {
    await pump(tester, '/campus/students');

    await tester.enterText(find.byType(TextField), 'Ana');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.byType(TextField), 'Ananya');
    await tester.pump(const Duration(milliseconds: 350));
    await settle(tester);

    final searches = queries().where((q) => q.containsKey('search')).toList();
    expect(searches, hasLength(1));
    expect(searches.single['search'], 'Ananya');
    expect(find.text('1 student'), findsOneWidget);
  });

  testWidgets('sort and alumni chips ask the backend', (tester) async {
    await pump(tester, '/campus/students');

    await tester.tap(find.text('Newest'));
    await settle(tester);
    expect(queries().last['sortBy'], '-join_date');

    await tester.ensureVisible(find.text('Alumni', skipOffstage: false));
    await tester.pump();
    await tester.tap(find.text('Alumni'));
    await settle(tester);
    expect(queries().last['is_alumni'], 'true');
  });

  testWidgets('no match shows the dashboard no-results state', (tester) async {
    adapter.routes['GET $_students'] = (_) => const FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {'general': <String>[]},
      'response': {
        'data': <Object>[],
        'pagination': {
          'count': 0,
          'totalPages': 1,
          'isNext': false,
          'isPrev': false,
          'nextPage': null,
        },
      },
    });
    await pump(tester, '/campus/students');

    expect(find.byType(MuStateDisplay), findsOneWidget);
  });

  testWidgets('a student opens with their activity', (tester) async {
    await pump(tester, '/campus/students');

    await tester.tap(find.text(_qa));
    await settle(tester);

    expect(find.byType(CampusStudentScreen), findsOneWidget);
    expect(find.text('Build your first Flutter screen'), findsOneWidget);
    expect(find.text('+50'), findsOneWidget);
    expect(find.text('Approved'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('Rejected'), findsOneWidget);
  });

  testWidgets('a student with no activity says so', (tester) async {
    adapter.routes['GET $_base/students/qastudentone%40mulearn/activity/'] =
        (_) =>
            FakeResponse(200, loadFixture('dev/campus_student_activity_empty'));
    await pump(tester, '/campus/students/$_qa');

    expect(find.text('No activity yet.'), findsOneWidget);
  });

  testWidgets('a student page links to their public profile', (tester) async {
    await pump(tester, '/campus/students/$_qa');

    await tester.tap(find.text('View public profile'));
    await settle(tester);
    expect(find.text('profile $_qa'), findsOneWidget);
  });

  /// The QA student as the leaderboard sends them: with their user id.
  Map<String, dynamic> qaRow({bool alumni = false}) {
    final rows =
        (loadFixtureResponse('dev/campus_students_page1')! as Map)['data']
            as List;
    return {
      ...(rows.firstWhere((r) => (r as Map)['muid'] == _qa)
          as Map<String, dynamic>),
      'user_id': 'user-qa',
      'is_alumni': alumni,
    };
  }

  FakeResponse rows(List<Map<String, dynamic>> data) => FakeResponse(200, {
    'hasError': false,
    'statusCode': 200,
    'message': {'general': <String>[]},
    'response': {
      'data': data,
      'pagination': {'count': data.length, 'totalPages': 1, 'isNext': false},
    },
  });

  // The campus leaderboard searches full_name and muid
  // (CampusStudentLeaderboardAPI), so a muID finds its student.
  void searchLikeTheBackend({bool alumni = false}) =>
      adapter.routes['GET $_students'] = (o) {
        final search = o.queryParameters['search'] as String?;
        if (search == null) {
          return FakeResponse(200, loadFixture('dev/campus_students_page1'));
        }
        return search == _qa ? rows([qaRow(alumni: alumni)]) : rows(const []);
      };

  testWidgets(
    'a tapped student shows who they are, never "not at your campus"',
    (tester) async {
      searchLikeTheBackend();
      await pump(tester, '/campus/students');

      await tester.tap(find.text(_qa));
      await settle(tester);

      expect(find.textContaining('not at your campus'), findsNothing);
      expect(find.text('Computer Science · Class of 2027'), findsOneWidget);
    },
  );

  testWidgets('a cold link to a student looks them up by muID', (tester) async {
    searchLikeTheBackend();
    await pump(tester, '/campus/students/$_qa');

    expect(find.text('Computer Science · Class of 2027'), findsOneWidget);
    expect(find.text('Build your first Flutter screen'), findsOneWidget);
    expect(queries().single['search'], _qa);
  });

  testWidgets(
    'a cold link to someone the lookup cannot find still shows the muID and activity',
    (tester) async {
      adapter.routes['GET $_students'] = (_) => rows(const []);
      await pump(tester, '/campus/students/$_qa');

      expect(find.textContaining('not at your campus'), findsNothing);
      expect(find.text(_qa), findsWidgets);
      expect(find.text('Build your first Flutter screen'), findsOneWidget);
    },
  );

  testWidgets('an enabler sees no Manage section', (tester) async {
    searchLikeTheBackend();
    await pump(tester, '/campus/students/$_qa');

    expect(find.text('MANAGE'), findsNothing);
    expect(find.text('Mark as alumni'), findsNothing);
  });

  testWidgets('a lead marks a student as alumni after confirming', (
    tester,
  ) async {
    searchLikeTheBackend();
    adapter.routes['PATCH $_base/change-student-type/user-qa/'] = (_) =>
        rows(const []);
    await pump(tester, '/campus/students/$_qa', manager: true);

    await tester.tap(find.widgetWithText(MuButton, 'Mark as alumni'));
    await settle(tester);
    expect(
      find.textContaining('excluded from active student views'),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(MuButton, 'Yes, mark as alumni'));
    await settle(tester);

    final patch = adapter.requests.lastWhere((r) => r.method == 'PATCH');
    expect(patch.uri.path, '$_base/change-student-type/user-qa/');
    expect(
      patch.data is String ? jsonDecode(patch.data as String) : patch.data,
      {'is_alumni': true},
    );
    expect(find.text('Marked as alumni'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a lead nominates a current student as Campus Mentor', (
    tester,
  ) async {
    searchLikeTheBackend();
    adapter.routes['POST $_base/assign-mentor/'] = (_) =>
        const FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {
            'general': ['Campus Mentor nomination submitted.'],
          },
          'response': <String, dynamic>{},
        });
    await pump(tester, '/campus/students/$_qa', manager: true);

    await tester.tap(
      find.widgetWithText(MuButton, 'Nominate as Campus Mentor'),
    );
    await settle(tester);
    expect(
      find.textContaining('A platform admin gives the final approval'),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(MuButton, 'Nominate'));
    await settle(tester);

    final post = adapter.requests.lastWhere((r) => r.method == 'POST');
    expect(post.data is String ? jsonDecode(post.data as String) : post.data, {
      'muid': _qa,
    });
    expect(find.text('Campus Mentor nomination submitted.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets(
    'an alumnus can be made a current student again, but not nominated',
    (tester) async {
      searchLikeTheBackend(alumni: true);
      await pump(tester, '/campus/students/$_qa', manager: true);

      expect(
        find.widgetWithText(MuButton, 'Mark as active student'),
        findsOneWidget,
      );
      expect(find.text('Nominate as Campus Mentor'), findsNothing);
    },
  );

  testWidgets("a refused nomination shows the backend's reason", (
    tester,
  ) async {
    searchLikeTheBackend();
    adapter.routes['POST $_base/assign-mentor/'] = (_) =>
        const FakeResponse(400, {
          'hasError': true,
          'statusCode': 400,
          'message': {
            'general': [
              'Student is already a Campus Mentor or has a pending request',
            ],
          },
          'response': <String, dynamic>{},
        });
    await pump(tester, '/campus/students/$_qa', manager: true);

    await tester.tap(
      find.widgetWithText(MuButton, 'Nominate as Campus Mentor'),
    );
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Nominate'));
    await settle(tester);

    expect(
      find.text('Student is already a Campus Mentor or has a pending request'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('the search hint promises only what the backend searches', (
    tester,
  ) async {
    await pump(tester, '/campus/students');

    expect(find.text('Search by name or muID'), findsOneWidget);
  });

  testWidgets('the overview opens all students and a top student', (
    tester,
  ) async {
    await pump(tester, '/campus');

    await tester.scrollUntilVisible(find.text('All students'), 400);
    await tester.ensureVisible(find.text('All students'));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('All students'));
    await settle(tester);
    expect(find.byType(CampusStudentsScreen), findsOneWidget);
  });
}
