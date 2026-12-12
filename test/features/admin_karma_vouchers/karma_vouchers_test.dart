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
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/admin_karma_vouchers_routes.dart';

import '../../support/fake_http_adapter.dart';

const _list = '/api/v1/dashboard/karma-voucher/';
const _create = '/api/v1/dashboard/karma-voucher/create/';
const _update = '/api/v1/dashboard/karma-voucher/update/voucher-1/';
const _delete = '/api/v1/dashboard/karma-voucher/delete/voucher-1/';

/// Karma vouchers (Admin workspace): the list, issuing with the backend's
/// field errors, editing and deleting unclaimed vouchers only.
void main() {
  late FakeHttpAdapter adapter;

  /// A `VoucherLogSerializer` row.
  Map<String, dynamic> voucher(int i, {bool claimed = false, int? karma}) => {
    'id': 'voucher-$i',
    'code': 'KV-000$i',
    'user': 'Learner $i',
    'task': 'Build a to-do app',
    'hashtag': '#cl-react-todo',
    'karma': karma ?? 100 + i,
    'month': 'March',
    'week': 'W2',
    'claimed': claimed,
    'description': null,
    'event': null,
    'created_by': 'Admin One',
    'updated_by': 'Admin One',
    'created_at': '2026-03-09T09:00:00Z',
    'updated_at': '2026-03-09T09:00:00Z',
    'muid': 'learner$i@mulearn',
  };

  Map<String, dynamic> ok(Object? response, [String? message]) => {
    'hasError': false,
    'statusCode': 200,
    'message': {
      'general': [?message],
    },
    'response': response ?? <String, dynamic>{},
  };

  Map<String, dynamic> refused(Map<String, Object> message) => {
    'hasError': true,
    'statusCode': 400,
    'message': {'general': <String>[], ...message},
    'response': <String, dynamic>{},
  };

  FakeResponse listOf(RequestOptions o) {
    final rows = [voucher(1), voucher(2, claimed: true)];
    return FakeResponse(
      200,
      ok({
        'data': rows,
        'pagination': {
          'count': rows.length,
          'totalPages': 1,
          'isNext': false,
          'isPrev': false,
          'nextPage': null,
        },
      }),
    );
  }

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
        clockProvider.overrideWithValue(() => DateTime(2026, 3, 10, 12)),
        workspaceAccessProvider.overrideWith(
          (ref) async => const WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: {AdminTool.karmaVouchers},
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: RoutePaths.adminKarmaVouchers,
      routes: adminKarmaVouchersRoutes(),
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

  Finder field(String label) => find.descendant(
    of: find.widgetWithText(MuTextField, label),
    matching: find.byType(TextField),
  );

  Future<void> tapButton(WidgetTester tester, String label) async {
    await tester.tap(find.widgetWithText(MuButton, label).last);
    await settle(tester);
  }

  setUp(() {
    adapter = FakeHttpAdapter({'GET $_list': listOf});
  });

  testWidgets('lists vouchers newest first, each read as one line', (
    tester,
  ) async {
    await pump(tester);

    expect(sent('GET', _list).single.uri.queryParameters, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-created_at',
    });
    expect(find.text('2 vouchers'), findsOneWidget);
    expect(find.text('Learner 1 for #cl-react-todo'), findsOneWidget);
    expect(find.text('+101'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        'Learner 1, for #cl-react-todo, March · Week 2 · Not claimed, '
        '101 karma',
      ),
      findsOneWidget,
    );
    expect(find.text('March · Week 2 · Claimed'), findsOneWidget);
  });

  testWidgets('search asks the backend', (tester) async {
    await pump(tester);

    await tester.enterText(find.byType(TextField), 'Learner 2');
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);

    expect(sent('GET', _list).last.uri.queryParameters['search'], 'Learner 2');
  });

  testWidgets('issuing sends the backend its fields and reloads the list', (
    tester,
  ) async {
    adapter.routes['POST $_create'] = (_) =>
        FakeResponse(200, ok(voucher(3), 'Voucher created successfully'));
    await pump(tester);

    await tester.tap(find.byTooltip('Issue a voucher'));
    await settle(tester);
    await tester.enterText(field('Member'), 'learner3@mulearn');
    await tester.enterText(field('Task hashtag'), '#cl-react-todo');
    await tester.enterText(field('Karma'), '150');
    await tapButton(tester, 'Issue voucher');

    // Month and week start at today's.
    expect(bodyOf('POST', _create), {
      'user': 'learner3@mulearn',
      'task': '#cl-react-todo',
      'karma': 150,
      'month': 'March',
      'week': 'W2',
    });
    expect(find.text('Voucher issued'), findsOneWidget);
    expect(sent('GET', _list), hasLength(2));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('the form checks its fields before sending', (tester) async {
    await pump(tester);

    await tester.tap(find.byTooltip('Issue a voucher'));
    await settle(tester);
    await tapButton(tester, 'Issue voucher');

    expect(find.text("Enter the member's muid or email."), findsOneWidget);
    expect(find.text("Enter the task's hashtag."), findsOneWidget);
    expect(find.text('Enter an amount above 0.'), findsOneWidget);
    expect(sent('POST', _create), isEmpty);
  });

  testWidgets('a backend field error shows under its field', (tester) async {
    adapter.routes['POST $_create'] = (_) => FakeResponse(
      400,
      refused({
        'user': ['Enter a valid user'],
      }),
    );
    await pump(tester);

    await tester.tap(find.byTooltip('Issue a voucher'));
    await settle(tester);
    await tester.enterText(field('Member'), 'nobody@mulearn');
    await tester.enterText(field('Task hashtag'), '#cl-react-todo');
    await tester.enterText(field('Karma'), '150');
    await tapButton(tester, 'Issue voucher');

    expect(
      find.descendant(
        of: find.widgetWithText(MuTextField, 'Member'),
        matching: find.text('Enter a valid user'),
      ),
      findsOneWidget,
    );
    expect(find.text('Check the details and try again.'), findsOneWidget);
    // Still open, to fix it.
    expect(find.text('Issue a voucher'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a duplicate voucher says why', (tester) async {
    adapter.routes['POST $_create'] = (_) => FakeResponse(
      400,
      refused({
        'non_field_errors': [
          'Voucher already exists for this user, task, month, and week.',
        ],
      }),
    );
    await pump(tester);

    await tester.tap(find.byTooltip('Issue a voucher'));
    await settle(tester);
    await tester.enterText(field('Member'), 'learner1@mulearn');
    await tester.enterText(field('Task hashtag'), '#cl-react-todo');
    await tester.enterText(field('Karma'), '150');
    await tapButton(tester, 'Issue voucher');

    expect(
      find.text('Voucher already exists for this user, task, month, and week.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets("a claimed voucher can't be edited or deleted", (tester) async {
    await pump(tester);

    await tester.tap(find.text('Learner 2 for #cl-react-todo'));
    await settle(tester);

    expect(find.text('KV-0002'), findsOneWidget);
    expect(
      find.text("Claimed vouchers can't be edited or deleted."),
      findsOneWidget,
    );
    expect(find.widgetWithText(MuButton, 'Edit voucher'), findsNothing);
    expect(find.widgetWithText(MuButton, 'Delete voucher'), findsNothing);
  });

  testWidgets('editing sends only what changed', (tester) async {
    adapter.routes['PATCH $_update'] = (_) => FakeResponse(
      200,
      ok(voucher(1, karma: 200), 'Voucher updated successfully'),
    );
    await pump(tester);

    await tester.tap(find.text('Learner 1 for #cl-react-todo'));
    await settle(tester);
    await tapButton(tester, 'Edit voucher');
    expect(find.text('learner1@mulearn'), findsOneWidget);
    await tester.enterText(field('Karma'), '200');
    await tapButton(tester, 'Save voucher');

    expect(bodyOf('PATCH', _update), {'new_karma': 200});
    expect(find.text('Voucher updated'), findsOneWidget);
    expect(sent('GET', _list), hasLength(2));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('deleting asks first; Cancel sends nothing', (tester) async {
    adapter.routes['DELETE $_delete'] = (_) =>
        FakeResponse(200, ok(null, 'Voucher successfully deleted'));
    await pump(tester);

    await tester.tap(find.text('Learner 1 for #cl-react-todo'));
    await settle(tester);
    await tapButton(tester, 'Delete voucher');
    expect(find.text('Delete this voucher?'), findsOneWidget);
    expect(
      find.text(
        "Learner 1 won't be able to claim 101 karma for #cl-react-todo. "
        "This can't be undone.",
      ),
      findsOneWidget,
    );
    await tapButton(tester, 'Cancel');
    expect(sent('DELETE', _delete), isEmpty);

    await tester.tap(find.text('Learner 1 for #cl-react-todo'));
    await settle(tester);
    await tapButton(tester, 'Delete voucher');
    await tapButton(tester, 'Delete voucher');

    expect(sent('DELETE', _delete), hasLength(1));
    expect(find.text('Voucher deleted'), findsOneWidget);
    expect(sent('GET', _list), hasLength(2));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets("a list that can't reload after a delete says so, with Retry", (
    tester,
  ) async {
    adapter.routes['DELETE $_delete'] = (_) =>
        FakeResponse(200, ok(null, 'Voucher successfully deleted'));
    await pump(tester);

    adapter.routes['GET $_list'] = (_) => const FakeResponse(-1, null);
    await tester.tap(find.text('Learner 1 for #cl-react-todo'));
    await settle(tester);
    await tapButton(tester, 'Delete voucher');
    await tapButton(tester, 'Delete voucher');

    expect(find.text('Voucher deleted'), findsOneWidget);
    const stale = "The list couldn't refresh, so it may be out of date.";
    expect(find.text(stale), findsOneWidget);

    adapter.routes['GET $_list'] = listOf;
    await tester.tap(find.widgetWithText(MuButton, 'Retry'));
    await settle(tester);
    expect(find.text(stale), findsNothing);
    expect(sent('GET', _list), hasLength(3));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a voucher claimed meanwhile says so and the list reloads', (
    tester,
  ) async {
    adapter.routes['DELETE $_delete'] = (_) => FakeResponse(
      400,
      refused({
        'general': ['Cannot delete a voucher that has already been claimed.'],
      }),
    );
    await pump(tester);

    await tester.tap(find.text('Learner 1 for #cl-react-todo'));
    await settle(tester);
    await tapButton(tester, 'Delete voucher');
    await tapButton(tester, 'Delete voucher');

    expect(
      find.text('Cannot delete a voucher that has already been claimed.'),
      findsOneWidget,
    );
    expect(sent('GET', _list), hasLength(2));
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a failed load offers retry', (tester) async {
    adapter.routes['GET $_list'] = (_) => const FakeResponse(-1, null);
    await pump(tester);

    expect(find.text('Retry'), findsOneWidget);

    adapter.routes['GET $_list'] = listOf;
    await tester.tap(find.text('Retry'));
    await settle(tester);

    expect(find.text('Learner 1 for #cl-react-todo'), findsOneWidget);
  });
}
