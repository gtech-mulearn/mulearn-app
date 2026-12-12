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
import 'package:mulearn_app/features/admin_interest_groups/presentation/admin_interest_groups_routes.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/providers/admin_interest_groups_providers.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const _list = '/api/v1/dashboard/ig/';
const _detail = '/api/v1/dashboard/ig/get/ig-1/';
const _edit = '/api/v1/dashboard/ig/ig-1/';
const _activate = '/api/v1/dashboard/ig/ig-1/activate/';
const _deactivate = '/api/v1/dashboard/ig/ig-1/deactivate/';

FakeResponse _ok(Object? response, {String? message}) => FakeResponse(200, {
  'hasError': false,
  'statusCode': 200,
  'message': {
    'general': [?message],
  },
  'response': response,
});

/// The Admin workspace's Interest Groups tool: the list (search, paging,
/// retry) and one group's page (edit, activate, deactivate).
void main() {
  late FakeHttpAdapter adapter;

  Map<String, dynamic> row(int i) => {
    'id': 'ig-$i',
    'name': 'Group $i',
    'code': 'G$i',
    'category': 'coder',
    // One paused group near the top.
    'status': i == 2 ? 'inactive' : 'active',
    'members': i * 10,
    'leads': <Object>[],
    'mentors': <Object>[],
  };

  /// [total] groups, served [perPage] at a time; `search` keeps only names
  /// containing it.
  FakeResponse page(RequestOptions o, {int total = 45}) {
    final q = o.uri.queryParameters;
    final pageIndex = int.parse(q['pageIndex'] ?? '1');
    final perPage = int.parse(q['perPage'] ?? '10');
    final search = q['search'];
    final all = [
      for (var i = 1; i <= total; i++) row(i),
    ].where((r) => search == null || '${r['name']}'.contains(search)).toList();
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

  var status = 'active';
  var about = 'Build for the web.';
  Map<String, dynamic> detailJson() => {
    'id': 'ig-1',
    'name': 'Web Development',
    'code': 'WEB',
    'category': 'coder',
    'status': status,
    'members': 1204,
    'about': about,
    'resource': 'https://mulearn.org/web',
    'office_hours': null,
    'leads': [
      {'muid': 'asha@mulearn', 'full_name': 'Asha K'},
    ],
    'mentors': [
      {'muid': 'ravi@mulearn', 'full_name': 'Ravi M'},
    ],
    'prerequisites': 'Curiosity',
    'created_by': 'Admin One',
    'created_at': '2026-01-10T09:00:00Z',
    'updated_by': 'Admin Two',
    'updated_at': '2026-11-13T08:30:00Z',
  };

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(
    WidgetTester tester, {
    String at = RoutePaths.adminInterestGroups,
    Set<AdminTool> tools = const {AdminTool.interestGroups},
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
          (ref) async => WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: tools,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: at,
      routes: [
        ...adminInterestGroupsRoutes(),
        GoRoute(
          path: RoutePaths.adminApprovals,
          builder: (_, __) => const Text('Approvals opened'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  List<Map<String, String>> listQueries() => [
    for (final r in adapter.requests)
      if (r.method == 'GET' && r.uri.path == _list) r.uri.queryParameters,
  ];

  Iterable<RequestOptions> sent(String method, String path) =>
      adapter.requests.where((r) => r.method == method && r.uri.path == path);

  setUp(() {
    status = 'active';
    about = 'Build for the web.';
    adapter = FakeHttpAdapter({
      'GET $_list': page,
      'GET $_detail': (_) => _ok({'interestGroup': detailJson()}),
    });
  });

  group('list', () {
    testWidgets('loads 20 at a time by name, with the total', (tester) async {
      await pump(tester);

      expect(listQueries().single, {
        'pageIndex': '1',
        'perPage': '20',
        'sortBy': 'name',
      });
      expect(find.text('45 interest groups'), findsOneWidget);
      expect(find.text('Group 1'), findsOneWidget);
      expect(find.text('G1 · Coder · 10 members'), findsOneWidget);
      // Only a group that isn't active says its status.
      expect(find.text('Inactive'), findsOneWidget);
    });

    testWidgets('search asks the backend', (tester) async {
      await pump(tester);

      await tester.enterText(find.byType(TextField), 'Group 4');
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);

      expect(listQueries().last['search'], 'Group 4');
      expect(listQueries().last['pageIndex'], '1');
      // "Group 4" and "Group 40" to "Group 45".
      expect(find.text('7 interest groups'), findsOneWidget);
    });

    testWidgets('scrolling to the end loads the next page', (tester) async {
      await pump(tester);

      await tester.scrollUntilVisible(
        find.text('Group 21'),
        400,
        scrollable: find.byType(Scrollable).last,
      );
      await settle(tester);

      expect(find.text('Group 21'), findsOneWidget);
      expect(
        listQueries().map((q) => q['pageIndex']),
        containsAllInOrder(['1', '2']),
      );
      expect(listQueries().last['sortBy'], 'name');
    });

    testWidgets('a failed load offers a retry that loads again', (
      tester,
    ) async {
      var fail = true;
      adapter.routes['GET $_list'] = (o) =>
          fail ? const FakeResponse(-1, null) : page(o);
      await pump(tester);

      expect(find.text('Group 1'), findsNothing);
      expect(find.widgetWithText(MuButton, 'Retry'), findsOneWidget);

      fail = false;
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settle(tester);

      expect(find.text('Group 1'), findsOneWidget);
      expect(listQueries(), hasLength(2));
    });

    testWidgets('a row opens its group', (tester) async {
      await pump(tester);

      await tester.tap(find.text('Group 1'));
      await settle(tester);

      expect(sent('GET', _detail), hasLength(1));
      expect(find.text('Web Development'), findsOneWidget);
    });

    testWidgets('no groups at all says so', (tester) async {
      adapter.routes['GET $_list'] = (o) => page(o, total: 0);
      await pump(tester);

      expect(find.text('No interest groups yet'), findsOneWidget);
    });
  });

  group('one group', () {
    const at = '/admin/interest-groups/ig-1';

    testWidgets('shows its details', (tester) async {
      await pump(tester, at: at);

      expect(find.text('Web Development'), findsOneWidget);
      expect(find.text('WEB · Coder · 1,204 members'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
      expect(find.text('Build for the web.'), findsOneWidget);
      expect(find.text('Asha K'), findsOneWidget);
      expect(find.text('Ravi M'), findsOneWidget);
      expect(find.text('30 min ago by Admin Two'), findsOneWidget);
    });

    testWidgets('its about is Markdown, shown formatted', (tester) async {
      about = '## Goals\n\nBuild for the **web**.';
      await pump(tester, at: at);

      expect(find.text('Goals'), findsOneWidget);
      expect(find.text('Build for the web.'), findsOneWidget);
      expect(find.textContaining('**'), findsNothing);
      expect(find.textContaining('## '), findsNothing);
    });

    testWidgets('deactivating asks first, and Cancel sends nothing', (
      tester,
    ) async {
      adapter.routes['POST $_deactivate'] = (_) => _ok(
        const <String, dynamic>{},
        message: 'Web Development deactivated',
      );
      await pump(tester, at: at);

      await tester.tap(find.widgetWithText(MuButton, 'Deactivate'));
      await settle(tester);

      expect(find.text('Deactivate Web Development?'), findsOneWidget);
      await tester.tap(find.widgetWithText(MuButton, 'Cancel'));
      await settle(tester);

      expect(sent('POST', _deactivate), isEmpty);
    });

    testWidgets('confirming deactivates and the page shows Activate', (
      tester,
    ) async {
      adapter.routes['POST $_deactivate'] = (_) {
        status = 'inactive';
        return _ok(
          const <String, dynamic>{},
          message: 'Web Development deactivated',
        );
      };
      await pump(tester, at: at);

      await tester.tap(find.widgetWithText(MuButton, 'Deactivate'));
      await settle(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Deactivate').last);
      await settle(tester);

      expect(sent('POST', _deactivate), hasLength(1));
      expect(find.text('Web Development deactivated'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Activate'), findsOneWidget);
      expect(sent('GET', _detail), hasLength(2));
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('activating an inactive group needs no confirm', (
      tester,
    ) async {
      status = 'inactive';
      adapter.routes['POST $_activate'] = (_) {
        status = 'active';
        return _ok(
          const <String, dynamic>{},
          message: 'Web Development activated',
        );
      };
      await pump(tester, at: at);

      await tester.tap(find.widgetWithText(MuButton, 'Activate'));
      await settle(tester);

      expect(sent('POST', _activate), hasLength(1));
      expect(find.text('Web Development activated'), findsOneWidget);
      expect(find.widgetWithText(MuButton, 'Deactivate'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('a requested group points to Approvals, with no switch', (
      tester,
    ) async {
      status = 'requested';
      await pump(
        tester,
        at: at,
        tools: {AdminTool.interestGroups, AdminTool.approvals},
      );

      expect(find.widgetWithText(MuButton, 'Activate'), findsNothing);
      expect(find.widgetWithText(MuButton, 'Deactivate'), findsNothing);

      await tester.tap(find.widgetWithText(MuButton, 'Open Approvals'));
      await settle(tester);

      expect(find.text('Approvals opened'), findsOneWidget);
    });

    testWidgets('an IG Lead sees a requested group without the link', (
      tester,
    ) async {
      status = 'requested';
      await pump(tester, at: at);

      expect(find.widgetWithText(MuButton, 'Open Approvals'), findsNothing);
      expect(
        find.text(
          'A company asked for this group. An Admin decides it in Approvals.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('a failed load offers a retry', (tester) async {
      var fail = true;
      adapter.routes['GET $_detail'] = (_) => fail
          ? const FakeResponse(400, {
              'hasError': true,
              'statusCode': 400,
              'message': {
                'general': ['Interest Group Does Not Exist'],
              },
              'response': <String, dynamic>{},
            })
          : _ok({'interestGroup': detailJson()});
      await pump(tester, at: at);

      expect(find.text('Interest Group Does Not Exist'), findsOneWidget);

      fail = false;
      await tester.tap(find.widgetWithText(MuButton, 'Retry'));
      await settle(tester);

      expect(find.text('Web Development'), findsOneWidget);
    });
  });

  group('edit', () {
    const at = '/admin/interest-groups/ig-1';

    Future<void> openSheet(WidgetTester tester) async {
      await pump(tester, at: at);
      await tester.tap(find.byTooltip('Edit details'));
      await settle(tester);
      expect(find.text('Edit Web Development'), findsOneWidget);
    }

    Finder field(String label) => find.widgetWithText(MuTextField, label);

    testWidgets('sends only what changed; a cleared field is null', (
      tester,
    ) async {
      adapter.routes['PUT $_edit'] = (_) =>
          _ok({'interestGroup': detailJson()}, message: 'Updated');
      await openSheet(tester);

      await tester.enterText(field('Office hours (optional)'), ' Sat 10 AM ');
      await tester.enterText(field('About (optional)'), '');
      // Spaces around an unchanged name don't count as a change.
      await tester.enterText(field('Name'), ' Web Development ');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      final put = sent('PUT', _edit).single;
      expect(put.data, {'office_hours': 'Sat 10 AM', 'about': null});
      expect(find.text('Interest group saved'), findsOneWidget);
      expect(find.text('Edit Web Development'), findsNothing);
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('a new category is sent as the backend names it', (
      tester,
    ) async {
      adapter.routes['PUT $_edit'] = (_) =>
          _ok({'interestGroup': detailJson()}, message: 'Updated');
      await openSheet(tester);

      await tester.tap(find.text('Coder').last);
      await settle(tester);
      await tester.tap(find.text('Maker').last);
      await settle(tester);
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _edit).single.data, {'category': 'maker'});
      await tester.pump(const Duration(seconds: 4));
    });

    testWidgets('saving with no change sends nothing', (tester) async {
      await openSheet(tester);

      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _edit), isEmpty);
      expect(find.text('Edit Web Development'), findsNothing);
    });

    testWidgets('a name or code is required', (tester) async {
      await openSheet(tester);

      await tester.enterText(field('Code'), '  ');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(find.text('Add a code.'), findsOneWidget);
      expect(sent('PUT', _edit), isEmpty);
    });

    testWidgets("the server's reason shows under its field", (tester) async {
      adapter.routes['PUT $_edit'] = (_) => const FakeResponse(400, {
        'hasError': true,
        'statusCode': 400,
        'message': {
          'code': ['interest group with this code already exists.'],
        },
        'response': <String, dynamic>{},
      });
      await openSheet(tester);

      await tester.enterText(field('Code'), 'MOB');
      await tester.tap(find.widgetWithText(MuButton, 'Save'));
      await settle(tester);

      expect(sent('PUT', _edit).single.data, {'code': 'MOB'});
      expect(
        find.text('interest group with this code already exists.'),
        findsOneWidget,
      );
      expect(find.text('Edit Web Development'), findsOneWidget);
    });
  });

  test('a page asked for before a reload is dropped when it lands', () async {
    final c = ProviderContainer(
      retry: (_, __) => null,
      overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
    );
    addTearDown(c.dispose);
    final list = adminInterestGroupsControllerProvider('');
    final sub = c.listen(list, (_, __) {});
    addTearDown(sub.close);
    int held() => c.read(list).value!.paged.items.length;
    String asked() => adapter.requests
        .lastWhere((r) => r.method == 'GET' && r.uri.path == _list)
        .uri
        .queryParameters['pageIndex']!;
    int gets() => adapter.requests
        .where((r) => r.method == 'GET' && r.uri.path == _list)
        .length;
    await c.read(list.future);
    final notifier = c.read(list.notifier);
    await notifier.loadMore();
    expect(held(), 40);

    final stale = Completer<void>();
    adapter.holds['GET $_list'] = stale.future;
    final loading = notifier.loadMore();
    await pumpEventQueue();
    expect(asked(), '3');

    final reload = Completer<void>();
    adapter.holds['GET $_list'] = reload.future;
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
