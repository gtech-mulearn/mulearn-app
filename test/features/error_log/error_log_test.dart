import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/error_log/data/dtos/error_log_entry_dto.dart';
import 'package:mulearn_app/features/error_log/presentation/error_log_routes.dart';

import '../../support/fake_http_adapter.dart';

const _list = '/api/v1/dashboard/error-log/';
const _graph = '/api/v1/dashboard/error-log/graph/';

/// Friday 2026-12-11 09:00 UTC.
final _now = DateTime.utc(2026, 12, 11, 9);

/// A log time as the API sends it: server time (UTC) with no zone.
String _logTime(DateTime utc) => utc.toIso8601String().replaceAll('Z', '');

/// One entry as `logHandler.parse_logs` groups it, with a field the app
/// doesn't use (it must not show it).
Map<String, dynamic> _entry(
  String key, {
  required List<DateTime> times,
  String type = 'KeyError',
}) => {
  'id': 'err-$key',
  'timestamp': [for (final t in times) _logTime(t)],
  'type': [type],
  'message': ['Message $key'],
  'method': ['GET'],
  'path': ['/api/v1/dashboard/sample/$key/'],
  'extra': [
    {'note': 'not-for-display'},
  ],
  'traceback': [_traceback],
};

const _traceback =
    'Traceback (most recent call last):\n'
    '  File "views.py", line 10, in get\n'
    "KeyError: 'sample'";

Map<String, dynamic> _ok(Object? response) => {
  'hasError': false,
  'statusCode': 200,
  'message': {'general': <String>[]},
  'response': response,
};

/// The Error log tool, read-only: newest first, 50 rows then more on
/// request, an entry's details with Copy, and Retry when the log fails.
void main() {
  late FakeHttpAdapter adapter;
  late List<Map<String, dynamic>> entries;

  setUp(() {
    // Served oldest-first on purpose: the screen sorts.
    entries = [
      _entry('c', times: [DateTime.utc(2026, 12, 1, 10)]),
      _entry('a', times: [DateTime.utc(2026, 12, 11, 7)]),
      _entry(
        'b',
        times: [
          DateTime.utc(2026, 12, 11, 8, 50),
          DateTime.utc(2026, 12, 10, 8),
        ],
        type: 'ValueError',
      ),
    ];
    adapter = FakeHttpAdapter({
      'GET $_list': (_) => FakeResponse(200, _ok(entries)),
      'GET $_graph': (_) => FakeResponse(
        200,
        _ok({
          'heatmap': {'api/v1/dashboard/sample/<str:key>/': 4},
          'incident_info': {
            'last_incident': '2026-12-01T10:00:00Z',
            'time_since_then': 860400.0,
          },
          'affected_users': 0.42,
        }),
      ),
    });
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester, {double height = 780}) async {
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        clockProvider.overrideWithValue(() => _now),
        workspaceAccessProvider.overrideWith(
          (ref) async => const WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: WorkspaceState.open,
            adminTools: {AdminTool.errorLog},
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: RoutePaths.adminErrorLog,
      routes: errorLogRoutes(),
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = Size(1080, height * 3);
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

  testWidgets('the most recent error comes first, under a small summary', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);

    final b = tester.getTopLeft(find.textContaining('Message b')).dy;
    final a = tester.getTopLeft(find.textContaining('Message a')).dy;
    final c = tester.getTopLeft(find.textContaining('Message c')).dy;
    expect(b, lessThan(a));
    expect(a, lessThan(c));

    // Log times are UTC: 08:50 is ten minutes before 09:00 UTC.
    expect(
      find.text('GET /api/v1/dashboard/sample/b/ · 10 min ago'),
      findsOneWidget,
    );
    expect(find.text('2×'), findsOneWidget);

    expect(find.bySemanticsLabel('Last error, 10 min ago'), findsOneWidget);
    expect(find.bySemanticsLabel('Last 24 hours, 2'), findsOneWidget);
    expect(find.bySemanticsLabel('Different errors, 3'), findsOneWidget);
    expect(find.bySemanticsLabel('Members affected, 0.42%'), findsOneWidget);
    expect(find.text('All 3 errors'), findsOneWidget);
    expect(find.text('Show more'), findsNothing);
    semantics.dispose();
  });

  testWidgets('shows 50 errors, then 50 more each time it is asked', (
    tester,
  ) async {
    entries = [
      for (var i = 1; i <= 120; i++)
        _entry('$i', times: [_now.subtract(Duration(minutes: i))]),
    ];
    await pump(tester, height: 3000);

    Future<void> toFooter() async {
      await tester.scrollUntilVisible(
        find.textContaining(RegExp('^(Showing|All) ')),
        600,
        scrollable: find.byType(Scrollable).first,
      );
      await settle(tester);
    }

    await toFooter();
    expect(find.text('Showing 50 of 120 errors'), findsOneWidget);
    expect(find.textContaining('Message 50'), findsOneWidget);
    expect(find.textContaining('Message 51'), findsNothing);

    await tester.tap(find.text('Show more'));
    await settle(tester);
    await toFooter();
    expect(find.text('Showing 100 of 120 errors'), findsOneWidget);
    expect(find.textContaining('Message 100'), findsOneWidget);
    expect(find.textContaining('Message 101'), findsNothing);

    await tester.tap(find.text('Show more'));
    await settle(tester);
    await toFooter();
    expect(find.text('All 120 errors'), findsOneWidget);
    expect(find.text('Show more'), findsNothing);
    expect(find.textContaining('Message 120'), findsOneWidget);
    // One request: the rows come from what is already loaded.
    expect(adapter.requests.where((r) => r.uri.path == _list), hasLength(1));
  });

  testWidgets('an entry opens with its details, and Copy details copies only '
      'those', (tester) async {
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
    await pump(tester);

    await tester.tap(find.textContaining('Message b'));
    await settle(tester);

    expect(find.text('ValueError'), findsOneWidget);
    expect(find.text('Happened 2 times.'), findsOneWidget);
    expect(find.text('GET /api/v1/dashboard/sample/b/'), findsOneWidget);
    expect(find.text('err-b'), findsOneWidget);
    expect(
      find.textContaining('Traceback (most recent call last)'),
      findsOneWidget,
    );
    expect(find.textContaining('not-for-display'), findsNothing);

    await tester.tap(find.text('Copy details'));
    await tester.pump();

    final text = copied.single;
    expect(text, contains('ValueError: Message b'));
    expect(text, contains('GET /api/v1/dashboard/sample/b/'));
    expect(text, contains('Times: 2'));
    expect(text, contains('Last seen: 2026-12-11T08:50:00.000Z'));
    expect(text, contains('Error ID: err-b'));
    expect(text, contains("KeyError: 'sample'"));
    expect(text, isNot(contains('not-for-display')));
    expect(find.text('Details copied'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('a failed load offers Retry', (tester) async {
    adapter.routes['GET $_list'] = (_) => const FakeResponse(-1, null);
    await pump(tester);

    expect(find.text('Something went wrong'), findsOneWidget);

    adapter.routes['GET $_list'] = (_) => FakeResponse(200, _ok(entries));
    await tester.tap(find.text('Retry'));
    await settle(tester);

    expect(find.textContaining('Message b'), findsOneWidget);
  });

  testWidgets('without the backend figures the summary leaves them out', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    adapter.routes['GET $_graph'] = (_) =>
        const FakeResponse(500, 'Server Error');
    await pump(tester);

    expect(find.textContaining('Message b'), findsOneWidget);
    expect(find.bySemanticsLabel('Different errors, 3'), findsOneWidget);
    expect(find.text('MEMBERS AFFECTED'), findsNothing);
    semantics.dispose();
  });

  test('log times without a zone are read as UTC', () {
    final entry = ErrorLogEntryDto.fromJson(
      _entry('x', times: [DateTime.utc(2026, 12, 10, 8, 15, 42, 123)]),
    ).toDomain();

    expect(entry.lastSeen, DateTime.utc(2026, 12, 10, 8, 15, 42, 123));
    expect(entry.lastSeen!.isUtc, isTrue);
  });
}
