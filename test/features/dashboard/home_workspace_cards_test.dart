import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/discord_connect.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/widgets/workspace_links.dart';
import 'package:mulearn_app/features/dashboard/presentation/screens/home_screen.dart';
import 'package:mulearn_app/features/dashboard/presentation/widgets/workspace_cards.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _overview = 'GET /api/v1/dashboard/mentor/overview/';
const _internStatus = 'GET /api/v1/dashboard/intern/overview/status/';

/// Plan 4, Task 2 (UX-01): role workspaces open from Home and Profile, not
/// new tabs (spec §8.2 item 5).
void main() {
  late FakeHttpAdapter adapter;

  FakeHttpAdapter adapterFor({
    required String userInfo,
    required String profile,
    Map<String, bool> verified = const {},
  }) => FakeHttpAdapter({
    'GET /api/v1/dashboard/user/info/': (_) =>
        FakeResponse(200, loadFixture(userInfo)),
    'GET /api/v1/dashboard/mentor/status/': (_) =>
        FakeResponse(200, loadFixture('dev/mentor_status')),
    'GET /api/v1/dashboard/profile/user-profile/': (_) =>
        FakeResponse(200, withRolesVerified(loadFixture(profile), verified)),
    'GET /api/v1/dashboard/home/learner/summary/': (_) =>
        FakeResponse(200, loadFixture('dev/learner_summary')),
    'GET /api/v1/leaderboard/students/': (_) =>
        FakeResponse(200, loadFixture('dev/leaderboard_students')),
    'GET /api/v1/dashboard/events/featured/': (_) =>
        FakeResponse(200, loadFixture('dev/events_featured')),
    _overview: (_) => FakeResponse(200, loadFixture('dev/mentor_overview')),
    'GET /api/v1/dashboard/campus/home-summary/': (_) =>
        FakeResponse(200, loadFixture('dev/campus_home_summary')),
    _internStatus: (_) =>
        FakeResponse(200, loadFixture('serializer/intern_status')),
    'GET /api/v1/notification/unread-count/': (_) => const FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {'general': <String>[]},
      'response': {'unread_count': 0},
    }),
  });

  Future<GoRouter> pump(WidgetTester tester, Widget screen) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        discordAuthUriProvider.overrideWithValue(
          Uri.parse('https://discord.com/oauth2/authorize?client_id=1'),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/s',
      routes: [
        GoRoute(path: '/s', builder: (_, __) => screen),
        GoRoute(path: '/mentor', builder: (_, __) => const Text('mentor hub')),
        GoRoute(path: '/admin', builder: (_, __) => const Text('admin home')),
        GoRoute(path: '/intern', builder: (_, __) => const Text('intern home')),
        GoRoute(
          path: '/campus',
          builder: (_, __) => const Text('campus overview'),
        ),
      ],
    );
    addTearDown(router.dispose);
    // Tall enough for all of Home: the workspace doors close the page.
    tester.view.physicalSize = const Size(1080, 12000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    return router;
  }

  testWidgets(
    'Home shows an approved mentor their workspace with the upcoming count',
    (tester) async {
      adapter = adapterFor(
        userInfo: 'dev/user_info_mentor',
        profile: 'dev/user_profile_mentor',
        verified: const {'Mentor': true},
      );
      await pump(tester, const HomeScreen());

      expect(find.text('Mentor workspace'), findsOneWidget);
      expect(find.text('2 upcoming sessions'), findsOneWidget);

      await tester.tap(find.text('Mentor workspace'));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('mentor hub'), findsOneWidget);
    },
  );

  testWidgets('the card stays when its count fails to load', (tester) async {
    adapter = adapterFor(
      userInfo: 'dev/user_info_mentor',
      profile: 'dev/user_profile_mentor',
      verified: const {'Mentor': true},
    );
    adapter.routes[_overview] = (_) => const FakeResponse(-1, null);
    await pump(tester, const HomeScreen());

    expect(find.text('Mentor workspace'), findsOneWidget);
    expect(find.text('Sessions, requests and availability'), findsOneWidget);
  });

  // Final review, Important 4: approval mid-session reached Home only after
  // a cold start — pull-to-refresh never fetched the applications again.
  testWidgets('pull-to-refresh shows a mentor approved since the app opened', (
    tester,
  ) async {
    adapter = adapterFor(
      userInfo: 'dev/user_info_mentor',
      profile: 'dev/user_profile_mentor',
      verified: const {'Mentor': true},
    );
    final approved = loadFixture('dev/mentor_status');
    final rows = (approved['response'] as List).cast<Map<String, dynamic>>();
    final pending = {
      ...approved,
      'response': [
        for (final r in rows) {...r, 'status': 'PENDING'},
      ],
    };
    var statusCalls = 0;
    adapter.routes['GET /api/v1/dashboard/mentor/status/'] = (_) =>
        FakeResponse(200, ++statusCalls == 1 ? pending : approved);
    await pump(tester, const HomeScreen());
    expect(find.text('Mentor workspace'), findsNothing);
    expect(find.text('Mentor account pending verification'), findsOneWidget);

    // The refresh completes on its own; awaiting it here would block the pumps.
    unawaited(
      tester
          .widget<RefreshIndicator>(find.byType(RefreshIndicator))
          .onRefresh(),
    );
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(find.text('Mentor workspace'), findsOneWidget);
    expect(find.text('Mentor account pending verification'), findsNothing);
    expect(statusCalls, 2);
  });

  testWidgets('a learner has no workspace card and Home makes no mentor call', (
    tester,
  ) async {
    adapter = adapterFor(
      userInfo: 'dev/user_info',
      profile: 'dev/user_profile',
    );
    await pump(tester, const HomeScreen());

    expect(find.text('Mentor workspace'), findsNothing);
    expect(
      adapter.requests.where(
        (r) => r.uri.path.startsWith('/api/v1/dashboard/mentor/overview'),
      ),
      isEmpty,
    );
  });

  testWidgets(
    'Home shows a verified campus lead their campus with its headline',
    (tester) async {
      adapter = adapterFor(
        userInfo: 'dev/user_info_campuslead',
        profile: 'dev/user_profile_campuslead',
      );
      await pump(tester, const HomeScreen());

      expect(find.text('Campus workspace'), findsOneWidget);
      expect(find.text('SJC · Active members 16'), findsOneWidget);
      expect(find.text('Mentor workspace'), findsNothing);

      await tester.tap(find.text('Campus workspace'));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('campus overview'), findsOneWidget);
    },
  );

  group('intern workspace', () {
    FakeHttpAdapter internAdapter() => adapterFor(
      userInfo: 'serializer/user_info_intern',
      profile: 'serializer/user_profile_intern',
    );

    Iterable<Object> statusCalls() => adapter.requests.where(
      (r) => r.uri.path == '/api/v1/dashboard/intern/overview/status/',
    );

    testWidgets('Home shows an intern their workspace, team and karma', (
      tester,
    ) async {
      adapter = internAdapter();
      await pump(tester, const HomeScreen());

      expect(find.text('Intern workspace'), findsOneWidget);
      expect(find.text('168 karma · Pixel Pioneers'), findsOneWidget);
      expect(find.text('Mentor workspace'), findsNothing);
      // Nothing waits for someone to verify it.
      expect(find.textContaining('pending verification'), findsNothing);

      await tester.tap(find.text('Intern workspace'));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('intern home'), findsOneWidget);
    });

    /// The totals the backend counts, from now on.
    void answer(Map<String, dynamic> changes) {
      final body = loadFixture('serializer/intern_status');
      adapter.routes[_internStatus] = (_) => FakeResponse(200, {
        ...body,
        'response': {...body['response'] as Map<String, dynamic>, ...changes},
      });
    }

    testWidgets('the card follows what the workspace showed', (tester) async {
      adapter = internAdapter();
      final router = await pump(tester, const HomeScreen());
      await tester.tap(find.text('Intern workspace'));
      await tester.pump(const Duration(milliseconds: 400));
      answer({'total_intern_karma': 276});
      expect(statusCalls(), hasLength(1));

      router.pop();
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(statusCalls(), hasLength(2));
      expect(find.text('276 karma · Pixel Pioneers'), findsOneWidget);
    });

    testWidgets('the card says what it holds when its line fails to load', (
      tester,
    ) async {
      adapter = internAdapter();
      adapter.routes[_internStatus] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_status_no_team'));
      await pump(tester, const HomeScreen());

      expect(find.text('Intern workspace'), findsOneWidget);
      expect(find.text('Tasks, timesheets and leave'), findsOneWidget);
    });

    testWidgets('without a team name the card shows the karma alone', (
      tester,
    ) async {
      adapter = internAdapter();
      answer({'team': null, 'total_intern_karma': 1208});
      await pump(tester, const HomeScreen());

      expect(find.text('1,208 karma'), findsOneWidget);
    });

    testWidgets('no karma yet is none', (tester) async {
      adapter = internAdapter();
      answer({'total_intern_karma': null});
      await pump(tester, const HomeScreen());

      expect(find.text('0 karma · Pixel Pioneers'), findsOneWidget);
    });

    testWidgets('pull-to-refresh loads the cards’ lines again', (tester) async {
      adapter = internAdapter();
      await pump(tester, const HomeScreen());
      expect(statusCalls(), hasLength(1));
      answer({'total_intern_karma': 276});

      unawaited(
        tester
            .widget<RefreshIndicator>(find.byType(RefreshIndicator))
            .onRefresh(),
      );
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }

      expect(find.text('276 karma · Pixel Pioneers'), findsOneWidget);
      expect(statusCalls(), hasLength(2));
    });

    testWidgets('an unverified Intern gets no door, and Home asks nothing', (
      tester,
    ) async {
      adapter = adapterFor(
        userInfo: 'serializer/user_info_intern',
        profile: 'serializer/user_profile_intern',
        verified: const {'Intern': false},
      );
      await pump(tester, const HomeScreen());

      expect(find.text('Intern account pending verification'), findsOneWidget);
      expect(find.text('Intern workspace'), findsNothing);
      expect(statusCalls(), isEmpty);
    });

    testWidgets('someone else gets no intern door and Home asks nothing', (
      tester,
    ) async {
      adapter = adapterFor(
        userInfo: 'dev/user_info',
        profile: 'dev/user_profile',
      );
      await pump(tester, const HomeScreen());

      expect(find.text('Intern workspace'), findsNothing);
      expect(statusCalls(), isEmpty);
    });

    testWidgets('Profile lists the Intern workspace', (tester) async {
      adapter = internAdapter();
      await pump(tester, const Scaffold(body: WorkspaceLinks()));

      await tester.tap(find.text('Intern workspace'));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('intern home'), findsOneWidget);
    });

    testWidgets('but not to an Intern nobody has verified', (tester) async {
      adapter = adapterFor(
        userInfo: 'serializer/user_info_intern',
        profile: 'serializer/user_profile_intern',
        verified: const {'Intern': false},
      );
      await pump(tester, const Scaffold(body: WorkspaceLinks()));
      expect(find.text('Intern workspace'), findsNothing);
    });
  });

  for (final (userInfo, profile, verified, path) in [
    ('user_info_mentor', 'user_profile_mentor', 'Mentor', 'mentor/overview/'),
    (
      'user_info_enabler',
      'user_profile_enabler',
      'Enabler',
      'campus/home-summary/',
    ),
  ]) {
    testWidgets('pull-to-refresh loads the $verified card’s line again', (
      tester,
    ) async {
      adapter = adapterFor(
        userInfo: 'dev/$userInfo',
        profile: 'dev/$profile',
        verified: {verified: true},
      );
      int calls() => adapter.requests
          .where((r) => r.uri.path == '/api/v1/dashboard/$path')
          .length;
      await pump(tester, const HomeScreen());
      expect(calls(), 1);

      unawaited(
        tester
            .widget<RefreshIndicator>(find.byType(RefreshIndicator))
            .onRefresh(),
      );
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(calls(), 2);
    });
  }

  group('admin workspace', () {
    /// The Fellow profile with the Fellow role not verified yet.
    Map<String, dynamic> unverifiedFellowProfile() {
      final raw = Map<String, dynamic>.from(
        loadFixture('serializer/user_profile_fellow') as Map,
      );
      final resp = Map<String, dynamic>.from(raw['response'] as Map);
      resp['role_verification'] = [
        {'role': 'Student', 'is_verified': true},
        {'role': 'Fellow', 'is_verified': false},
      ];
      raw['response'] = resp;
      return raw;
    }

    testWidgets('Home shows a verified Fellow the Admin workspace', (
      tester,
    ) async {
      adapter = adapterFor(
        userInfo: 'serializer/user_info_fellow',
        profile: 'serializer/user_profile_fellow',
      );
      await pump(tester, const HomeScreen());

      expect(find.text('Admin workspace'), findsOneWidget);
      // A Fellow has no Approvals, so the door says what it holds.
      expect(find.text('Admin tools for your role'), findsOneWidget);
      expect(find.text('Mentor workspace'), findsNothing);

      await tester.tap(find.text('Admin workspace'));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.text('admin home'), findsOneWidget);
    });

    testWidgets('an unverified Fellow gets no Admin door yet', (tester) async {
      adapter = FakeHttpAdapter({
        ...adapterFor(
          userInfo: 'serializer/user_info_fellow',
          profile: 'serializer/user_profile_fellow',
        ).routes,
        'GET /api/v1/dashboard/profile/user-profile/': (_) =>
            FakeResponse(200, unverifiedFellowProfile()),
      });
      await pump(tester, const HomeScreen());
      expect(find.text('Admin workspace'), findsNothing);
    });

    testWidgets('a Student sees no Admin workspace', (tester) async {
      adapter = adapterFor(
        userInfo: 'dev/user_info',
        profile: 'dev/user_profile',
      );
      await pump(tester, const HomeScreen());
      expect(find.text('Admin workspace'), findsNothing);
    });

    testWidgets('Profile lists the Admin workspace for a verified Fellow', (
      tester,
    ) async {
      adapter = adapterFor(
        userInfo: 'serializer/user_info_fellow',
        profile: 'serializer/user_profile_fellow',
      );
      await pump(tester, const Scaffold(body: WorkspaceLinks()));

      expect(find.text('Admin workspace'), findsOneWidget);
    });
  });

  testWidgets('Profile lists the campus workspace for an enabler', (
    tester,
  ) async {
    adapter = adapterFor(
      userInfo: 'dev/user_info_enabler',
      profile: 'dev/user_profile_enabler',
    );
    await pump(tester, const Scaffold(body: WorkspaceLinks()));

    expect(find.text('Campus workspace'), findsOneWidget);
    expect(
      find.text('My campuses'),
      findsOneWidget,
      reason: 'enablers review their campuses',
    );
  });

  // #217: the rows sit on the profile's sheet, the page's own ground, so
  // they are cards in the page's colours, not light-on-night.
  testWidgets('workspace rows use the page colours', (tester) async {
    adapter = adapterFor(
      userInfo: 'dev/user_info_enabler',
      profile: 'dev/user_profile_enabler',
    );
    await pump(tester, const Scaffold(body: WorkspaceLinks()));
    final c = tester.element(find.byType(WorkspaceLinks)).mu.colors;

    final label = tester.widget<Text>(find.text('Campus workspace'));
    expect(label.style!.color, c.ink);
    final row = tester
        .widgetList<Container>(
          find.ancestor(
            of: find.text('Campus workspace'),
            matching: find.byType(Container),
          ),
        )
        .map((w) => (w.decoration as BoxDecoration?)?.color)
        .whereType<Color>()
        .first;
    expect(row, c.surface);
    expect(tester.widget<Text>(find.text('WORKSPACES')).style!.color, c.ink3);
  });

  // User, 2026-11-13: "remember a user can have multiple roles".
  group('one person with several roles', () {
    Map<String, dynamic> withRoles(
      String fixture,
      List<String> roles, {
      List<Map<String, Object>>? verification,
    }) {
      final body = loadFixture(fixture);
      final response = Map<String, dynamic>.of(
        body['response'] as Map<String, dynamic>,
      );
      if (fixture.contains('user_info')) response['roles'] = roles;
      if (verification != null) response['role_verification'] = verification;
      return {...body, 'response': response};
    }

    FakeHttpAdapter everyRole({bool enablerVerified = true}) {
      final a = adapterFor(
        userInfo: 'dev/user_info_campuslead',
        profile: 'dev/user_profile_campuslead',
      );
      a.routes['GET /api/v1/dashboard/user/info/'] = (_) => FakeResponse(
        200,
        withRoles('dev/user_info_campuslead', [
          'Student',
          'Mentor',
          'Campus Lead',
          'Enabler',
        ]),
      );
      a.routes['GET /api/v1/dashboard/profile/user-profile/'] = (_) =>
          FakeResponse(
            200,
            withRoles(
              'dev/user_profile_campuslead',
              const [],
              verification: [
                {'role': 'Student', 'is_verified': true},
                {'role': 'Mentor', 'is_verified': true},
                {'role': 'Campus Lead', 'is_verified': true},
                {'role': 'Enabler', 'is_verified': enablerVerified},
              ],
            ),
          );
      return a;
    }

    testWidgets('Home shows both the mentor and the campus workspace', (
      tester,
    ) async {
      adapter = everyRole();
      await pump(tester, const HomeScreen());

      expect(find.text('Mentor workspace'), findsOneWidget);
      expect(find.text('Campus workspace'), findsOneWidget);
    });

    testWidgets('Profile lists every workspace the person has', (tester) async {
      adapter = everyRole();
      await pump(tester, const Scaffold(body: WorkspaceLinks()));

      expect(find.text('Mentor workspace'), findsOneWidget);
      expect(find.text('Campus workspace'), findsOneWidget);
      expect(find.text('My campuses'), findsOneWidget);
    });
  });

  testWidgets('Profile lists the mentor workspace under Workspaces', (
    tester,
  ) async {
    adapter = adapterFor(
      userInfo: 'dev/user_info_mentor',
      profile: 'dev/user_profile_mentor',
      verified: const {'Mentor': true},
    );
    await pump(tester, const Scaffold(body: WorkspaceLinks()));

    expect(find.text('WORKSPACES'), findsOneWidget);
    await tester.tap(find.text('Mentor workspace'));
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('mentor hub'), findsOneWidget);
  });

  testWidgets('Profile lists nothing for a learner', (tester) async {
    adapter = adapterFor(
      userInfo: 'dev/user_info',
      profile: 'dev/user_profile',
    );
    await pump(tester, const Scaffold(body: WorkspaceLinks()));

    expect(find.text('WORKSPACES'), findsNothing);
  });

  testWidgets('the Admin door counts requests as the Admin page does', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          workspaceAccessProvider.overrideWith(
            (ref) async => const WorkspaceAccess(
              mentor: WorkspaceState.hidden,
              campus: WorkspaceState.hidden,
              enablerCampuses: WorkspaceState.hidden,
              campusLead: false,
              admin: WorkspaceState.open,
              adminTools: {AdminTool.approvals},
            ),
          ),
          approvalsWaitingProvider.overrideWith((ref) async => 2030),
        ],
        child: const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: WorkspaceCards())),
        ),
      ),
    );
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('2,030 waiting for approval'), findsOneWidget);
  });
}
