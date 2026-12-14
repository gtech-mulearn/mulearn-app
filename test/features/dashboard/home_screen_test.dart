import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/discord_connect.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/features/dashboard/presentation/screens/home_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _summaryPath = '/api/v1/dashboard/home/learner/summary/';

/// Home (FEAT-05, L1): the learner summary's week, streak and next meetup,
/// a setup checklist, and readable level names (spec §13).
void main() {
  late FakeHttpAdapter adapter;
  late Map<String, dynamic> summary;
  late List<Uri> opened;

  Map<String, dynamic> withStats({int weekly = 120, int streak = 5}) {
    final body = loadFixture('dev/learner_summary');
    final response = Map<String, dynamic>.of(
      body['response'] as Map<String, dynamic>,
    );
    response['stats'] = {
      ...response['stats'] as Map<String, dynamic>,
      'weekly_karma': weekly,
      'streak_days': streak,
    };
    return {...body, 'response': response};
  }

  setUp(() {
    opened = [];
    summary = withStats();
    adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture('dev/user_info')),
      'GET $_summaryPath': (_) => FakeResponse(200, summary),
      'GET /api/v1/leaderboard/students/': (_) =>
          FakeResponse(200, loadFixture('dev/leaderboard_students')),
      'GET /api/v1/dashboard/events/featured/': (_) =>
          FakeResponse(200, loadFixture('dev/events_featured')),
      'GET /api/v1/dashboard/events/': (_) =>
          FakeResponse(200, loadFixture('dev/events_page1')),
      // The recorded catalog is large enough that Dio decodes it off the
      // test's clock; these are its rows for the user's group.
      'GET /api/v1/dashboard/ig/list/': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': {
          'interestGroup': [
            {
              'id': '22ac542c-c849-428e-a91c-77e6b4c2c1aa',
              'name': 'Ui Ux',
              'category': 'creative',
            },
          ],
        },
      }),
      'GET /api/v1/dashboard/profile/ig-edit/': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': [
          {'id': '22ac542c-c849-428e-a91c-77e6b4c2c1aa', 'name': 'Ui Ux'},
        ],
      }),
      // SYNTHETIC: dev had no Office Hours on record (the empty fixture);
      // fields as `OfficeHoursReadSerializer` sends them.
      'GET /api/v1/dashboard/media-content/office-hours/': (_) =>
          const FakeResponse(200, {
            'hasError': false,
            'statusCode': 200,
            'message': {'general': <String>[]},
            'response': {
              'data': [
                {
                  'id': 'oh1',
                  'title': 'Designing for real users',
                  'date': '2026-11-19',
                  'time': '18:30:00',
                  'interest_groups': ['Ui Ux'],
                },
              ],
              'pagination': {
                'count': 1,
                'totalPages': 1,
                'isNext': false,
                'isPrev': false,
                'nextPage': null,
              },
            },
          }),
      'GET /api/v1/notification/unread-count/': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': {'unread_count': 0},
      }),
    });
  });

  Future<GoRouter> pumpHome(WidgetTester tester) async {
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
        openExternalProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(
          path: '/meetings/:id',
          builder: (_, s) => Text('meeting ${s.pathParameters['id']}'),
        ),
        GoRoute(
          path: '/interest-groups',
          builder: (_, __) => const Text('groups'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 7000);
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
    "campus first, then what's coming up for the learner's group; no top "
    'performers',
    (tester) async {
      await pumpHome(tester);

      expect(find.text('Top performers'), findsNothing);
      expect(
        adapter.requests.where((r) => r.path.contains('leaderboard')),
        isEmpty,
      );

      // A feed row is one rich text: its title, then what and why.
      Finder row(String text) => find.textContaining(text, findRichText: true);
      double y(String text) => tester.getTopLeft(row(text)).dy;
      expect(y('At your campus'), lessThan(y('Coming up')));
      expect(y('Coming up'), lessThan(y('Up next')));

      // The fixture user's college organises the four campus events; three
      // show, soonest first.
      expect(row('Git & GitHub Crash Course'), findsOneWidget);
      expect(
        y('Git & GitHub Crash Course'),
        lessThan(y('Blender Basics: Model Your First Scene')),
      );
      expect(row('Campus Mega Meetup 2026'), findsNothing);

      // Their group (Ui Ux): its event and its Office Hours, then events
      // for its cluster (creative).
      expect(row('UI/UX Portfolio Review Session'), findsOneWidget);
      expect(row('Designing for real users'), findsOneWidget);
      expect(row('Office Hours · Ui Ux'), findsOneWidget);
      expect(row('Comics Workshop: Storyboarding Basics'), findsOneWidget);

      final officeHours = adapter.requests.singleWhere(
        (r) => r.path.endsWith('/office-hours/'),
      );
      expect(officeHours.queryParameters['status'], 'upcoming,ongoing');
      expect(officeHours.queryParameters['sortBy'], 'date');
    },
  );

  testWidgets('Home still shows when the happenings fail', (tester) async {
    adapter.routes['GET /api/v1/dashboard/events/'] = (_) =>
        const FakeResponse(500, null);
    await pumpHome(tester);

    expect(find.text('At your campus'), findsNothing);
    expect(find.text('Coming up'), findsNothing);
    expect(find.text('Up next'), findsOneWidget);
  });

  testWidgets("a mentor's rank says it is the mentor rank", (tester) async {
    adapter.routes['GET /api/v1/dashboard/profile/user-profile/'] = (_) {
      final body = loadFixture('dev/user_profile');
      final response = Map<String, dynamic>.of(
        body['response'] as Map<String, dynamic>,
      );
      response['roles'] = ['Mentor'];
      response['rank'] = 9;
      response['percentile'] = 95.0;
      return FakeResponse(200, {...body, 'response': response});
    };
    await pumpHome(tester);

    expect(find.textContaining('Mentor rank #9'), findsOneWidget);
  });

  testWidgets('levels read "Level 1", never the raw "lvl1"', (tester) async {
    await pumpHome(tester);

    expect(find.textContaining('Level 1'), findsWidgets);
    expect(find.textContaining('lvl1'), findsNothing);
  });

  testWidgets(
    "this week's karma and the streak come from the learner summary",
    (tester) async {
      await pumpHome(tester);

      expect(find.text('+120 this week'), findsOneWidget);
      expect(find.text('5-day streak'), findsOneWidget);
    },
  );

  testWidgets('no streak, no streak line', (tester) async {
    summary = withStats(streak: 0);
    await pumpHome(tester);

    expect(find.textContaining('day streak'), findsNothing);
  });

  testWidgets('the next meetup opens its meeting', (tester) async {
    final meeting =
        (summary['response'] as Map<String, dynamic>)['next_meeting']
            as Map<String, dynamic>;
    await pumpHome(tester);

    expect(find.text('Up next'), findsOneWidget);
    expect(find.text(meeting['title'] as String), findsOneWidget);
    expect(
      find.textContaining(meeting['circle_name'] as String),
      findsOneWidget,
    );

    await tester.tap(find.text(meeting['title'] as String));
    await tester.pumpAndSettle();
    expect(find.text('meeting ${meeting['id']}'), findsOneWidget);
  });

  testWidgets('no upcoming meeting, no Next up card', (tester) async {
    summary = loadFixture('serializer/learner_summary_no_meeting');
    await pumpHome(tester);

    expect(find.text('Up next'), findsNothing);
  });

  testWidgets(
    'setup lists only what is left: Discord here, interest groups already joined',
    (tester) async {
      await pumpHome(
        tester,
      ); // dev/user_info: not in the server; dev/user_profile: 3 groups

      expect(find.text('Get set up'), findsOneWidget);
      expect(find.text('Connect Discord'), findsOneWidget);
      expect(find.text('Join interest groups'), findsNothing);

      await tester.tap(find.text('Connect Discord'));
      await tester.pump();
      expect(opened.single.host, 'discord.com');
    },
  );

  testWidgets('a failed summary offers a retry and keeps the rest of Home', (
    tester,
  ) async {
    adapter.routes['GET $_summaryPath'] = (_) => const FakeResponse(-1, null);
    await pumpHome(tester);

    expect(find.text("Couldn't load your week"), findsOneWidget);
    expect(find.text('TOTAL KARMA'), findsOneWidget);
    expect(
      adapter.requests
          .where((RequestOptions r) => r.uri.path == _summaryPath)
          .length,
      1,
    );
  });
}
