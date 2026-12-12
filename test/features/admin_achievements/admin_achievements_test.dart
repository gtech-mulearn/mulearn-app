import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/admin_achievements_routes.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/widgets/award_achievement_form.dart';

import '../../support/fake_http_adapter.dart';

const _catalogue = '/api/v1/dashboard/achievement/list/';
const _award = '/api/v1/dashboard/achievement/manual-issue/';
const _revoke = '/api/v1/dashboard/achievement/revoke/';
const _log = '/api/v1/dashboard/achievement/issued-log/';

/// Achievements (Admin workspace): the catalogue, awarding by hand, the
/// issued log and revoking with a reason.
void main() {
  late FakeHttpAdapter adapter;

  /// An `AchievementSerializer` row.
  Map<String, dynamic> achievement(
    String id,
    String name, {
    bool hasVc = false,
    List<String> tags = const [],
  }) => {
    'id': id,
    'icon_url': null,
    'has_achievement': false,
    'name': name,
    'description': '$name for learners',
    'icon': '',
    'has_vc': hasVc,
    'tags': tags,
    'type': 'Badge',
    'template_id': null,
    'updated_at': '2026-11-07T14:54:55Z',
    'created_at': '2026-11-07T14:54:55Z',
    'level_id': null,
    'updated_by': 'admin-1',
    'created_by': 'admin-1',
  };

  /// An issued-log row.
  Map<String, dynamic> logRow(int i, String achievementName) => {
    'id': 'log-$i',
    'muid': 'learner$i@mulearn',
    'user_name': 'Learner $i',
    'achievement_name': achievementName,
    'is_issued': true,
    'created_at': '2026-11-13T08:30:00+00:00',
    'issued_by': 'Admin One',
  };

  Map<String, dynamic> ok(Object? response, [String? message]) => {
    'hasError': false,
    'statusCode': 200,
    'message': {
      'general': [?message],
    },
    'response': response ?? <String, dynamic>{},
  };

  FakeResponse catalogueOf(RequestOptions o) => FakeResponse(
    200,
    ok([
      achievement(
        'ach-6',
        'Level 6 Badge',
        hasVc: true,
        tags: ['Level 6 skill'],
      ),
      achievement('ach-s', 'Campus Starter', tags: ['starter']),
    ]),
  );

  FakeResponse logOf(RequestOptions o) => FakeResponse(
    200,
    ok({
      'data': [logRow(1, 'Level 6 Badge')],
      'pagination': {
        'count': 1,
        'totalPages': 1,
        'isNext': false,
        'isPrev': false,
        'nextPage': null,
      },
    }),
  );

  List<RequestOptions> sent(String method, String path) => [
    for (final r in adapter.requests)
      if (r.method == method && r.uri.path == path) r,
  ];

  Map<String, dynamic> bodyOf(String method, String path) {
    final r = sent(method, path).last;
    return (r.data is String ? jsonDecode(r.data as String) : r.data)
        as Map<String, dynamic>;
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester) async {
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
        workspaceAccessProvider.overrideWith(
          (ref) async => const WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: {AdminTool.achievements},
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: RoutePaths.adminAchievements,
      routes: adminAchievementsRoutes(),
    );
    addTearDown(router.dispose);
    // A phone.
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  Future<void> tapButton(WidgetTester tester, String label) async {
    await tester.tap(find.widgetWithText(MuButton, label).last);
    await settle(tester);
  }

  Future<void> openIssued(WidgetTester tester) async {
    await tester.tap(find.text('Issued'));
    await settle(tester);
  }

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_catalogue': catalogueOf,
      'GET $_log': logOf,
    });
  });

  testWidgets('the catalogue lists every achievement by name and filters '
      'as you type', (tester) async {
    await pump(tester);

    expect(find.text('2 achievements'), findsOneWidget);
    final starter = tester.getTopLeft(find.text('Campus Starter')).dy;
    final level6 = tester.getTopLeft(find.text('Level 6 Badge')).dy;
    expect(starter, lessThan(level6));
    expect(find.text('Badge · Verifiable credential'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'level 6');
    await settle(tester);

    expect(find.text('Level 6 Badge'), findsOneWidget);
    expect(find.text('Campus Starter'), findsNothing);
    // Filtered on the phone: the backend sends the whole catalogue once.
    expect(sent('GET', _catalogue), hasLength(1));
  });

  testWidgets('awarding from an achievement sends the muid and its id, then '
      'shows the log', (tester) async {
    adapter.routes['POST $_award'] = (_) => FakeResponse(
      200,
      ok(null, "Achievement 'Level 6 Badge' issued to user"),
    );
    await pump(tester);

    await tester.tap(find.text('Level 6 Badge'));
    await settle(tester);
    expect(find.text('Level 6 Badge for learners'), findsOneWidget);
    await tapButton(tester, 'Award to a member');
    await tester.enterText(find.byType(TextField).last, 'learner2@mulearn');
    await tapButton(tester, 'Award achievement');

    expect(bodyOf('POST', _award), {
      'muid': 'learner2@mulearn',
      'achievement_id': 'ach-6',
    });
    expect(find.text('Achievement awarded'), findsOneWidget);
    expect(sent('GET', _log), hasLength(1));
    expect(find.text('Learner 1 · 30 min ago'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('the award form needs a muid and an achievement', (tester) async {
    await pump(tester);

    await tester.tap(find.byTooltip('Award an achievement'));
    await settle(tester);
    await tapButton(tester, 'Award achievement');

    expect(find.text("Enter the member's muid."), findsOneWidget);
    expect(find.text('Pick the achievement.'), findsOneWidget);
    expect(sent('POST', _award), isEmpty);
  });

  testWidgets('a refused award says why', (tester) async {
    adapter.routes['POST $_award'] = (_) => const FakeResponse(400, {
      'hasError': true,
      'statusCode': 400,
      'message': {
        'general': ['User not found'],
      },
      'response': <String, dynamic>{},
    });
    await pump(tester);

    await tester.tap(find.text('Campus Starter'));
    await settle(tester);
    await tapButton(tester, 'Award to a member');
    await tester.enterText(find.byType(TextField).last, 'nobody@mulearn');
    await tapButton(tester, 'Award achievement');

    expect(find.text('User not found'), findsOneWidget);
    expect(find.text('Award an achievement'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('the issued log asks for the newest first, with no search', (
    tester,
  ) async {
    await pump(tester);
    await openIssued(tester);

    expect(sent('GET', _log).single.uri.queryParameters, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-created_at',
    });
    expect(find.byType(MuSearchField), findsNothing);
    expect(find.text('1 issued'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Level 6 Badge, Learner 1 · 30 min ago'),
      findsOneWidget,
    );
  });

  testWidgets('revoking needs a reason, asks first, then sends the muid, '
      'the id and the reason', (tester) async {
    adapter.routes['POST $_revoke'] = (_) =>
        FakeResponse(200, ok(null, 'Achievement revoked successfully'));
    await pump(tester);
    await openIssued(tester);

    await tester.tap(find.text('Level 6 Badge'));
    await settle(tester);
    expect(find.text('learner1@mulearn'), findsOneWidget);
    await tapButton(tester, 'Revoke achievement');
    await tapButton(tester, 'Revoke achievement');

    expect(find.text('Say why you are revoking it.'), findsOneWidget);
    expect(sent('POST', _revoke), isEmpty);

    await tester.enterText(find.byType(TextField).last, 'Awarded by mistake');
    await tapButton(tester, 'Revoke achievement');
    expect(find.text('Revoke Level 6 Badge?'), findsOneWidget);
    await tapButton(tester, 'Cancel');
    expect(sent('POST', _revoke), isEmpty);

    await tester.tap(find.text('Level 6 Badge'));
    await settle(tester);
    await tapButton(tester, 'Revoke achievement');
    await tester.enterText(find.byType(TextField).last, 'Awarded by mistake');
    await tapButton(tester, 'Revoke achievement');
    await tapButton(tester, 'Revoke');

    expect(bodyOf('POST', _revoke), {
      'muid': 'learner1@mulearn',
      'achievement_id': 'ach-6',
      'reason': 'Awarded by mistake',
    });
    expect(find.text('Achievement revoked'), findsOneWidget);
    expect(sent('GET', _log), hasLength(2));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a failed load offers retry', (tester) async {
    adapter.routes['GET $_catalogue'] = (_) => const FakeResponse(-1, null);
    await pump(tester);

    expect(find.text('Retry'), findsOneWidget);

    adapter.routes['GET $_catalogue'] = catalogueOf;
    await tester.tap(find.text('Retry'));
    await settle(tester);

    expect(find.text('Level 6 Badge'), findsOneWidget);
  });

  testWidgets('the award form retries a catalogue that failed to load', (
    tester,
  ) async {
    adapter.routes['GET $_catalogue'] = (_) => const FakeResponse(-1, null);
    await pump(tester);
    await tester.tap(find.byTooltip('Award an achievement'));
    await settle(tester);
    expect(find.text("Achievements couldn't load."), findsOneWidget);

    adapter.routes['GET $_catalogue'] = catalogueOf;
    await tester.tap(
      find.descendant(
        of: find.byType(AwardAchievementForm),
        matching: find.text('Retry'),
      ),
    );
    await settle(tester);

    expect(find.text("Achievements couldn't load."), findsNothing);
    expect(sent('GET', _catalogue), hasLength(2));
  });

  testWidgets('a failed log load offers retry', (tester) async {
    adapter.routes['GET $_log'] = (_) => const FakeResponse(-1, null);
    await pump(tester);
    await openIssued(tester);

    expect(find.text('Retry'), findsOneWidget);

    adapter.routes['GET $_log'] = logOf;
    await tester.tap(find.text('Retry'));
    await settle(tester);

    expect(find.text('Learner 1 · 30 min ago'), findsOneWidget);
  });
}
