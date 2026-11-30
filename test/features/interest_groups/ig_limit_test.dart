import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/interest_groups/domain/entities/interest_group_summary.dart';
import 'package:mulearn_app/features/interest_groups/presentation/providers/interest_groups_controller.dart';
import 'package:mulearn_app/features/interest_groups/presentation/screens/interest_groups_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _profile = '/api/v1/dashboard/profile/user-profile/';
const _mine = '/api/v1/dashboard/profile/ig-edit/';

InterestGroupSummary _group(int n) => InterestGroupSummary(
  id: 'g$n',
  name: 'Group $n',
  code: 'G$n',
  category: 'coder',
  memberCount: 10,
  leads: const [],
  mentors: const [],
);

/// A learner at [level] who the server counts as being in [joined] groups.
/// `user-profile` lists only [inProfile] of them: the backend leaves out a
/// joined group that has no level record (profile_serializer.py
/// `get_interest_groups`), while the join cap counts every link.
void main() {
  late FakeHttpAdapter adapter;

  Future<void> pump(
    WidgetTester tester, {
    required String level,
    required int joined,
    // `user-profile.max_interest_groups`; null is a server without it.
    int? serverLimit,
    int inProfile = 0,
    bool mineFails = false,
    String? rejectJoinWith,
  }) async {
    final links = [
      for (var n = 1; n <= joined; n++) {'id': 'g$n', 'name': 'Group $n'},
    ];
    adapter = FakeHttpAdapter({
      'GET $_profile': (_) {
        final body = loadFixture('dev/user_profile');
        final response = Map<String, dynamic>.of(
          body['response'] as Map<String, dynamic>,
        );
        response['level'] = level;
        if (serverLimit != null) {
          response['max_interest_groups'] = serverLimit;
        }
        response['interest_groups'] = [
          for (final link in links.take(inProfile))
            {
              ...link,
              'karma': 0,
              'selected': true,
              'level': {'count': 1, 'unit': 'level'},
            },
        ];
        return FakeResponse(200, {...body, 'response': response});
      },
      'GET $_mine': (_) => mineFails
          ? const FakeResponse(500, null)
          : FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {'general': <String>[]},
              'response': links,
            }),
      'POST /api/v1/dashboard/ig/g7/join/': (_) => rejectJoinWith == null
          ? FakeResponse(200, loadFixture('dev/ig_join_ok'))
          : FakeResponse(400, {
              'hasError': true,
              'statusCode': 400,
              'message': {
                'general': [rejectJoinWith],
              },
              'response': <String, dynamic>{},
            }),
    });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        interestGroupsCatalogProvider.overrideWith(
          (_) async => [for (var n = 1; n <= 7; n++) _group(n)],
        ),
      ],
    );
    addTearDown(container.dispose);
    tester.view.physicalSize = const Size(1080, 12000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const InterestGroupsScreen(),
        ),
      ),
    );
    await settle(tester);
  }

  int joinRequests() =>
      adapter.requests.where((r) => r.method == 'POST').length;

  Future<void> join7(WidgetTester tester) async {
    final sticker = find.ancestor(
      of: find.text('Group 7'),
      matching: find.byType(MuIgSticker),
    );
    await tester.tap(find.descendant(of: sticker, matching: find.text('Join')));
    await settle(tester);
  }

  /// Lets a toast finish, so no timer is left running.
  Future<void> dismissToast(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 10));
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('groups the profile leaves out still count and show as yours', (
    tester,
  ) async {
    await pump(tester, level: 'lvl4', joined: 3, serverLimit: 3);

    expect(find.text('YOURS · 3 OF 3'), findsOneWidget);
    await join7(tester);

    expect(joinRequests(), 0, reason: 'the app knows the cap is reached');
    expect(
      find.text(
        "You're in 3 of 3 groups. Reach Level 5 to join up to 6, "
        'or leave one to join another.',
      ),
      findsOneWidget,
    );
    await dismissToast(tester);
  });

  testWidgets('below Level 5 the screen says what Level 5 unlocks', (
    tester,
  ) async {
    await pump(tester, level: 'lvl2', joined: 1, inProfile: 1, serverLimit: 3);

    expect(find.textContaining('up to 3 groups'), findsOneWidget);
    expect(find.textContaining('6 from Level 5'), findsOneWidget);
  });

  testWidgets('when the server allows six, a fourth group is sent to it', (
    tester,
  ) async {
    await pump(tester, level: 'lvl5', joined: 3, inProfile: 3, serverLimit: 6);

    expect(find.text('YOURS · 3 OF 6'), findsOneWidget);
    expect(find.textContaining('up to 6 groups'), findsOneWidget);
    await join7(tester);

    expect(joinRequests(), 1);
    await dismissToast(tester);
  });

  testWidgets('at six of six, joining says why', (tester) async {
    await pump(tester, level: 'lvl7', joined: 6, inProfile: 6, serverLimit: 6);

    await join7(tester);

    expect(joinRequests(), 0);
    expect(
      find.text("You're in 6 of 6 groups. Leave one to join another."),
      findsOneWidget,
    );
    await dismissToast(tester);
  });

  testWidgets('a server without the limit allows three and promises no more', (
    tester,
  ) async {
    await pump(tester, level: 'lvl6', joined: 3, inProfile: 3);

    expect(find.text('YOURS · 3 OF 3'), findsOneWidget);
    expect(find.textContaining('Level 5'), findsNothing);
    await join7(tester);

    expect(joinRequests(), 0);
    expect(
      find.text("You're in 3 of 3 groups. Leave one to join another."),
      findsOneWidget,
    );
    await dismissToast(tester);
  });

  testWidgets('if the server still refuses, its reason is shown', (
    tester,
  ) async {
    await pump(
      tester,
      level: 'lvl5',
      joined: 3,
      inProfile: 3,
      serverLimit: 6,
      rejectJoinWith: 'Cannot join more than 3 interest groups',
    );

    await join7(tester);

    expect(
      find.text('Cannot join more than 3 interest groups'),
      findsOneWidget,
    );
    await dismissToast(tester);
  });

  testWidgets('if the group list fails, the profile groups are used', (
    tester,
  ) async {
    await pump(tester, level: 'lvl1', joined: 2, inProfile: 2, mineFails: true);

    expect(find.text('YOURS · 2 OF 3'), findsOneWidget);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
