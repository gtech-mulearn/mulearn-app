import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_hub_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/hub_group.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/no_scope_card.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _base = '/api/v1/dashboard/mentor';

/// The page each of the hub's rows opens.
const _rowPaths = {
  'Session requests': '/mentor/requests',
  'Weekly availability': '/mentor/availability',
  'Task requests': '/mentor/tasks',
  'Your applications': '/mentor/applications',
};

/// Plan 4, Task 2 (M1): the mentor hub, laid out like audit 06 "M1 Mentor
/// home": next sessions, requests, profile completion, totals, scopes.
void main() {
  late FakeHttpAdapter adapter;
  late List<Uri> opened;

  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  /// Answers how many tasks the mentor proposed, by status.
  void serveTasks(Map<String, int> counts) =>
      adapter.routes['GET $_base/tasks/'] = (o) {
        final status = o.uri.queryParameters['approval_status'];
        return FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {'general': <String>[]},
          'response': {
            'data': <Object>[],
            'pagination': {
              'count': status == null
                  ? counts.values.fold(0, (a, b) => a + b)
                  : counts[status] ?? 0,
              'totalPages': 1,
              'isNext': false,
            },
          },
        });
      };

  setUp(() {
    opened = [];
    adapter = FakeHttpAdapter({
      'GET $_base/overview/': (_) =>
          FakeResponse(200, loadFixture('dev/mentor_overview')),
      'GET $_base/analytics/personal/': (_) =>
          FakeResponse(200, loadFixture('dev/mentor_analytics')),
      'GET $_base/profile/completion/': (_) =>
          FakeResponse(200, loadFixture('dev/mentor_profile_completion')),
      'GET $_base/session/list/': (_) =>
          FakeResponse(200, loadFixture('dev/mentor_sessions_scheduled')),
      'GET $_base/session/student-requests/': (_) =>
          FakeResponse(200, loadFixture('dev/mentor_student_requests')),
    });
    serveTasks(const {});
  });

  /// How full each scope card's bar is; the first bar is the profile's.
  List<double> activeShares(WidgetTester tester) => [
    for (final bar in tester.widgetList<MuBar>(find.byType(MuBar)).skip(1))
      bar.value,
  ];

  Future<GoRouter> pumpHub(WidgetTester tester, {DateTime? now}) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(
          () => now ?? DateTime.utc(2026, 11, 13, 9),
        ),
        openExternalProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/mentor',
      routes: [
        GoRoute(path: '/mentor', builder: (_, __) => const MentorHubScreen()),
        for (final path in _rowPaths.values)
          GoRoute(path: path, builder: (_, __) => Text('page $path')),
      ],
    );
    addTearDown(router.dispose);
    // Tall enough for the whole hub: a list builds only what is near the view.
    tester.view.physicalSize = const Size(1080, 5400);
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

  Future<void> pullDown(WidgetTester tester) async {
    await tester.fling(
      find.text('Mentor workspace'),
      const Offset(0, 1500),
      1000,
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'the hub shows the next sessions, requests, completion, totals and scopes',
    (tester) async {
      await pumpHub(tester);

      expect(find.text('NEXT UP'), findsOneWidget);
      expect(
        find.text('Office hours: debugging your first Flutter app'),
        findsWidgets,
      );
      expect(find.text('Session requests'), findsOneWidget);
      expect(find.text('None waiting'), findsOneWidget);
      expect(find.text('75%'), findsOneWidget);
      expect(find.text('Missing: LinkedIn'), findsOneWidget);
      expect(find.text('SESSIONS DONE'), findsOneWidget);
      expect(find.text('NO RATINGS YET'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('IG mentor'), 300);
      expect(find.text('Web Development'), findsWidgets);
      expect(find.text('IG mentor'), findsOneWidget);
      expect(find.text('6 of 6 learners active'), findsOneWidget);
      expect(find.text('2 upcoming sessions'), findsOneWidget);
      expect(find.text('3 circles'), findsOneWidget);
    },
  );

  testWidgets('rows are grouped by what they are for, with no empty group', (
    tester,
  ) async {
    await pumpHub(tester);

    expect(
      tester
          .widgetList<MuSectionEyebrow>(find.byType(MuSectionEyebrow))
          .map((e) => e.text),
      ['Next up', 'Sessions', 'Create', 'You', 'Your mentoring', 'Your scopes'],
    );
    expect(
      {
        for (final g in tester.widgetList<HubGroup>(find.byType(HubGroup)))
          g.title: [for (final row in g.rows) row.title],
      },
      {
        'Sessions': ['Session requests', 'Weekly availability'],
        'Create': ['Task requests'],
        'You': ['Your applications'],
      },
    );
  });

  for (final MapEntry(key: row, value: path) in _rowPaths.entries) {
    testWidgets('"$row" opens its page', (tester) async {
      await pumpHub(tester);

      await tester.tap(find.text(row));
      await tester.pumpAndSettle();
      expect(find.text('page $path'), findsOneWidget);
    });
  }

  group('the session requests row', () {
    MuFeedRow row(WidgetTester tester) => tester.widget<MuFeedRow>(
      find.widgetWithText(MuFeedRow, 'Session requests'),
    );
    MuFeedTone tone(WidgetTester tester) =>
        (row(tester).leading as MuFeedIcon).tone;
    final pill = find.descendant(
      of: find.widgetWithText(MuFeedRow, 'Session requests'),
      matching: find.byType(MuPill),
    );
    FakeResponse waiting(int count) => FakeResponse(200, {
      ...loadFixture('dev/mentor_student_requests'),
      'response': {
        'data': <Object>[],
        'pagination': {'count': count, 'totalPages': 1, 'isNext': false},
      },
    });

    // "None waiting" would be a guess: the mentor may have some.
    testWidgets('says nothing about a count that failed', (tester) async {
      adapter.routes['GET $_base/session/student-requests/'] = (_) =>
          const FakeResponse(500, <String, Object>{});
      await pumpHub(tester);

      expect(row(tester).time, isNull);
      expect(row(tester).trailingLabel, isNull);
      expect(find.text('None waiting'), findsNothing);
      expect(tone(tester), MuFeedTone.neutral);
    });

    testWidgets('is quiet when none wait', (tester) async {
      adapter.routes['GET $_base/session/student-requests/'] = (_) =>
          waiting(0);
      await pumpHub(tester);

      expect(row(tester).trailingLabel, 'None waiting');
      expect(tone(tester), MuFeedTone.neutral);
      expect(pill, findsNothing);
    });

    testWidgets('stands out when some wait', (tester) async {
      adapter.routes['GET $_base/session/student-requests/'] = (_) =>
          waiting(1);
      await pumpHub(tester);

      expect(row(tester).trailingLabel, '1 waiting');
      expect(tone(tester), MuFeedTone.pending);
      expect(tester.widget<MuPill>(pill).tone, MuPillTone.warning);
    });
  });

  testWidgets('how many requests wait is on the row, for screen readers too', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final body = loadFixture('dev/mentor_student_requests');
    adapter.routes['GET $_base/session/student-requests/'] = (_) =>
        FakeResponse(200, {
          ...body,
          'response': {
            'data': <Object>[],
            'pagination': {'count': 3, 'totalPages': 3, 'isNext': true},
          },
        });
    await pumpHub(tester);

    expect(find.text('3 waiting'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        'Session requests, Learners asking for time with you, 3 waiting',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  group('the task requests row', () {
    const about = 'Tasks you propose for learners';
    final row = find.widgetWithText(MuFeedRow, 'Task requests');
    String? caption(WidgetTester tester) => tester.widget<MuFeedRow>(row).time;
    String? status(WidgetTester tester) =>
        tester.widget<MuFeedRow>(row).trailingLabel;
    final pill = find.descendant(of: row, matching: find.byType(MuPill));
    FakeResponse failed(_) => const FakeResponse(500, <String, Object>{});

    for (final (counts, below, beside) in [
      (<String, int>{}, about, null),
      ({'approved': 4, 'rejected': 1}, about, null),
      ({'pending': 3, 'approved': 1}, '3 awaiting approval', null),
      // What the mentor has to do goes before what they wait for.
      ({'pending': 3, 'changes_requested': 1}, about, '1 to change'),
      ({'changes_requested': 2}, about, '2 to change'),
    ]) {
      testWidgets('with $counts it says ${beside ?? below}', (tester) async {
        serveTasks(counts);
        await pumpHub(tester);

        expect(caption(tester), below);
        expect(status(tester), beside);
        expect(pill, beside == null ? findsNothing : findsOneWidget);
        final icon = tester.widget<MuFeedRow>(row).leading as MuFeedIcon;
        expect(icon.icon, LucideIcons.clipboardList);
        expect(
          icon.tone,
          beside == null ? MuFeedTone.event : MuFeedTone.pending,
        );
      });
    }

    // Any of the three counts can fail. A mentor who has something to change
    // must not read that all is on its way.
    for (final failing in [null, 'changes_requested', 'pending']) {
      testWidgets('is there without a number when '
          '${failing ?? 'counting all'} fails', (tester) async {
        serveTasks(const {'pending': 3, 'changes_requested': 1});
        final counted = adapter.routes['GET $_base/tasks/']!;
        adapter.routes['GET $_base/tasks/'] = (o) =>
            o.uri.queryParameters['approval_status'] == failing
            ? failed(o)
            : counted(o);
        await pumpHub(tester);

        expect(caption(tester), about);
        expect(status(tester), isNull);
      });
    }

    for (final (failing, counts, beside) in [
      ('tasks', {'changes_requested': 1}, '1 to change'),
      ('overview', <String, int>{}, null),
    ]) {
      testWidgets('stays as it was when loading $failing again fails', (
        tester,
      ) async {
        serveTasks(counts);
        await pumpHub(tester);
        adapter.routes['GET $_base/$failing/'] = failed;
        await pullDown(tester);

        expect(row, findsOneWidget);
        expect(status(tester), beside);
      });
    }

    testWidgets('a mentor without tasks costs one small request', (
      tester,
    ) async {
      await pumpHub(tester);

      expect(
        [
          for (final r in adapter.requests)
            if (r.uri.path == '$_base/tasks/') r.uri.queryParameters,
        ],
        [
          {'pageIndex': '1', 'perPage': '1'},
        ],
      );
    });

    // A Campus or Company Mentor without an interest group can't propose
    // one, but may have some from before.
    for (final (what, counts, there) in [
      ('has none', <String, int>{}, false),
      ('has one already', {'approved': 1}, true),
      ('may have one, as counting failed', null, true),
    ]) {
      testWidgets('for a mentor without an interest group who $what: '
          '${there ? 'shown' : 'not shown'}', (tester) async {
        adapter.routes['GET $_base/overview/'] = (_) => FakeResponse(
          200,
          loadFixture('serializer/mentor_overview_company'),
        );
        if (counts == null) {
          adapter.routes['GET $_base/tasks/'] = failed;
        } else {
          serveTasks(counts);
        }
        await pumpHub(tester);

        expect(row, there ? findsOneWidget : findsNothing);
        expect(find.text('CREATE'), there ? findsOneWidget : findsNothing);
      });
    }

    testWidgets('never flashes up for a mentor who turns out to have none', (
      tester,
    ) async {
      adapter.routes['GET $_base/overview/'] = (_) =>
          FakeResponse(200, loadFixture('serializer/mentor_overview_company'));
      final counted = Completer<void>();
      adapter.holds['GET $_base/tasks/'] = counted.future;
      await pumpHub(tester);

      expect(find.text('YOUR SCOPES'), findsOneWidget);
      expect(row, findsNothing);
      counted.complete();
      await tester.pumpAndSettle();
      expect(row, findsNothing);
    });

    testWidgets('pulling down counts again', (tester) async {
      await pumpHub(tester);
      serveTasks(const {'changes_requested': 1});
      await pullDown(tester);

      expect(status(tester), '1 to change');
    });

    testWidgets('opening the hub again counts again', (tester) async {
      final router = await pumpHub(tester);
      router.go('/mentor/availability');
      await tester.pumpAndSettle();
      serveTasks(const {'changes_requested': 1});
      router.go('/mentor');
      await tester.pumpAndSettle();

      expect(status(tester), '1 to change');
    });
  });

  testWidgets(
    'the next sessions are read latest first, so stale ones never crowd them out',
    (tester) async {
      await pumpHub(tester);

      final q = adapter.requests
          .firstWhere((r) => r.uri.path == '$_base/session/list/')
          .queryParameters;
      expect(q['status'], 'SCHEDULED');
      expect(q['sortBy'], '-starts_at');
    },
  );

  testWidgets('a session that already ended is not "next up"', (tester) async {
    final body = loadFixture('dev/mentor_sessions_scheduled');
    final response = Map<String, dynamic>.of(
      body['response'] as Map<String, dynamic>,
    );
    response['data'] = [
      for (final row in response['data'] as List)
        {
          ...row as Map<String, dynamic>,
          'starts_at': '2026-11-01T10:00:00Z',
          'ends_at': '2026-11-01T11:00:00Z',
        },
    ];
    adapter.routes['GET $_base/session/list/'] = (_) =>
        FakeResponse(200, {...body, 'response': response});
    await pumpHub(tester);

    expect(find.text('No upcoming sessions.'), findsOneWidget);
  });

  // Final review, Minor 8 → Important: SCHEDULED sessions that ended but were
  // never marked complete come first in starts_at order; five of them hid
  // the next real session behind "No upcoming sessions.".
  testWidgets('ended sessions never marked complete do not hide the next one', (
    tester,
  ) async {
    final body = loadFixture('dev/mentor_sessions_scheduled');
    final response = body['response'] as Map<String, dynamic>;
    final template = (response['data'] as List).first as Map<String, dynamic>;
    Map<String, dynamic> row(String id, String title, DateTime start) => {
      ...template,
      'id': id,
      'title': title,
      'starts_at': start.toIso8601String(),
      'ends_at': start.add(const Duration(hours: 1)).toIso8601String(),
    };
    final all = [
      for (var i = 1; i <= 6; i++)
        row('old$i', 'Old session $i', DateTime.utc(2026, 10, i, 10)),
      row('next', 'The real next session', DateTime.utc(2026, 11, 14, 10)),
    ];
    // Serves the list the way session/list/ does: sorted by sortBy, paged.
    adapter.routes['GET $_base/session/list/'] = (o) {
      final q = o.queryParameters;
      final sorted = [...all]
        ..sort(
          (a, b) =>
              (a['starts_at'] as String).compareTo(b['starts_at'] as String),
        );
      final ordered = q['sortBy'] == '-starts_at'
          ? sorted.reversed.toList()
          : sorted;
      final perPage = int.parse('${q['perPage'] ?? 20}');
      final page = int.parse('${q['pageIndex'] ?? 1}');
      final items = ordered.skip((page - 1) * perPage).take(perPage).toList();
      return FakeResponse(200, {
        ...body,
        'response': {
          'data': items,
          'pagination': {
            'count': all.length,
            'totalPages': (all.length / perPage).ceil(),
            'isNext': page * perPage < all.length,
          },
        },
      });
    };
    await pumpHub(tester);

    expect(find.text('No upcoming sessions.'), findsNothing);
    expect(find.text('The real next session'), findsWidgets);
    expect(find.textContaining('Old session'), findsNothing);
  });

  testWidgets('"Finish on web" opens the dashboard profile', (tester) async {
    await pumpHub(tester);

    await tester.tap(find.text('Finish on web'));
    await tester.pump();

    expect(
      opened.single.toString(),
      '${FlavorConfig.instance.dashboardUrl}/dashboard/profile',
    );
  });

  testWidgets(
    'the next session can be joined from the hub when it is about to start',
    (tester) async {
      await pumpHub(tester, now: DateTime.utc(2026, 11, 20, 12, 20));

      expect(find.text('Starts in 10 min'), findsOneWidget);
      await tester.tap(find.text('Join session'));
      await tester.pump();
      expect(opened.single.toString(), startsWith('https://meet.google.com/'));
    },
  );

  // The backend refuses a mentor with no scope (HTTP 400, statusCode 403 in
  // the body) instead of sending an empty list.
  testWidgets('a mentor with no scope is told so', (tester) async {
    adapter.routes['GET $_base/overview/'] = (_) =>
        FakeResponse(400, loadFixture('serializer/mentor_overview_no_scope'));
    await pumpHub(tester);

    await tester.scrollUntilVisible(find.byType(NoScopeCard), 300);
    expect(
      find.text(
        'You need one to create sessions here. Ask an admin to link you, '
        'or apply under Your applications if you haven’t yet.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('No active mentor scopes'), findsNothing);
    expect(
      tester
          .widget<MuButton>(find.widgetWithText(MuButton, 'New session'))
          .onPressed,
      isNull,
    );
  });

  // Only HTTP 400 with 403 in the body means "no scope".
  for (final (what, http, code) in [
    ('a refused token', 403, 1000),
    ('a role or deactivated-account refusal', 403, 403),
    ('any other refused request', 400, 400),
  ]) {
    testWidgets('$what is an error, not a missing scope', (tester) async {
      adapter.routes['GET $_base/overview/'] = (_) => FakeResponse(http, {
        'hasError': true,
        'message': {
          'general': ['The reason'],
        },
        'statusCode': code,
      });
      await pumpHub(tester);

      await tester.scrollUntilVisible(find.text('The reason'), 300);
      expect(find.text('Retry'), findsOneWidget);
      expect(find.byType(NoScopeCard), findsNothing);
    });
  }

  // The backend counts everyone linked to the campus, its lead included.
  testWidgets('a campus scope shows its own people and circles', (
    tester,
  ) async {
    adapter.routes['GET $_base/overview/'] = (_) =>
        FakeResponse(200, loadFixture('serializer/mentor_overview_campus_ig'));
    await pumpHub(tester);

    await tester.scrollUntilVisible(find.text('Campus mentor'), 300);
    expect(find.text('3 of 5 people active'), findsOneWidget);
    expect(activeShares(tester), [3 / 5, 0]);
    // The campus and the interest group have two each.
    expect(find.text('2 circles'), findsNWidgets(2));
  });

  testWidgets('one of each is written in the singular', (tester) async {
    final body = loadFixture('serializer/mentor_overview_campus_ig');
    final scopes = (body['response'] as Map)['scopes'] as List;
    ((scopes.last as Map)['metrics'] as Map<String, dynamic>).addAll({
      'ig_learning_circles': 1,
      'upcoming_sessions': 1,
    });
    adapter.routes['GET $_base/overview/'] = (_) => FakeResponse(200, body);
    await pumpHub(tester);

    await tester.scrollUntilVisible(find.text('IG mentor'), 300);
    expect(find.text('1 circle'), findsOneWidget);
    expect(find.text('1 upcoming session'), findsOneWidget);
  });

  // The backend counts everyone linked to the company, its owner included.
  testWidgets('a company scope shows its people and no circles', (
    tester,
  ) async {
    adapter.routes['GET $_base/overview/'] = (_) =>
        FakeResponse(200, loadFixture('serializer/mentor_overview_company'));
    await pumpHub(tester);

    await tester.scrollUntilVisible(find.text('Company mentor'), 300);
    expect(find.text('1 of 4 people active'), findsOneWidget);
    expect(activeShares(tester), [1 / 4]);
    expect(find.textContaining('circle'), findsNothing);
  });
}
