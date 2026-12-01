import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/region/domain/region.dart';
import 'package:mulearn_app/features/region/presentation/screens/region_lists_screens.dart';
import 'package:mulearn_app/features/region/presentation/screens/region_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const _zonal = '/api/v1/dashboard/zonal';
const _district = '/api/v1/dashboard/district';

/// #192: the Zonal and District Campus Leads' read-only region, as the
/// dashboard's /zonal and /district pages show it.
void main() {
  late FakeHttpAdapter adapter;

  FakeResponse ok(Object response) => FakeResponse(200, {
    'hasError': false,
    'statusCode': 200,
    'message': {'general': <String>[]},
    'response': response,
  });

  FakeResponse page(List<Map<String, dynamic>> rows, {int? count}) => ok({
    'data': rows,
    'pagination': {
      'count': count ?? rows.length,
      'totalPages': 1,
      'isNext': false,
    },
  });

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET $_zonal/zonal-details/': (_) => ok({
        'zone': 'Central Zone',
        'rank': 2,
        'zonal_lead': 'Asha Thomas',
        'karma': 482100,
        'total_members': 12045,
        'active_members': 1320,
      }),
      'GET $_zonal/top-districts/': (_) => ok([
        {'district': 'Kottayam', 'rank': 2, 'karma': 90000},
        {'district': 'Ernakulam', 'rank': 1, 'karma': 120000},
        {'district': 'Idukki', 'rank': 3, 'karma': 40000},
      ]),
      'GET $_zonal/student-level/': (_) => ok([
        {'level_order': 2, 'students_count': 300},
        {'level_order': 1, 'students_count': 900},
      ]),
      'GET $_zonal/student-details/': (_) => page([
        {
          'full_name': 'Ravi Menon',
          'karma': 5400,
          'muid': 'ravi@mulearn',
          'level': 'lvl3',
          'rank': 1,
        },
      ], count: 12045),
      'GET $_zonal/college-details/': (_) => page([
        {
          'id': 'org-1',
          'title': 'Model Engineering College',
          'code': 'MEC',
          'level': '4',
          'lead': 'Neethu P',
        },
        {
          'id': 'org-2',
          'title': 'Govt College',
          'code': 'GC',
          'level': null,
          'lead': null,
        },
      ]),
      'GET $_district/district-details/': (_) => ok({
        'district': 'Ernakulam',
        'zone': 'Central Zone',
        'rank': 1,
        'district_lead': 'Joe K',
        'karma': 120000,
        'total_members': 4000,
        'active_members': 410,
      }),
      'GET $_district/top-campus/': (_) => ok([
        {'campus_code': 'MEC', 'rank': 1, 'karma': 30000},
      ]),
      'GET $_district/student-level/': (_) => ok(<Object>[]),
    });
  });

  List<Map<String, String>> queries(String path) => [
    for (final r in adapter.requests)
      if (r.uri.path == path) r.uri.queryParameters,
  ];

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester, String location) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 12, 1, 9)),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        for (final kind in RegionKind.values) ...[
          GoRoute(
            path: kind.path,
            builder: (_, __) => RegionScreen(kind: kind),
          ),
          GoRoute(
            path: '${kind.path}/students',
            builder: (_, __) => RegionStudentsScreen(kind: kind),
          ),
          GoRoute(
            path: '${kind.path}/colleges',
            builder: (_, __) => RegionCollegesScreen(kind: kind),
          ),
        ],
        GoRoute(
          path: '/u/:muid',
          builder: (_, s) => Text('profile ${s.pathParameters['muid']}'),
        ),
        GoRoute(
          path: '/campuses/:id',
          builder: (_, s) => Text('campus ${s.pathParameters['id']}'),
        ),
        GoRoute(path: '/profile', builder: (_, __) => const Text('my profile')),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1080, 5000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  Finder rich(String text) => find.textContaining(text, findRichText: true);

  testWidgets('the zone shows its rank, numbers, top districts and levels', (
    tester,
  ) async {
    await pump(tester, '/zone');

    expect(find.text('Central Zone'), findsOneWidget);
    expect(find.text('Zonal Campus Lead: Asha Thomas'), findsOneWidget);
    expect(find.widgetWithText(MuStatTile, '#2'), findsOneWidget);
    expect(find.text('12,045'), findsOneWidget);
    expect(find.text('1,320'), findsOneWidget);
    expect(find.text('TOP DISTRICTS'), findsOneWidget);
    // Ordered by rank whatever order the backend sends.
    final ernakulam = tester.getTopLeft(rich('Ernakulam')).dy;
    final kottayam = tester.getTopLeft(rich('Kottayam')).dy;
    expect(ernakulam, lessThan(kottayam));
    expect(find.text('Level 1'), findsOneWidget);
    expect(find.text('Level 2'), findsOneWidget);
  });

  testWidgets('the district names its zone and its top campuses', (
    tester,
  ) async {
    await pump(tester, '/district');

    expect(find.text('Ernakulam'), findsOneWidget);
    expect(
      find.text('Central Zone · District Campus Lead: Joe K'),
      findsOneWidget,
    );
    expect(find.text('TOP CAMPUSES'), findsOneWidget);
    expect(rich('MEC'), findsOneWidget);
    expect(find.text('No students here yet.'), findsOneWidget);
  });

  testWidgets('a lead with no college is told why and where to add it', (
    tester,
  ) async {
    adapter.routes['GET $_zonal/zonal-details/'] = (_) =>
        const FakeResponse(400, {
          'hasError': true,
          'statusCode': 400,
          'message': {
            'general': ['No college organization linked to this user.'],
          },
          'response': <String, dynamic>{},
        });
    await pump(tester, '/zone');

    expect(find.text('Add your college'), findsOneWidget);
    await tester.tap(find.widgetWithText(MuButton, 'Open your profile'));
    await settle(tester);
    expect(find.text('my profile'), findsOneWidget);
  });

  testWidgets('students: ranked by karma, searchable, each opens a profile', (
    tester,
  ) async {
    await pump(tester, '/zone/students');

    expect(find.text('12045 students'), findsOneWidget);
    expect(queries('$_zonal/student-details/').first, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': '-karma',
    });
    expect(find.text('ravi@mulearn · Level 3'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'ravi');
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);
    expect(queries('$_zonal/student-details/').last['search'], 'ravi');

    await tester.tap(find.widgetWithText(MuFilterChip, 'Name'));
    await settle(tester);
    expect(queries('$_zonal/student-details/').last['sortBy'], 'full_name');

    await tester.tap(rich('Ravi Menon'));
    await settle(tester);
    expect(find.text('profile ravi@mulearn'), findsOneWidget);
  });

  testWidgets('colleges: by name, with level and lead; each opens its page', (
    tester,
  ) async {
    await pump(tester, '/zone/colleges');

    expect(queries('$_zonal/college-details/').first['sortBy'], 'title');
    expect(find.text('MEC · Level 4 · Lead: Neethu P'), findsOneWidget);
    expect(find.text('GC · No Campus Lead'), findsOneWidget);

    await tester.tap(find.widgetWithText(MuFilterChip, 'Code'));
    await settle(tester);
    expect(queries('$_zonal/college-details/').last['sortBy'], 'code');

    await tester.tap(rich('Model Engineering College'));
    await settle(tester);
    expect(find.text('campus org-1'), findsOneWidget);
  });

  testWidgets('the zone opens its students and colleges', (tester) async {
    await pump(tester, '/zone');

    await tester.tap(rich('Colleges'));
    await settle(tester);
    expect(find.byType(RegionCollegesScreen), findsOneWidget);
  });
}
