import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/journey_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

void main() {
  late FakeHttpAdapter adapter;

  /// The recorded levels, with level [empty] left with no tasks.
  Map<String, dynamic> levels({int? empty}) {
    final body = loadFixture('dev/get_user_levels');
    if (empty == null) return body;
    return {
      ...body,
      'response': [
        for (final l in body['response'] as List<dynamic>)
          if ((l as Map<String, dynamic>)['name'] == 'lvl$empty')
            {...l, 'tasks': <dynamic>[]}
          else
            l,
      ],
    };
  }

  /// A task as `get-user-levels` sends it.
  Map<String, dynamic> task(int karma, {String? group, bool done = true}) => {
    'task_name': 'Task worth $karma',
    'active': true,
    'completed': done,
    'karma': karma,
    'interest_group': {'id': group, 'name': group},
  };

  Future<void> pumpJourney(
    WidgetTester tester, {
    int? emptyLevel,
    List<String> groups = const ['ig1'],
    int? atLevel,
    List<Map<String, dynamic>> tasks = const [],
    Size size = const Size(1080, 6000),
  }) async {
    final body = levels(empty: emptyLevel);
    final profile = loadFixture('dev/user_profile');
    if (atLevel != null) {
      // The learner is at [atLevel], with [tasks] listed there.
      body['response'] = [
        for (final l in body['response'] as List<dynamic>)
          if ((l as Map<String, dynamic>)['name'] == 'lvl$atLevel')
            {...l, 'tasks': tasks}
          else
            l,
      ];
      profile['response'] = {
        ...profile['response'] as Map<String, dynamic>,
        'level': 'lvl$atLevel',
      };
    }
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/profile/get-user-levels/': (_) =>
          FakeResponse(200, body),
      'GET /api/v1/dashboard/profile/ig-edit/': (_) => FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': [
          for (final id in groups) {'id': id, 'name': id},
        ],
      }),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, profile),
    });
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: JourneyScreen()),
      ),
    );
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets(
    'the recorded lvl1 learner is at Level 1 and has cleared nothing',
    (tester) async {
      await pumpJourney(tester); // dev/user_profile: level lvl1

      expect(find.text("You're here"), findsOneWidget);
      // Nothing cleared: no level announces itself as done.
      expect(find.bySemanticsLabel(RegExp(r'^Level \d, done')), findsNothing);
      // The pill sits in the same row as the level's name.
      final current = find.ancestor(
        of: find.text("You're here"),
        matching: find.byType(Row),
      );
      expect(
        find.descendant(of: current, matching: find.text('Level 1')),
        findsOneWidget,
      );
    },
  );

  testWidgets('no raw level names and no full ring for an empty level', (
    tester,
  ) async {
    await pumpJourney(tester);

    expect(find.textContaining('lvl'), findsNothing);
    expect(find.text('No tasks in this level yet'), findsWidgets);
  });

  testWidgets('pulling down reloads the levels', (tester) async {
    await pumpJourney(tester);
    int loads() => adapter.requests
        .where((r) => r.uri.path.endsWith('/get-user-levels/'))
        .length;
    final before = loads();
    // A phone-sized screen, so a normal pull is far enough.
    tester.view.physicalSize = const Size(1170, 2400);
    await tester.pumpAndSettle();

    await tester.fling(
      find.byType(Scrollable).first,
      const Offset(0, 600),
      1000,
    );
    await tester.pumpAndSettle();

    expect(loads(), greaterThan(before));
  });

  testWidgets('an empty level 6 asks you to join a group', (tester) async {
    await pumpJourney(tester, emptyLevel: 6, groups: const []);

    // The recorded learner's levels 5 to 7 have no tasks.
    expect(find.text('Join an interest group to see tasks'), findsWidgets);
  });

  testWidgets('with groups, it says they have no tasks there yet', (
    tester,
  ) async {
    await pumpJourney(tester, emptyLevel: 6);

    expect(find.text('No tasks for your groups yet'), findsWidgets);
    expect(find.text('Join an interest group to see tasks'), findsNothing);
  });

  // The recorded targets: Level 1 20, 2 200, 3 800, 4 and up 1,600. Leaving a
  // level takes that much karma from its own tasks, not every task in it.
  group('karma to the next level', () {
    MuKarmaMeter meter(WidgetTester tester) =>
        tester.widget(find.byType(MuKarmaMeter));

    testWidgets("is the level's target less what its tasks have earned", (
      tester,
    ) async {
      await pumpJourney(
        tester,
        atLevel: 3,
        tasks: [
          task(300, group: 'Web'),
          task(100, group: 'AI'),
          task(9000, group: 'Web', done: false),
          task(9000, group: 'AI', done: false),
        ],
      );

      expect(find.text('400 to Level 4'), findsOneWidget);
      expect(meter(tester).progress, 0.5);
    });

    testWidgets('at Level 4 counts the best single interest group', (
      tester,
    ) async {
      await pumpJourney(
        tester,
        atLevel: 4,
        tasks: [
          task(700, group: 'Web'),
          task(650, group: 'Web'),
          task(1000, group: 'AI'),
          task(5000, group: 'AI', done: false),
        ],
      );

      expect(find.text('250 to Level 5 in Web'), findsOneWidget);
    });

    testWidgets('at Level 4 with nothing earned, asks for one group', (
      tester,
    ) async {
      await pumpJourney(
        tester,
        atLevel: 4,
        tasks: [task(5000, group: 'AI', done: false)],
      );

      expect(
        find.text('1,600 to Level 5 in one interest group'),
        findsOneWidget,
      );
    });

    testWidgets('is left out from Level 5, where no rule fits the records', (
      tester,
    ) async {
      await pumpJourney(
        tester,
        atLevel: 5,
        tasks: [task(640, group: 'AI', done: false)],
      );

      expect(find.textContaining(' to Level '), findsNothing);
      expect(find.textContaining('karma left'), findsNothing);
      expect(meter(tester).progress, isNull);
    });

    testWidgets('is left out when the target is met but the level has not '
        'moved', (tester) async {
      await pumpJourney(tester, atLevel: 3, tasks: [task(800)]);

      expect(find.textContaining(' to Level '), findsNothing);
      expect(meter(tester).progress, isNull);
    });

    testWidgets('draws its bar, and wraps a long group name on a small phone', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.resetDevicePixelRatio);
      const group = 'Internet of Things and Embedded Robotics';
      await pumpJourney(
        tester,
        size: const Size(960, 2400), // 320 x 800 logical
        atLevel: 4,
        tasks: [task(800, group: group)],
      );

      expect(tester.takeException(), isNull);
      expect(find.text('800 to Level 5 in $group'), findsOneWidget);
      final fill = tester.getSize(
        find.descendant(
          of: find.descendant(
            of: find.byType(MuKarmaMeter),
            matching: find.byType(FractionallySizedBox),
          ),
          matching: find.byType(ColoredBox),
        ),
      );
      final track = tester.getSize(
        find
            .ancestor(
              of: find.descendant(
                of: find.byType(MuKarmaMeter),
                matching: find.byType(FractionallySizedBox),
              ),
              matching: find.byType(Stack),
            )
            .first,
      );
      // Half the target earned: half of a track as wide as the card's text.
      expect(track.width, greaterThan(200));
      expect(fill.height, 8);
      expect(fill.width, closeTo(track.width / 2, 0.5));
    });
  });
}
