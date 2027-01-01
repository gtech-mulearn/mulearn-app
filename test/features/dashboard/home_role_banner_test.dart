import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/discord_connect.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/widgets/role_pending_banner.dart';
import 'package:mulearn_app/features/dashboard/presentation/screens/home_screen.dart';
import 'package:mulearn_app/features/profile/presentation/screens/profile_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _pendingCopy = 'Mentor account pending verification';

/// Plan 4, Task 1 (ROLE-02): a pending role is announced on Home and Profile,
/// as the dashboard's VerificationStatusBanner does.
void main() {
  Map<String, dynamic> mentorStatus(String status) {
    final body = loadFixture('dev/mentor_status');
    final rows = (body['response'] as List)
        .map((r) => {...r as Map<String, dynamic>, 'status': status})
        .toList();
    return {...body, 'response': rows};
  }

  FakeHttpAdapter adapterFor({
    required String userInfo,
    required String profile,
    String mentor = 'APPROVED',
    Map<String, bool> verified = const {},
  }) {
    return FakeHttpAdapter({
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture(userInfo)),
      'GET /api/v1/dashboard/mentor/status/': (_) =>
          FakeResponse(200, mentorStatus(mentor)),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, withRolesVerified(loadFixture(profile), verified)),
      'GET /api/v1/dashboard/home/learner/summary/': (_) =>
          FakeResponse(200, loadFixture('dev/learner_summary')),
      'GET /api/v1/leaderboard/students/': (_) =>
          FakeResponse(200, loadFixture('dev/leaderboard_students')),
      'GET /api/v1/dashboard/events/featured/': (_) =>
          FakeResponse(200, loadFixture('dev/events_featured')),
      'GET /api/v1/dashboard/profile/': (_) =>
          FakeResponse(200, loadFixture('dev/editable_profile')),
      'GET /api/v1/notification/unread-count/': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': {'unread_count': 0},
      }),
    });
  }

  Future<void> pump(
    WidgetTester tester,
    FakeHttpAdapter adapter,
    Widget screen,
  ) async {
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
        GoRoute(
          path: RoutePaths.mentorApplications,
          builder: (_, __) => const Text('YOUR APPLICATIONS'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 4000);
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
  }

  // Final review, Minor 10 → Important (user: "a user can have multiple
  // roles"): each held campus role is announced on its own, as the dashboard
  // checks Enabler verification on its own.
  Map<String, dynamic> withRoles(
    String fixture,
    List<String> roles, {
    Map<String, bool>? verified,
  }) {
    final body = loadFixture(fixture);
    return {
      ...body,
      'response': {
        ...body['response'] as Map<String, dynamic>,
        'roles': roles,
        if (verified != null)
          'role_verification': [
            for (final e in verified.entries)
              {'role': e.key, 'is_verified': e.value},
          ],
      },
    };
  }

  testWidgets(
    'Home names an unverified Enabler even when Campus Lead is verified',
    (tester) async {
      const roles = ['Student', 'Campus Lead', 'Enabler'];
      final adapter = adapterFor(
        userInfo: 'dev/user_info_campuslead',
        profile: 'dev/user_profile_campuslead',
      );
      adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) =>
          FakeResponse(200, withRoles('dev/user_info_campuslead', roles));
      adapter.routes['GET /api/v1/dashboard/profile/user-profile/'] = (_) =>
          FakeResponse(
            200,
            withRoles(
              'dev/user_profile_campuslead',
              roles,
              verified: {
                'Student': true,
                'Campus Lead': true,
                'Enabler': false,
              },
            ),
          );
      adapter.routes['GET /api/v1/dashboard/campus/home-summary/'] = (_) =>
          FakeResponse(200, loadFixture('dev/campus_home_summary'));
      await pump(tester, adapter, const HomeScreen());

      expect(find.text('Enabler account pending verification'), findsOneWidget);
      expect(
        find.text('Campus Lead account pending verification'),
        findsNothing,
      );
    },
  );

  testWidgets('Home names each unverified campus role', (tester) async {
    const roles = ['Student', 'Campus Lead', 'Enabler'];
    final adapter = adapterFor(
      userInfo: 'dev/user_info_campuslead',
      profile: 'dev/user_profile_campuslead',
    );
    adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) =>
        FakeResponse(200, withRoles('dev/user_info_campuslead', roles));
    adapter.routes['GET /api/v1/dashboard/profile/user-profile/'] = (_) =>
        FakeResponse(
          200,
          withRoles(
            'dev/user_profile_campuslead',
            roles,
            verified: {'Student': true, 'Campus Lead': false, 'Enabler': false},
          ),
        );
    await pump(tester, adapter, const HomeScreen());

    expect(
      find.text('Campus Lead account pending verification'),
      findsOneWidget,
    );
    expect(find.text('Enabler account pending verification'), findsOneWidget);
  });

  testWidgets('Home names an unverified Fellow, and opens no Admin door', (
    tester,
  ) async {
    const roles = ['Student', 'Fellow'];
    final adapter = adapterFor(
      userInfo: 'dev/user_info_campuslead',
      profile: 'dev/user_profile_campuslead',
    );
    adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) =>
        FakeResponse(200, withRoles('dev/user_info_campuslead', roles));
    adapter.routes['GET /api/v1/dashboard/profile/user-profile/'] = (_) =>
        FakeResponse(
          200,
          withRoles(
            'dev/user_profile_campuslead',
            roles,
            verified: {'Student': true, 'Fellow': false},
          ),
        );
    await pump(tester, adapter, const HomeScreen());

    expect(find.text('Fellow account pending verification'), findsOneWidget);
    expect(find.text('Admin workspace'), findsNothing);
  });

  testWidgets(
    'Home names an unverified Zonal Campus Lead, and shows no zone card',
    (tester) async {
      const roles = ['Student', 'Zonal Campus Lead'];
      final adapter = adapterFor(
        userInfo: 'dev/user_info_campuslead',
        profile: 'dev/user_profile_campuslead',
      );
      adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) =>
          FakeResponse(200, withRoles('dev/user_info_campuslead', roles));
      adapter.routes['GET /api/v1/dashboard/profile/user-profile/'] = (_) =>
          FakeResponse(
            200,
            withRoles(
              'dev/user_profile_campuslead',
              roles,
              verified: {'Student': true, 'Zonal Campus Lead': false},
            ),
          );
      await pump(tester, adapter, const HomeScreen());
      expect(
        find.text('Zonal Campus Lead account pending verification'),
        findsOneWidget,
      );
      expect(find.text('Zone'), findsNothing);
    },
  );

  testWidgets('Home names an unverified Intern, and opens no intern door', (
    tester,
  ) async {
    await pump(
      tester,
      adapterFor(
        userInfo: 'serializer/user_info_intern',
        profile: 'serializer/user_profile_intern',
        verified: const {'Intern': false},
      ),
      const HomeScreen(),
    );

    expect(find.text('Intern account pending verification'), findsOneWidget);
    expect(find.text('Intern workspace'), findsNothing);
  });

  testWidgets('Home opens the district for a verified District Campus Lead', (
    tester,
  ) async {
    const roles = ['Student', 'District Campus Lead'];
    final adapter = adapterFor(
      userInfo: 'dev/user_info_campuslead',
      profile: 'dev/user_profile_campuslead',
    );
    adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) =>
        FakeResponse(200, withRoles('dev/user_info_campuslead', roles));
    adapter.routes['GET /api/v1/dashboard/profile/user-profile/'] = (_) =>
        FakeResponse(
          200,
          withRoles(
            'dev/user_profile_campuslead',
            roles,
            verified: {'Student': true, 'District Campus Lead': true},
          ),
        );
    await pump(tester, adapter, const HomeScreen());
    expect(find.textContaining('pending verification'), findsNothing);
    await tester.scrollUntilVisible(find.text('District'), 400);
    expect(find.text('District'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('Home announces a pending mentor', (tester) async {
    await pump(
      tester,
      adapterFor(
        userInfo: 'dev/user_info_mentor',
        profile: 'dev/user_profile_mentor',
        mentor: 'PENDING',
      ),
      const HomeScreen(),
    );

    expect(find.text(_pendingCopy), findsOneWidget);
  });

  testWidgets('Home shows no banner for an approved mentor', (tester) async {
    await pump(
      tester,
      adapterFor(
        userInfo: 'dev/user_info_mentor',
        profile: 'dev/user_profile_mentor',
        verified: const {'Mentor': true},
      ),
      const HomeScreen(),
    );
    expect(find.byType(RolePendingBanner), findsNothing);
    expect(find.text('Mentor role being verified'), findsNothing);
  });

  // Since backend 7a3dbf50 every mentor endpoint reads the verified role,
  // so an approved application alone opens nothing.
  testWidgets('Home says an approved mentor waits for the Mentor role to be '
      'verified', (tester) async {
    await pump(
      tester,
      adapterFor(
        userInfo: 'dev/user_info_mentor',
        profile: 'dev/user_profile_mentor',
      ),
      const HomeScreen(),
    );
    expect(find.text(_pendingCopy), findsOneWidget);
    expect(find.text('Mentor workspace'), findsNothing);

    // The workspace is shut, so the way to the applications is on Home.
    final tile = find.text('Mentor role being verified');
    expect(tile, findsOneWidget);
    await tester.ensureVisible(tile);
    await tester.tap(tile);
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('YOUR APPLICATIONS'), findsOneWidget);
  });

  testWidgets('Home shows no banner for a learner', (tester) async {
    await pump(
      tester,
      adapterFor(userInfo: 'dev/user_info', profile: 'dev/user_profile'),
      const HomeScreen(),
    );
    expect(find.byType(RolePendingBanner), findsNothing);
  });

  testWidgets('Profile announces a pending mentor', (tester) async {
    await pump(
      tester,
      adapterFor(
        userInfo: 'dev/user_info_mentor',
        profile: 'dev/user_profile_mentor',
        mentor: 'PENDING',
      ),
      const ProfileScreen(),
    );

    expect(find.text(_pendingCopy), findsOneWidget);
  });
}
