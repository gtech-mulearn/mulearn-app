import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/app/journey_task_route.dart';
import 'package:mulearn_app/core/design_system/feedback/mu_loading.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/features/profile/presentation/screens/journey_screen.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/level_task_sheet.dart';
import 'package:mulearn_app/features/tasks/domain/entities/task_catalog_item.dart';
import 'package:mulearn_app/features/tasks/presentation/providers/tasks_controller.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// "Pick any task and start": a task in a level opens its page, found in the
/// task catalogue by hashtag (the levels list carries no task id). A task the
/// catalogue doesn't list, or one already done, opens a read-only sheet from
/// the level's own data (#249).
void main() {
  late List<Uri> opened;

  const catalogue = [
    TaskCatalogItem(
      id: 't1',
      title: 'Introduce yourself',
      karma: 100,
      completed: false,
      category: TaskCategory.startJourney,
      hashtag: '#my-intro',
    ),
  ];

  Future<void> pump(
    WidgetTester tester, {
    Future<List<TaskCatalogItem>> Function()? loadCatalogue,
  }) async {
    Map<String, dynamic> task(
      String name,
      String hashtag, {
      bool completed = false,
    }) => {
      'task_name': name,
      'active': true,
      'completed': completed,
      'karma': 100,
      'hashtag': hashtag,
    };
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/profile/get-user-levels/': (_) =>
          const FakeResponse(200, <String, dynamic>{}),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
    });
    adapter.routes['GET /api/v1/dashboard/profile/get-user-levels/'] = (_) =>
        FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {'general': <String>[]},
          'response': [
            {
              'name': 'lvl1',
              'karma': 200,
              'tasks': [
                task('Introduce yourself', '#MY-INTRO'),
                task('Unlisted task', '#not-in-catalogue'),
                {
                  ...task('Finished task', '#done-one', completed: true),
                  'task_description': 'Post a **screenshot** of your work.',
                  'interest_group': {'id': 'ig1', 'name': 'Web Development'},
                  'submission_channel': {
                    'id': 'c1',
                    'name': 'web-dev',
                    'discord_id': '1234',
                  },
                },
              ],
            },
          ],
        });
    opened = [];
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        openExternalProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
        tasksControllerProvider.overrideWith(
          (_) => loadCatalogue?.call() ?? Future.value(catalogue),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) =>
              const JourneyScreen(taskRouteFor: journeyTaskRoute),
        ),
        GoRoute(
          path: '/tasks/:id',
          builder: (_, s) => Text('task page ${s.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1170, 4000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
    await tester.tap(find.text('Level 1').last);
    await tester.pumpAndSettle();
  }

  testWidgets("a level's tasks scroll to the sheet's edge, uncut", (
    tester,
  ) async {
    await pump(tester);

    final list = find.ancestor(
      of: find.text('Unlisted task'),
      matching: find.byType(ListView),
    );
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    expect(tester.getBottomLeft(list.first).dy, screen.height);
  });

  testWidgets('a task in the catalogue opens its page', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Introduce yourself'));
    await tester.pumpAndSettle();

    expect(find.text('task page t1'), findsOneWidget);
  });

  testWidgets('a listed task tapped while the catalogue loads waits for it', (
    tester,
  ) async {
    final loading = Completer<List<TaskCatalogItem>>();
    await pump(tester, loadCatalogue: () => loading.future);

    await tester.tap(find.text('Introduce yourself'));
    await tester.pump();
    expect(find.byType(MuDotsLoader), findsOneWidget);
    expect(find.byType(LevelTaskSheet), findsNothing);

    loading.complete(catalogue);
    await tester.pumpAndSettle();
    expect(find.text('task page t1'), findsOneWidget);
    expect(find.byType(LevelTaskSheet), findsNothing);
  });

  testWidgets('a second tap while the catalogue loads is ignored', (
    tester,
  ) async {
    final loading = Completer<List<TaskCatalogItem>>();
    await pump(tester, loadCatalogue: () => loading.future);

    await tester.tap(find.text('Introduce yourself'));
    await tester.pump();
    await tester.tap(find.text('Unlisted task'));
    await tester.pump();
    expect(find.byType(MuDotsLoader), findsOneWidget);

    loading.complete(catalogue);
    await tester.pumpAndSettle();
    expect(find.text('task page t1'), findsOneWidget);
    expect(find.byType(LevelTaskSheet), findsNothing);
    // Back goes to Journey, not to another task page.
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();
    expect(find.textContaining('task page'), findsNothing);
    expect(find.byType(JourneyScreen), findsOneWidget);
  });

  for (final name in ['Introduce yourself', 'Unlisted task']) {
    testWidgets('closing the sheet while "$name" loads opens nothing', (
      tester,
    ) async {
      final loading = Completer<List<TaskCatalogItem>>();
      await pump(tester, loadCatalogue: () => loading.future);

      await tester.tap(find.text(name));
      await tester.pump();
      // Closed with the lookup still running, its closing animation too.
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pump();
      loading.complete(catalogue);
      await tester.pumpAndSettle();

      expect(find.textContaining('task page'), findsNothing);
      expect(find.byType(LevelTaskSheet), findsNothing);
      expect(find.text(name), findsNothing);
      expect(find.byType(JourneyScreen), findsOneWidget);
    });
  }

  testWidgets('a failed first load is tried again before the sheet', (
    tester,
  ) async {
    var loads = 0;
    await pump(
      tester,
      loadCatalogue: () async {
        loads++;
        if (loads == 1) {
          throw const ApiException(
            message: 'offline',
            kind: ApiErrorKind.network,
          );
        }
        return catalogue;
      },
    );

    await tester.tap(find.text('Introduce yourself'));
    await tester.pumpAndSettle();

    expect(loads, 2);
    expect(find.text('task page t1'), findsOneWidget);
  });

  testWidgets('a refused load is not tried again: the sheet opens', (
    tester,
  ) async {
    var loads = 0;
    await pump(
      tester,
      loadCatalogue: () async {
        loads++;
        throw const ApiException(message: 'Slow down', statusCode: 429);
      },
    );

    await tester.tap(find.text('Introduce yourself'));
    await tester.pumpAndSettle();

    expect(loads, 1);
    expect(find.byType(LevelTaskSheet), findsOneWidget);
  });

  testWidgets('a sheet closed before the retry asks nothing more', (
    tester,
  ) async {
    var loads = 0;
    final first = Completer<List<TaskCatalogItem>>();
    await pump(
      tester,
      loadCatalogue: () {
        loads++;
        return loads == 1 ? first.future : Future.value(catalogue);
      },
    );

    await tester.tap(find.text('Introduce yourself'));
    await tester.pump();
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pump();
    first.completeError(
      const ApiException(message: 'offline', kind: ApiErrorKind.network),
    );
    await tester.pumpAndSettle();

    expect(loads, 1);
    expect(find.textContaining('task page'), findsNothing);
    expect(find.byType(LevelTaskSheet), findsNothing);
  });

  testWidgets('every task shows it opens', (tester) async {
    await pump(tester);

    for (final name in [
      'Introduce yourself',
      'Unlisted task',
      'Finished task',
    ]) {
      final row = find.ancestor(
        of: find.text(name),
        matching: find.byType(Row),
      );
      expect(
        find.descendant(
          of: row,
          matching: find.byIcon(LucideIcons.chevronRight),
        ),
        findsOneWidget,
        reason: name,
      );
    }
  });

  testWidgets('one that is not listed there opens its own sheet', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.text('Unlisted task'));
    await tester.pumpAndSettle();

    expect(find.textContaining('task page'), findsNothing);
    expect(find.byType(LevelTaskSheet), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('#not-in-catalogue'), findsOneWidget);
    // Nowhere to post it: no Discord button.
    expect(find.text('Open Discord'), findsNothing);

    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.tap(find.byTooltip('Copy hashtag'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(copied, ['#not-in-catalogue']);
    expect(find.text('Copied #not-in-catalogue'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });

  testWidgets('a completed one opens, with its brief and its channel', (
    tester,
  ) async {
    await pump(tester);

    await tester.tap(find.text('Finished task'));
    await tester.pumpAndSettle();

    final sheet = find.byType(LevelTaskSheet);
    expect(sheet, findsOneWidget);
    Finder inSheet(Finder f) => find.descendant(of: sheet, matching: f);
    expect(inSheet(find.text('Done')), findsOneWidget);
    expect(inSheet(find.text('+100 karma')), findsOneWidget);
    expect(inSheet(find.text('Web Development')), findsOneWidget);
    expect(
      inSheet(find.textContaining('screenshot', findRichText: true)),
      findsOneWidget,
    );

    await tester.tap(find.text('Open Discord'));
    await tester.pump();
    expect(opened, [
      Uri.parse('https://discord.com/channels/771670169691881483/1234'),
    ]);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
