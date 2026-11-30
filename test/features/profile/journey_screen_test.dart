import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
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

  Future<void> pumpJourney(
    WidgetTester tester, {
    int? emptyLevel,
    List<String> groups = const ['ig1'],
  }) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/profile/get-user-levels/': (_) =>
          FakeResponse(200, levels(empty: emptyLevel)),
      'GET /api/v1/dashboard/profile/ig-edit/': (_) => FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': [
          for (final id in groups) {'id': id, 'name': id},
        ],
      }),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
    });
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    tester.view.physicalSize = const Size(1080, 6000);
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
}
