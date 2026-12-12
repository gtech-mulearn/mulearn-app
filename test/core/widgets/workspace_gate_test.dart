import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/core/widgets/role_pending_banner.dart';
import 'package:mulearn_app/core/widgets/workspace_gate.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// Plan 4, Task 1 (Review Focus 1): a workspace route opened by someone whose
/// role isn't verified shows the pending banner and never builds — so never
/// fetches — the workspace.
void main() {
  Map<String, dynamic> enablerProfile({required bool verified}) {
    final body = loadFixture('dev/user_profile_enabler');
    final response = Map<String, dynamic>.of(
      body['response'] as Map<String, dynamic>,
    );
    response['role_verification'] = [
      {'role': 'Student', 'is_verified': true},
      {'role': 'Enabler', 'is_verified': verified},
    ];
    return {...body, 'response': response};
  }

  Future<FakeHttpAdapter> pumpGate(
    WidgetTester tester, {
    required String userInfo,
    required WidgetBuilder builder,
    Map<String, dynamic>? profile,
    Map<String, dynamic>? userInfoBody,
    WorkspaceState Function(WorkspaceAccess a)? select,
    String role = 'Enabler',
  }) async {
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, userInfoBody ?? loadFixture(userInfo)),
      'GET /api/v1/dashboard/mentor/status/': (_) =>
          FakeResponse(200, loadFixture('dev/mentor_status')),
      if (profile != null)
        'GET /api/v1/dashboard/profile/user-profile/': (_) =>
            FakeResponse(200, profile),
    });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: WorkspaceGate(
            select: select ?? (a) => a.campus,
            role: role,
            builder: builder,
          ),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    return adapter;
  }

  testWidgets('a pending role shows the banner and never builds the workspace', (
    tester,
  ) async {
    final adapter = await pumpGate(
      tester,
      userInfo: 'dev/user_info_enabler',
      profile: enablerProfile(verified: false),
      builder: (_) => throw StateError('the workspace must not be built'),
    );

    expect(find.byType(RolePendingBanner), findsOneWidget);
    expect(find.text('Enabler account pending verification'), findsOneWidget);
    expect(
      find.text(
        'Your enabler profile is awaiting admin approval. You will be notified once your account is verified.',
      ),
      findsOneWidget,
    );
    expect(
      adapter.requests.where(
        (r) => r.path.startsWith('/api/v1/dashboard/campus/'),
      ),
      isEmpty,
    );
    expect(tester.takeException(), isNull);
  });

  // Final review, Important 4: the session providers are kept alive and never
  // auto-retried, so Retry has to fetch them again, not re-read the failure.
  testWidgets('Retry recovers when user info failed once', (tester) async {
    var calls = 0;
    final adapter = await pumpGate(
      tester,
      userInfo: 'dev/user_info_enabler',
      profile: enablerProfile(verified: true),
      builder: (_) => const Text('workspace'),
    );
    adapter.routes['GET /api/v1/dashboard/user/info/'] = (_) => ++calls == 1
        ? const FakeResponse(-1, null)
        : FakeResponse(200, loadFixture('dev/user_info_enabler'));
    // The first load in pumpGate succeeded; fail it as if at launch.
    ProviderScope.containerOf(
      tester.element(find.byType(WorkspaceGate)),
    ).invalidate(currentUserProvider);
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('workspace'), findsNothing);

    await tester.tap(find.text('Retry'));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('workspace'), findsOneWidget);
    expect(calls, 2);
  });

  // Final review, Minor 10 → Important: with Campus Lead and Enabler both
  // unverified, "My campuses" (an Enabler workspace) named Campus Lead.
  testWidgets(
    'a pending enabler workspace names the Enabler role, not another held one',
    (tester) async {
      final info = loadFixture('dev/user_info_enabler');
      final profile = enablerProfile(verified: false);
      final response = Map<String, dynamic>.of(
        profile['response'] as Map<String, dynamic>,
      );
      response['role_verification'] = [
        {'role': 'Student', 'is_verified': true},
        {'role': 'Campus Lead', 'is_verified': false},
        {'role': 'Enabler', 'is_verified': false},
      ];
      await pumpGate(
        tester,
        userInfo: 'dev/user_info_enabler',
        userInfoBody: {
          ...info,
          'response': {
            ...info['response'] as Map<String, dynamic>,
            'roles': ['Student', 'Campus Lead', 'Enabler'],
          },
        },
        profile: {...profile, 'response': response},
        select: (a) => a.enablerCampuses,
        builder: (_) => throw StateError('the workspace must not be built'),
      );

      expect(find.text('Enabler account pending verification'), findsOneWidget);
      expect(
        find.text('Campus Lead account pending verification'),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'a pending zone names the Zonal Campus Lead role, not a campus one',
    (tester) async {
      final info = loadFixture('dev/user_info_enabler');
      final profile = enablerProfile(verified: false);
      final response = Map<String, dynamic>.of(
        profile['response'] as Map<String, dynamic>,
      );
      response['role_verification'] = [
        {'role': 'Student', 'is_verified': true},
        {'role': 'Campus Lead', 'is_verified': false},
        {'role': 'Zonal Campus Lead', 'is_verified': false},
      ];
      await pumpGate(
        tester,
        userInfo: 'dev/user_info_enabler',
        userInfoBody: {
          ...info,
          'response': {
            ...info['response'] as Map<String, dynamic>,
            'roles': ['Student', 'Campus Lead', 'Zonal Campus Lead'],
          },
        },
        profile: {...profile, 'response': response},
        select: (a) => a.zonal,
        role: 'Zonal Campus Lead',
        builder: (_) => throw StateError('the workspace must not be built'),
      );

      expect(
        find.text('Zonal Campus Lead account pending verification'),
        findsOneWidget,
      );
      expect(
        find.text('Campus Lead account pending verification'),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a verified role builds the workspace', (tester) async {
    await pumpGate(
      tester,
      userInfo: 'dev/user_info_enabler',
      profile: enablerProfile(verified: true),
      builder: (_) => const Text('campus workspace'),
    );

    expect(find.text('campus workspace'), findsOneWidget);
    expect(find.byType(RolePendingBanner), findsNothing);
  });

  testWidgets(
    'someone without the role sees that the workspace is not theirs',
    (tester) async {
      await pumpGate(
        tester,
        userInfo: 'dev/user_info',
        profile: loadFixture('dev/user_profile'),
        select: (a) => a.mentor,
        builder: (_) => throw StateError('the workspace must not be built'),
      );

      expect(
        find.text("This workspace isn't available for your account."),
        findsOneWidget,
      );
      expect(
        tester.widget<MuStateDisplay>(find.byType(MuStateDisplay)).variant,
        MuStateVariant.notFound,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('the mentor banner uses the dashboard copy', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: RolePendingBanner(role: 'Mentor')),
      ),
    );

    expect(find.text('Mentor account pending verification'), findsOneWidget);
    expect(
      find.text(
        'Your mentor profile is awaiting admin approval. You will be notified once your account is verified.',
      ),
      findsOneWidget,
    );
  });

  group('Admin tools', () {
    Map<String, dynamic> userInfoWith(List<String> roles) {
      final body = loadFixture('serializer/user_info_fellow');
      final response = Map<String, dynamic>.of(
        body['response'] as Map<String, dynamic>,
      );
      response['roles'] = roles;
      return {...body, 'response': response};
    }

    Map<String, dynamic> profileWith(Map<String, bool> verified) {
      final body = loadFixture('serializer/user_profile_fellow');
      final response = Map<String, dynamic>.of(
        body['response'] as Map<String, dynamic>,
      );
      response['role_verification'] = [
        for (final MapEntry(:key, :value) in verified.entries)
          {'role': key, 'is_verified': value},
      ];
      return {...body, 'response': response};
    }

    testWidgets('an unverified Fellow is told their Fellow role is pending', (
      tester,
    ) async {
      var built = false;
      await pumpGate(
        tester,
        userInfo: 'serializer/user_info_fellow',
        profile: profileWith({'Student': true, 'Fellow': false}),
        select: (a) => a.tool(AdminTool.tasks),
        role: 'Admin',
        builder: (_) {
          built = true;
          return const Text('tasks');
        },
      );

      expect(find.text('Fellow account pending verification'), findsOneWidget);
      expect(built, isFalse);
    });

    testWidgets('an unverified Admin reads "Admin", not "Admins"', (
      tester,
    ) async {
      await pumpGate(
        tester,
        userInfo: 'serializer/user_info_fellow',
        userInfoBody: userInfoWith(['Student', 'Admins']),
        profile: profileWith({'Student': true, 'Admins': false}),
        select: (a) => a.admin,
        role: 'Admin',
        builder: (_) => const Text('admin home'),
      );

      expect(find.text('Admin account pending verification'), findsOneWidget);
      expect(find.text('admin home'), findsNothing);
    });

    testWidgets('a verified Fellow opens their tool', (tester) async {
      await pumpGate(
        tester,
        userInfo: 'serializer/user_info_fellow',
        profile: profileWith({'Student': true, 'Fellow': true}),
        select: (a) => a.tool(AdminTool.tasks),
        role: 'Admin',
        builder: (_) => const Text('tasks'),
      );

      expect(find.text('tasks'), findsOneWidget);
    });

    testWidgets(
      'a verified Fellow gets "Not available" for an Admin-only tool',
      (tester) async {
        await pumpGate(
          tester,
          userInfo: 'serializer/user_info_fellow',
          profile: profileWith({'Student': true, 'Fellow': true}),
          select: (a) => a.tool(AdminTool.members),
          role: 'Admin',
          builder: (_) => const Text('members'),
        );

        expect(find.text('members'), findsNothing);
        expect(
          find.text("This workspace isn't available for your account."),
          findsOneWidget,
        );
      },
    );
  });
}
