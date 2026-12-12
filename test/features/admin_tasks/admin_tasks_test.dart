import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task_filter.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/admin_tasks_routes.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/providers/admin_tasks_providers.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const _base = '/api/v1/dashboard/task';
const _all = '$_base/';
const _active = '$_base/active/';
const _inactive = '$_base/inactive/';
const _task = '$_base/t-1/';
const _igs = '$_base/ig/';
const _types = '$_base/task-types/';
const _levels = '$_base/level/';

FakeResponse _ok(Object? response, {Object? message}) => FakeResponse(200, {
  'hasError': false,
  'statusCode': 200,
  'message': {
    'general': [?message],
  },
  'response': response,
});

/// The Admin workspace's Tasks tool: the list (search, status, source,
/// paging, retry) and one task's page (edit, activate, deactivate).
void main() {
  late FakeHttpAdapter adapter;

  Map<String, dynamic> row(int i) => {
    'id': 't-$i',
    'hashtag': '#task-$i',
    'title': 'Task $i',
    'description': 'Do thing $i',
    'karma': 100 + i,
    'channel': null,
    'type': 'Practice',
    // Task 3 is the one inactive task.
    'active': i != 3,
    'variable_karma': false,
    'usage_count': 1,
    'level': 'Level 2',
    'org': null,
    'ig': i.isEven ? 'Web Development' : null,
    'total_karma_gainers': 4,
  };

  /// 45 tasks (fewer for a status list), served `perPage` at a time;
  /// `search` keeps titles containing it and `task_source` keeps none but
  /// platform ones, which these all are.
  FakeResponse page(RequestOptions o, {int total = 45}) {
    final q = o.uri.queryParameters;
    final pageIndex = int.parse(q['pageIndex'] ?? '1');
    final perPage = int.parse(q['perPage'] ?? '10');
    final search = q['search'];
    final source = q['task_source'];
    final all = [for (var i = 1; i <= total; i++) row(i)]
        .where((r) => search == null || '${r['title']}'.contains(search))
        .where((r) => source == null || source == 'platform')
        .where(
          (r) => switch (o.uri.path) {
            _active => r['active'] == true,
            _inactive => r['active'] == false,
            _ => true,
          },
        )
        .toList();
    final start = (pageIndex - 1) * perPage;
    return _ok({
      'data': all.skip(start).take(perPage).toList(),
      'pagination': {
        'count': all.length,
        'totalPages': (all.length / perPage).ceil(),
        'isNext': start + perPage < all.length,
        'isPrev': pageIndex > 1,
      },
    });
  }

  var active = true;
  var description = 'Push your first commit.';
  Map<String, dynamic> taskJson() => {
    'hashtag': '#intro-to-git',
    'discord_link': 'https://discord.com/channels/1/2',
    'title': 'Intro to Git',
    'description': description,
    'karma': 200,
    'channel': 'channel-1',
    'type': 'type-1',
    'active': active,
    'variable_karma': false,
    'usage_count': 1,
    'level': 'level-2',
    'org': 'org-1',
    'ig': 'ig-1',
    'event': null,
    'updated_by': 'u-1',
    'created_by': 'u-1',
    'bonus_karma': 50,
    'bonus_time': null,
    'event_id': null,
  };

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(
    WidgetTester tester, {
    String at = RoutePaths.adminTasks,
  }) async {
    // A 360 dp wide phone.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
        workspaceAccessProvider.overrideWith(
          (ref) async => const WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: {AdminTool.tasks},
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(initialLocation: at, routes: adminTasksRoutes());
    addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  /// The task-list requests, as `(path, query)`.
  List<(String, Map<String, String>)> listCalls() => [
    for (final r in adapter.requests)
      if (r.method == 'GET' && {_all, _active, _inactive}.contains(r.uri.path))
        (r.uri.path, r.uri.queryParameters),
  ];

  Iterable<RequestOptions> sent(String method, String path) =>
      adapter.requests.where((r) => r.method == method && r.uri.path == path);

  setUp(() {
    active = true;
    description = 'Push your first commit.';
    adapter = FakeHttpAdapter({
      'GET $_all': page,
      'GET $_active': page,
      'GET $_inactive': page,
      'GET $_task': (_) => _ok(taskJson()),
      'GET $_igs': (_) => _ok([
        {'id': 'ig-1', 'name': 'Web Development'},
        {'id': 'ig-2', 'name': 'Mobile Development'},
      ]),
      'GET $_types': (_) => _ok([
        {'id': 'type-1', 'title': 'Practice'},
        {'id': 'type-2', 'title': 'Event'},
      ]),
      'GET $_levels': (_) => _ok([
        {'id': 'level-1', 'name': 'Level 1', 'level_order': 1},
        {'id': 'level-2', 'name': 'Level 2', 'level_order': 2},
      ]),
    });
  });

  group('list', () {
    testWidgets('loads the newest 20 with the total', (tester) async {
      await pump(tester);

      final (path, query) = listCalls().single;
      expect(path, _all);
      expect(query, {
        'pageIndex': '1',
        'perPage': '20',
        'sortBy': '-created_at',
      });
      expect(find.text('45 tasks'), findsOneWidget);
      expect(find.text('Task 2'), findsOneWidget);
      expect(find.text('#task-2 · Web Development · Practice'), findsOneWidget);
      expect(find.text('Inactive · #task-3 · Practice'), findsOneWidget);
    });

    testWidgets('Active and Inactive ask their own lists', (tester) async {
      await pump(tester);

      await tester.tap(find.text('Inactive'));
      await settle(tester);

      final (path, query) = listCalls().last;
      expect(path, _inactive);
      expect(query, {
        'pageIndex': '1',
        'perPage': '20',
        'sortBy': '-created_at',
      });
      expect(find.text('1 task'), findsOneWidget);

      await tester.tap(find.text('Active'));
      await settle(tester);

      expect(listCalls().last.$1, _active);
      expect(find.text('44 tasks'), findsOneWidget);
    });

    testWidgets('a source chip filters; tapping it again clears it', (
      tester,
    ) async {
      await pump(tester);

      await tester.tap(find.text('Company'));
      await settle(tester);

      expect(listCalls().last.$2['task_source'], 'company');
      expect(find.text('No tasks match'), findsOneWidget);

      // The chips scroll sideways on a phone.
      await tester.ensureVisible(find.text('IG mentor'));
      await settle(tester);
      await tester.tap(find.text('IG mentor'));
      await settle(tester);
      expect(listCalls().last.$2['task_source'], 'ig_mentor');

      // Back to every source: the first list again, kept from before.
      await tester.tap(find.text('IG mentor'));
      await settle(tester);
      expect(find.text('No tasks match'), findsNothing);
      expect(find.text('45 tasks'), findsOneWidget);
    });

    testWidgets('search and filters go together', (tester) async {
      await pump(tester);

      await tester.tap(find.text('Platform'));
      await settle(tester);
      await tester.enterText(find.byType(TextField), 'Task 4');
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);

      expect(listCalls().last.$2, {
        'pageIndex': '1',
        'perPage': '20',
        'sortBy': '-created_at',
        'search': 'Task 4',
        'task_source': 'platform',
      });
      // "Task 4" and "Task 40" to "Task 45".
      expect(find.text('7 tasks'), findsOneWidget);
    });

    testWidgets('scrolling to the end loads the next page', (tester) async {
      await pump(tester);

      await tester.scrollUntilVisible(
        find.text('Task 21'),
        400,
        scrollable: find.byType(Scrollable).last,
      );
      await settle(tester);

      expect(find.text('Task 21'), findsOneWidget);
      expect(
        listCalls().map((c) => c.$2['pageIndex']),
        containsAllInOrder(['1', '2']),
      );
    });

    testWidgets('a failed load offers a retry that loads again', (
      tester,
    ) async {
      var fail = true;
      adapter.routes['GET $_all'] = (o) =>
          fail ? const FakeResponse(-1, null) : page(o);
      await pump(tester);

      expect(find.text('Task 1'), findsNothing);

      fail = false;
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settle(tester);

      expect(find.text('Task 1'), findsOneWidget);
      expect(listCalls(), hasLength(2));
    });

    testWidgets('no tasks at all says so', (tester) async {
      adapter.routes['GET $_all'] = (o) => page(o, total: 0);
      await pump(tester);

      expect(find.text('No tasks yet'), findsOneWidget);
    });

    testWidgets('a row opens its task', (tester) async {
      await pump(tester);

      await tester.tap(find.text('Task 1'));
      await settle(tester);

      expect(sent('GET', _task), hasLength(1));
      expect(find.text('Intro to Git'), findsOneWidget);
    });
  });

  group('one task', () {
    const at = '/admin/tasks/t-1';

    testWidgets('shows its details, with names for its IG, type and level', (
      tester,
    ) async {
      await pump(tester, at: at);

      expect(find.text('#intro-to-git'), findsOneWidget);
      expect(find.text('Intro to Git'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
      expect(find.text('200 karma'), findsOneWidget);
      expect(find.text('Push your first commit.'), findsOneWidget);
      expect(find.text('Web Development'), findsOneWidget);
      expect(find.text('Practice'), findsOneWidget);
      expect(find.text('Level 2'), findsOneWidget);
    });

    testWidgets('its description is Markdown, shown formatted', (tester) async {
      description = 'Push your **first** commit.\n\n- Clone\n- Commit';
      await pump(tester, at: at);

      expect(find.text('Push your first commit.'), findsOneWidget);
      expect(find.text('Clone'), findsOneWidget);
      expect(find.textContaining('**'), findsNothing);
      expect(find.textContaining('- Clone'), findsNothing);
    });

    testWidgets('deactivating asks first, and Cancel sends nothing', (
      tester,
    ) async {
      await pump(tester, at: at);

      await tester.tap(find.widgetWithText(MuButton, 'Deactivate'));
      await settle(tester);

      expect(find.text('Deactivate this task?'), findsOneWidget);
      await tester.tap(find.widgetWithText(MuButton, 'Cancel'));
      await settle(tester);

      expect(sent('PUT', _task), isEmpty);
    });

    testWidgets('confirming sends only active: false', (tester) async {
      adapter.routes['PUT $_task'] = (_) {
        active = false;
        return _ok(const <String, dynamic>{}, message: taskJson());
      };
      await pump(tester, at: at);

      await tester.tap(find.widgetWithText(MuButton, 'Deactivate'));
      await settle(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Deactivate').last);
      await settle(tester);

      expect(sent('PUT', _task).single.data, {'active': false});
      expect(find.text('Task deactivated'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Activate'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('activating says what it does, then sends active: true', (
      tester,
    ) async {
      active = false;
      adapter.routes['PUT $_task'] = (_) {
        active = true;
        return _ok(const <String, dynamic>{}, message: taskJson());
      };
      await pump(tester, at: at);

      await tester.tap(find.widgetWithText(MuButton, 'Activate'));
      await settle(tester);
      expect(find.text('Activate this task?'), findsOneWidget);
      await tester.tap(find.widgetWithText(MuButton, 'Activate').last);
      await settle(tester);

      expect(sent('PUT', _task).single.data, {'active': true});
      expect(find.text('Task activated'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('a missing task says so', (tester) async {
      adapter.routes['GET $_task'] = (_) => const FakeResponse(404, {
        'hasError': true,
        'statusCode': 404,
        'message': {
          'general': ['Task not found.'],
        },
        'response': <String, dynamic>{},
      });
      await pump(tester, at: at);

      expect(find.text('Task not found'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Retry'), findsNothing);
    });

    testWidgets('a failed load offers a retry', (tester) async {
      var fail = true;
      adapter.routes['GET $_types'] = (_) => fail
          ? const FakeResponse(-1, null)
          : _ok([
              {'id': 'type-1', 'title': 'Practice'},
            ]);
      await pump(tester, at: at);

      expect(find.text('Intro to Git'), findsNothing);

      fail = false;
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settle(tester);

      expect(find.text('Intro to Git'), findsOneWidget);
    });
  });

  group('edit', () {
    const at = '/admin/tasks/t-1';

    Future<void> openSheet(WidgetTester tester) async {
      await pump(tester, at: at);
      await tester.tap(find.byTooltip('Edit task'));
      await settle(tester);
      expect(find.text('Edit task'), findsOneWidget);
    }

    Finder field(String label) => find.widgetWithText(MuTextField, label);

    // The backend answers a save with the saved task as its message.
    void acceptPut() =>
        adapter.routes['PUT $_task'] = (_) =>
            _ok(const <String, dynamic>{}, message: taskJson());

    Future<void> pick(WidgetTester tester, String field, String option) async {
      await tester.ensureVisible(find.text(field).last);
      await settle(tester);
      await tester.tap(find.text(field).last);
      await settle(tester);
      await tester.tap(find.text(option).last);
      await settle(tester);
    }

    testWidgets('a new karma is all that is sent', (tester) async {
      acceptPut();
      await openSheet(tester);

      await tester.enterText(field('Karma'), '300');
      // Spaces around an unchanged title don't count as a change.
      await tester.enterText(field('Title'), ' Intro to Git ');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _task).single.data, {'karma': 300});
      expect(find.text('Task saved'), findsOneWidget);
      expect(find.text('Edit task'), findsNothing);
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('no interest group is sent as null', (tester) async {
      acceptPut();
      await openSheet(tester);

      await pick(tester, 'Web Development', 'No interest group');
      await pick(tester, 'Level 2', 'Level 1');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _task).single.data, {'ig': null, 'level': 'level-1'});
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('a cleared description is sent as null', (tester) async {
      acceptPut();
      await openSheet(tester);

      await tester.enterText(field('Description (optional)'), ' ');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _task).single.data, {'description': null});
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('saving with no change sends nothing', (tester) async {
      await openSheet(tester);

      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _task), isEmpty);
      expect(find.text('Edit task'), findsNothing);
    });

    testWidgets('a new hashtag starts with # and karma stays in range', (
      tester,
    ) async {
      await openSheet(tester);

      await tester.enterText(field('Hashtag'), 'intro-to-git');
      await tester.enterText(field('Karma'), '5');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(find.text('Start the hashtag with #.'), findsOneWidget);
      expect(find.text('Use 10 to 9,999.'), findsOneWidget);
      expect(sent('PUT', _task), isEmpty);
    });

    testWidgets("the server's reason shows under its field", (tester) async {
      adapter.routes['PUT $_task'] = (_) => const FakeResponse(400, {
        'hasError': true,
        'statusCode': 400,
        'message': {
          'hashtag': ['Ensure this field has no more than 75 characters.'],
        },
        'response': <String, dynamic>{},
      });
      await openSheet(tester);

      await tester.enterText(field('Hashtag'), '#git');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _task).single.data, {'hashtag': '#git'});
      expect(
        find.text('Ensure this field has no more than 75 characters.'),
        findsOneWidget,
      );
      expect(find.text('Edit task'), findsOneWidget);
    });
  });

  test('a page asked for before a reload is dropped when it lands', () async {
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(c.dispose);
    final list = adminTasksControllerProvider(const AdminTaskFilter());
    final sub = c.listen(list, (_, __) {});
    addTearDown(sub.close);
    int held() => c.read(list).value!.paged.items.length;
    String asked() => adapter.requests
        .lastWhere((r) => r.method == 'GET' && r.uri.path == _all)
        .uri
        .queryParameters['pageIndex']!;
    int gets() => adapter.requests
        .where((r) => r.method == 'GET' && r.uri.path == _all)
        .length;
    await c.read(list.future);
    final notifier = c.read(list.notifier);
    await notifier.loadMore();
    expect(held(), 40);

    final stale = Completer<void>();
    adapter.holds['GET $_all'] = stale.future;
    final loading = notifier.loadMore();
    await pumpEventQueue();
    expect(asked(), '3');

    final reload = Completer<void>();
    adapter.holds['GET $_all'] = reload.future;
    c.invalidate(list);
    final fresh = c.read(list.future);
    await pumpEventQueue();
    final before = gets();
    // No page while page 1 reloads.
    await notifier.loadMore();
    expect(gets(), before);

    reload.complete();
    await fresh;
    stale.complete();
    await loading;
    // Page 3 was asked for from the list before the reload; on the fresh
    // one it would leave a gap.
    expect(held(), 20);
    expect(c.read(list).value!.paged.isLoadingMore, isFalse);

    await notifier.loadMore();
    expect(asked(), '2');
    expect(held(), 40);
  });
}
