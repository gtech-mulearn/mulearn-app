import 'dart:async';

import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/interest_groups/ig_limit.dart';
import 'package:mulearn_app/core/network/cache_config.dart';
import 'package:mulearn_app/core/network/cache_scope_interceptor.dart';
import 'package:mulearn_app/core/network/client_max_age_interceptor.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/cache_store_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/interest_groups/domain/entities/interest_group_summary.dart';
import 'package:mulearn_app/features/interest_groups/presentation/providers/interest_groups_controller.dart';
import 'package:mulearn_app/features/interest_groups/presentation/screens/interest_group_detail_screen.dart';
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
/// What the fake server holds. Tests change it after the app has loaded, as
/// happens on a phone where the app stays open.
class _Server {
  _Server({required this.joined, this.limit});

  /// How many groups (g1, g2, …) the server counts.
  int joined;

  /// Group 7's member count in the list of all groups.
  int members7 = 70;

  /// `max_interest_groups`; null is a server without it.
  int? limit;

  /// No request gets through.
  bool offline = false;

  /// Why a join is refused; null accepts it.
  String? rejectJoinWith;

  /// Why the list of all groups is refused; null sends it.
  String? refuseListWith;
}

void main() {
  late FakeHttpAdapter adapter;
  late _Server server;

  Future<void> pump(
    WidgetTester tester, {
    required String level,
    required int joined,
    // `user-profile.max_interest_groups`; null is a server without it.
    int? serverLimit,
    int inProfile = 0,
    bool mineFails = false,
    String? rejectJoinWith,
    // A group's own page instead of the list.
    String? detailOf,
    // The list of groups through the app's HTTP cache, which keeps it ten
    // minutes, instead of a stand-in.
    bool cachedCatalog = false,
  }) async {
    server = _Server(joined: joined, limit: serverLimit)
      ..rejectJoinWith = rejectJoinWith;
    List<Map<String, String>> links() => [
      for (var n = 1; n <= server.joined; n++)
        {'id': 'g$n', 'name': 'Group $n'},
    ];
    const down = FakeResponse(-1, null);
    adapter = FakeHttpAdapter({
      'GET $_profile': (_) {
        if (server.offline) return down;
        final body = loadFixture('dev/user_profile');
        final response = Map<String, dynamic>.of(
          body['response'] as Map<String, dynamic>,
        );
        response['level'] = level;
        if (server.limit case final limit?) {
          response['max_interest_groups'] = limit;
        }
        response['interest_groups'] = [
          for (final link in links().take(inProfile))
            {
              ...link,
              'karma': 0,
              'selected': true,
              'level': {'count': 1, 'unit': 'level'},
            },
        ];
        return FakeResponse(200, {...body, 'response': response});
      },
      'GET $_mine': (_) => server.offline
          ? down
          : mineFails
          ? const FakeResponse(500, null)
          : FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {'general': <String>[]},
              'response': links(),
            }),
      'POST /api/v1/dashboard/ig/g7/join/': (_) {
        if (server.offline) return down;
        final reason = server.rejectJoinWith;
        if (reason == null) {
          return FakeResponse(200, loadFixture('dev/ig_join_ok'));
        }
        return FakeResponse(400, {
          'hasError': true,
          'statusCode': 400,
          'message': {
            'general': [reason],
          },
          'response': <String, dynamic>{},
        });
      },
      'GET /api/v1/dashboard/ig/list/': (_) => server.refuseListWith != null
          ? FakeResponse(400, {
              'hasError': true,
              'statusCode': 400,
              'message': {
                'general': [server.refuseListWith],
              },
              'response': <String, dynamic>{},
            })
          : FakeResponse(
              200,
              {
                'hasError': false,
                'statusCode': 200,
                'message': {'general': <String>[]},
                'response': {
                  'interestGroup': [
                    for (var n = 1; n <= 7; n++)
                      {
                        'id': 'g$n',
                        'name': 'Group $n',
                        'category': 'coder',
                        'members': n == 7 ? server.members7 : 10 * n,
                      },
                  ],
                },
              },
              // Like the server since backend dd1fad92: no Cache-Control.
            ),
      'DELETE /api/v1/dashboard/ig/g7/leave/': (_) =>
          FakeResponse(200, loadFixture('dev/ig_leave_ok')),
      'GET /api/v1/public/ig/g7/': (_) => FakeResponse(
        200,
        loadFixture('serializer/public_ig_detail_with_project'),
      ),
      'GET /api/v1/dashboard/learningcircle/list/': (_) =>
          FakeResponse(200, loadFixture('dev/ig_circles')),
      'GET /api/v1/dashboard/events/': (_) =>
          FakeResponse(200, loadFixture('dev/ig_events')),
    });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final store = MemCacheStore();
    final scope = CacheScope();
    final dio = fakeDio(adapter);
    if (cachedCatalog) {
      dio.interceptors.addAll([
        const ClientMaxAgeInterceptor(CacheConfig.clientMaxAge),
        DioCacheInterceptor(options: CacheConfig.base(store, scope)),
      ]);
    }
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(dio),
        tokenStorageProvider.overrideWithValue(tokens),
        cacheStoreProvider.overrideWithValue(store),
        cacheScopeProvider.overrideWithValue(scope),
        if (!cachedCatalog)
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
          home: detailOf == null
              ? const InterestGroupsScreen()
              : InterestGroupDetailScreen(groupId: detailOf),
        ),
      ),
    );
    await settle(tester);
  }

  int joinRequests() =>
      adapter.requests.where((r) => r.method == 'POST').length;

  /// Slides the join track all the way.
  Future<void> slide(WidgetTester tester) async {
    await tester.drag(find.byType(MuSlideToConfirm), const Offset(600, 0));
    await settle(tester);
  }

  Future<void> join7(WidgetTester tester) async {
    final sticker = find.ancestor(
      of: find.text('Group 7'),
      matching: find.byType(MuIgSticker),
    );
    await tester.tap(find.descendant(of: sticker, matching: find.text('Join')));
    await settle(tester);
    // Below the limit Join opens a sheet: joining is a slide there.
    if (find.text('Join Group 7').evaluate().isNotEmpty) {
      await slide(tester);
    }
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

  testWidgets("after a join the list shows the group's new member count", (
    tester,
  ) async {
    await pump(
      tester,
      level: 'lvl4',
      joined: 1,
      serverLimit: 3,
      cachedCatalog: true,
    );
    expect(find.text('70 members'), findsOneWidget);

    server.members7 = 71; // the join below adds this user
    await join7(tester);
    await settle(tester); // the list is fetched again after the join

    expect(joinRequests(), 1);
    expect(
      find.text('71 members'),
      findsOneWidget,
      reason: "the list's kept copy is not shown",
    );
    await dismissToast(tester);
  });

  testWidgets('pull-to-refresh fetches the list past its kept copy', (
    tester,
  ) async {
    await pump(
      tester,
      level: 'lvl4',
      joined: 1,
      serverLimit: 3,
      cachedCatalog: true,
    );
    int listRequests() => adapter.requests
        .where((r) => r.path == '/api/v1/dashboard/ig/list/')
        .length;
    expect(find.text('70 members'), findsOneWidget);
    expect(listRequests(), 1);

    server.members7 = 71; // someone joined on the web
    // The refresh completes on its own; awaiting it here would block the pumps.
    unawaited(
      tester
          .widget<RefreshIndicator>(find.byType(RefreshIndicator))
          .onRefresh(),
    );
    await settle(tester);

    expect(listRequests(), 2, reason: 'not answered from the kept copy');
    expect(find.text('71 members'), findsOneWidget);
  });

  testWidgets('a refused pull-to-refresh says why, and the list stays', (
    tester,
  ) async {
    await pump(
      tester,
      level: 'lvl4',
      joined: 1,
      serverLimit: 3,
      cachedCatalog: true,
    );
    server.refuseListWith = 'Interest groups are unavailable.';
    unawaited(
      tester
          .widget<RefreshIndicator>(find.byType(RefreshIndicator))
          .onRefresh(),
    );
    await settle(tester);

    expect(find.text('Interest groups are unavailable.'), findsOneWidget);
    expect(find.text('70 members'), findsOneWidget);
    await dismissToast(tester);
  });

  testWidgets("a second change's list fetch waits for the first", (
    tester,
  ) async {
    await pump(
      tester,
      level: 'lvl4',
      joined: 1,
      serverLimit: 3,
      cachedCatalog: true,
    );
    int listRequests() => adapter.requests
        .where((r) => r.path == '/api/v1/dashboard/ig/list/')
        .length;
    expect(listRequests(), 1);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(InterestGroupsScreen)),
    );
    final controller = container.read(
      interestGroupMembershipControllerProvider.notifier,
    );
    final first = Completer<void>();
    adapter.holds['GET /api/v1/dashboard/ig/list/'] = first.future;

    // Replies only arrive while frames pump, so don't await the toggles.
    Future<void> change({required bool join}) async {
      var done = false;
      unawaited(
        controller.toggle('g7', join: join).whenComplete(() => done = true),
      );
      for (var i = 0; i < 40 && !done; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(done, isTrue, reason: 'the ${join ? 'join' : 'leave'} finishes');
    }

    server.members7 = 71;
    await change(join: true);
    server.members7 = 70;
    await change(join: false);
    await settle(tester);

    expect(
      listRequests(),
      2,
      reason: "the leave's fetch isn't sent while the join's is unanswered",
    );

    first.complete(); // later fetches pass a completed hold straight away
    await settle(tester);
    await settle(tester);

    expect(listRequests(), 3, reason: 'then it goes, after the first');
    expect(find.text('70 members'), findsOneWidget);
  });

  testWidgets("a list fetch queued before sign-out isn't sent", (tester) async {
    await pump(
      tester,
      level: 'lvl4',
      joined: 1,
      serverLimit: 3,
      cachedCatalog: true,
    );
    int listRequests() => adapter.requests
        .where((r) => r.path == '/api/v1/dashboard/ig/list/')
        .length;
    expect(listRequests(), 1);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(InterestGroupsScreen)),
    );
    final controller = container.read(
      interestGroupMembershipControllerProvider.notifier,
    );
    final first = Completer<void>();
    adapter.holds['GET /api/v1/dashboard/ig/list/'] = first.future;

    // Replies only arrive while frames pump, so don't await the toggles.
    Future<void> change({required bool join}) async {
      var done = false;
      unawaited(
        controller.toggle('g7', join: join).whenComplete(() => done = true),
      );
      for (var i = 0; i < 40 && !done; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(done, isTrue, reason: 'the ${join ? 'join' : 'leave'} finishes');
    }

    server.members7 = 71;
    await change(join: true);
    server.members7 = 70;
    await change(join: false);
    await settle(tester);

    expect(
      listRequests(),
      2,
      reason: "the leave's fetch isn't sent while the join's is unanswered",
    );

    await container.read(tokenStorageProvider).clear(); // signed out
    first.complete();
    await settle(tester);
    await settle(tester);

    expect(listRequests(), 2, reason: "the leave's fetch is dropped");
  });

  testWidgets('below Level 5 the screen says what Level 5 unlocks', (
    tester,
  ) async {
    await pump(tester, level: 'lvl2', joined: 1, inProfile: 1, serverLimit: 3);

    expect(find.textContaining('up to 3 groups'), findsOneWidget);
    expect(find.textContaining('6 from Level 5'), findsOneWidget);
  });

  testWidgets(
    'when the server allows six, a fourth group is joined by a slide',
    (tester) async {
      await pump(
        tester,
        level: 'lvl5',
        joined: 3,
        inProfile: 3,
        serverLimit: 6,
      );

      expect(find.text('YOURS · 3 OF 6'), findsOneWidget);
      expect(find.textContaining('up to 6 groups'), findsOneWidget);
      await join7(tester);

      expect(joinRequests(), 1);
      expect(find.text('Join Group 7'), findsNothing, reason: 'sheet closes');
      expect(find.text('You joined Group 7'), findsOneWidget);
      await dismissToast(tester);
    },
  );

  testWidgets('a change on its way: another join or leave sends nothing', (
    tester,
  ) async {
    await pump(tester, level: 'lvl5', joined: 3, inProfile: 3, serverLimit: 6);
    final answer = Completer<void>();
    adapter.holds['POST /api/v1/dashboard/ig/g7/join/'] = answer.future;

    await join7(tester);
    expect(joinRequests(), 1);
    Navigator.of(tester.element(find.text('Join Group 7'))).pop();
    await settle(tester);
    expect(find.text('Join Group 7'), findsNothing);

    await join7(tester);
    expect(joinRequests(), 1, reason: 'the first join is still on its way');
    expect(find.text('Join Group 7'), findsOneWidget, reason: 'slid back');
    Navigator.of(tester.element(find.text('Join Group 7'))).pop();
    await settle(tester);

    // Leaving another group waits too (the fake server has no leave route,
    // so a request would fail the test).
    final group1 = find.ancestor(
      of: find.text('Group 1'),
      matching: find.byType(MuIgSticker),
    );
    await tester.tap(
      find.descendant(of: group1, matching: find.text('Joined')),
    );
    await settle(tester);
    expect(find.text('Leave Group 1?'), findsNothing, reason: 'not asked');

    answer.complete();
    await settle(tester);
    expect(joinRequests(), 1);
    expect(find.byType(InterestGroupsScreen), findsOneWidget);
    await dismissToast(tester);
  });

  testWidgets(
    'a second sheet for a group joined since says so, with no slide',
    (tester) async {
      await pump(
        tester,
        level: 'lvl5',
        joined: 3,
        inProfile: 3,
        serverLimit: 6,
      );
      final answer = Completer<void>();
      adapter.holds['POST /api/v1/dashboard/ig/g7/join/'] = answer.future;

      await join7(tester);
      Navigator.of(tester.element(find.text('Join Group 7'))).pop();
      await settle(tester);
      final sticker = find.ancestor(
        of: find.text('Group 7'),
        matching: find.byType(MuIgSticker),
      );
      await tester.tap(
        find.descendant(of: sticker, matching: find.text('Join')),
      );
      await settle(tester);
      expect(find.text('Join Group 7'), findsOneWidget, reason: 'second sheet');

      // The first join lands: the server now lists g1…g7, g7 among them.
      server.joined = 7;
      answer.complete();
      await settle(tester);
      expect(joinRequests(), 1);

      expect(find.text("You're in Group 7."), findsOneWidget);
      expect(
        find.byType(MuSlideToConfirm),
        findsNothing,
        reason: 'no slide to join a group already joined',
      );
      expect(joinRequests(), 1);
      await dismissToast(tester);
    },
  );

  testWidgets('a join the server refuses slides back; the sheet stays', (
    tester,
  ) async {
    await pump(
      tester,
      level: 'lvl5',
      joined: 3,
      inProfile: 3,
      serverLimit: 6,
      rejectJoinWith: 'This group is closed for now.',
    );
    await join7(tester);

    expect(joinRequests(), 1);
    expect(find.text('Join Group 7'), findsOneWidget);
    expect(find.text('Slide to join'), findsOneWidget);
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

  group('the app was already open', () {
    int profileRequests() => adapter.requests
        .where((r) => r.method == 'GET' && r.path == _profile)
        .length;

    testWidgets('Level 5 reached since: Join asks again, then joins', (
      tester,
    ) async {
      await pump(tester, level: 'lvl4', joined: 3, serverLimit: 3);
      server.limit = 6;

      await join7(tester);

      expect(joinRequests(), 1);
      expect(find.text('You joined Group 7'), findsOneWidget);
      expect(find.text('YOURS · 3 OF 6'), findsOneWidget);
      await dismissToast(tester);
    });

    testWidgets('a slot freed since: the tap only opens the slide', (
      tester,
    ) async {
      await pump(tester, level: 'lvl4', joined: 3, serverLimit: 3);
      server.limit = 6;
      final sticker = find.ancestor(
        of: find.text('Group 7'),
        matching: find.byType(MuIgSticker),
      );
      await tester.tap(
        find.descendant(of: sticker, matching: find.text('Join')),
      );
      await settle(tester);

      expect(joinRequests(), 0, reason: 'joining still takes the slide');
      expect(find.text('Join Group 7'), findsOneWidget);
      await slide(tester);
      expect(joinRequests(), 1);
      await dismissToast(tester);
    });

    testWidgets('the server starts sending the limit: Level 5 gets six', (
      tester,
    ) async {
      await pump(tester, level: 'lvl5', joined: 3);
      server.limit = 6;

      await join7(tester);

      expect(joinRequests(), 1);
      await dismissToast(tester);
    });

    testWidgets('a group left on the web: Join asks again, then joins', (
      tester,
    ) async {
      await pump(tester, level: 'lvl2', joined: 3, serverLimit: 3);
      server.joined = 2;

      await join7(tester);

      expect(joinRequests(), 1);
      await dismissToast(tester);
    });

    testWidgets('still at the limit: it asks once more, then says why', (
      tester,
    ) async {
      await pump(tester, level: 'lvl2', joined: 3, serverLimit: 3);
      final before = profileRequests();

      await join7(tester);

      expect(profileRequests(), before + 1);
      expect(joinRequests(), 0);
      expect(find.textContaining('Reach Level 5'), findsOneWidget);
      await dismissToast(tester);
    });

    testWidgets('offline at the limit: the reason shows, nothing is sent', (
      tester,
    ) async {
      await pump(tester, level: 'lvl2', joined: 3, serverLimit: 3);
      server.offline = true;

      await join7(tester);

      expect(joinRequests(), 0);
      expect(find.textContaining("You're in 3 of 3 groups."), findsOneWidget);
      expect(find.text('YOURS · 3 OF 3'), findsOneWidget);
      await dismissToast(tester);
    });

    testWidgets('a group joined elsewhere: the refusal updates the count', (
      tester,
    ) async {
      await pump(tester, level: 'lvl2', joined: 2, serverLimit: 3);
      server
        ..joined = 3
        ..rejectJoinWith = 'Cannot join more than 3 interest groups';

      await join7(tester);

      expect(joinRequests(), 1);
      expect(
        find.text('Cannot join more than 3 interest groups'),
        findsOneWidget,
      );
      expect(find.text('YOURS · 3 OF 3'), findsOneWidget);
      await dismissToast(tester);
    });

    testWidgets('offline below the limit: the connection error is shown', (
      tester,
    ) async {
      await pump(tester, level: 'lvl2', joined: 1, serverLimit: 3);
      server.offline = true;

      await join7(tester);

      expect(
        find.text('Could not reach the server. Check your connection.'),
        findsOneWidget,
      );
      expect(find.text('YOURS · 1 OF 3'), findsOneWidget);
      await dismissToast(tester);
    });
  });

  group("a group's own page", () {
    const atThree =
        "You're in 3 of 3 groups. Reach Level 5 to join up to 6, "
        'or leave one to join another.';

    testWidgets('at the limit it says why and Join can still be tried', (
      tester,
    ) async {
      await pump(
        tester,
        level: 'lvl2',
        joined: 3,
        serverLimit: 3,
        detailOf: 'g7',
      );

      expect(find.text(atThree), findsOneWidget);
      await slide(tester);

      expect(joinRequests(), 0);
      expect(find.text(atThree), findsNWidgets(2), reason: 'page and toast');
      await dismissToast(tester);
    });

    testWidgets('Level 5 reached since: Join works there too', (tester) async {
      await pump(
        tester,
        level: 'lvl4',
        joined: 3,
        serverLimit: 3,
        detailOf: 'g7',
      );
      server.limit = 6;

      await tester.drag(find.byType(MuSlideToConfirm), const Offset(600, 0));
      await tester.pump();
      await tester.drag(
        find.byType(MuSlideToConfirm),
        const Offset(600, 0),
        warnIfMissed: false,
      );
      await settle(tester);

      expect(joinRequests(), 1, reason: 'a second slide sends nothing');
      expect(find.text(atThree), findsNothing);
      await dismissToast(tester);
    });
    testWidgets('a raised limit mid-join keeps the slide busy', (tester) async {
      await pump(
        tester,
        level: 'lvl4',
        joined: 3,
        serverLimit: 3,
        detailOf: 'g7',
      );
      server.limit = 6;
      final answer = Completer<void>();
      adapter.holds['POST /api/v1/dashboard/ig/g7/join/'] = answer.future;

      await slide(tester);
      expect(
        find.text(atThree),
        findsNothing,
        reason: 'the refreshed limit took the note away mid-join',
      );
      expect(joinRequests(), 1);
      await tester.drag(
        find.byType(MuSlideToConfirm),
        const Offset(600, 0),
        warnIfMissed: false,
      );
      await settle(tester);
      expect(joinRequests(), 1, reason: 'the join on its way is not resent');

      answer.complete();
      await settle(tester);
      expect(joinRequests(), 1);
      await dismissToast(tester);
    });
  });

  group('the limit message', () {
    test('over the limit it counts how many to leave', () {
      expect(
        igCapMessage(joined: 4, allowance: (limit: 3, moreAtLevel5: true)),
        "You're in 4 groups and your limit is 3. Reach Level 5 to join up "
        'to 6, or leave 2 to join another.',
      );
      expect(
        igCapMessage(joined: 5, allowance: (limit: 3, moreAtLevel5: false)),
        "You're in 5 groups and your limit is 3. Leave 3 to join another.",
      );
    });

    test('an unreadable limit falls back to three', () {
      for (final sent in [null, '6', true]) {
        expect(igAllowance({'max_interest_groups': sent}).limit, 3);
      }
    });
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
