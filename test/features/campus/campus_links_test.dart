import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/features/campus/presentation/screens/campus_links_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

const _links = '/api/v1/dashboard/user/unverified-org-links/';

/// #191 item 1: every unverified college link, not just the first 50 —
/// search, more as you scroll, and verifying without losing your place.
void main() {
  late FakeHttpAdapter adapter;

  Map<String, dynamic> row(int i) => {
    'id': 'link-$i',
    'user_id': 'u-$i',
    'full_name': 'Student $i',
    'muid': 'student$i@mulearn',
    'org_title': 'Campus',
    'graduation_year': '2028',
    'is_alumni': false,
    'link_created_at': '2026-11-10T09:00:00Z',
  };

  /// [total] links, served [perPage] at a time; `search` keeps only names
  /// containing it.
  FakeResponse page(RequestOptions o, {int total = 45}) {
    final q = o.uri.queryParameters;
    final pageIndex = int.parse(q['pageIndex'] ?? '1');
    final perPage = int.parse(q['perPage'] ?? '20');
    final search = q['search'];
    final all = [
      for (var i = 1; i <= total; i++) row(i),
    ].where((r) => search == null || '${r['full_name']}'.contains(search));
    final list = all.toList();
    final start = (pageIndex - 1) * perPage;
    final items = list.skip(start).take(perPage).toList();
    return FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {'general': <String>[]},
      'response': {
        'data': items,
        'pagination': {
          'count': list.length,
          'totalPages': (list.length / perPage).ceil(),
          'isNext': start + perPage < list.length,
        },
      },
    });
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> pump(WidgetTester tester) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 11, 13, 9)),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/l',
      routes: [
        GoRoute(path: '/l', builder: (_, __) => const CampusLinksScreen()),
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

  List<Map<String, String>> linkQueries() => [
    for (final r in adapter.requests)
      if (r.method == 'GET' && r.uri.path == _links) r.uri.queryParameters,
  ];

  setUp(() {
    adapter = FakeHttpAdapter({'GET $_links': page});
  });

  testWidgets('shows the total waiting and the oldest requests first', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('45 requests waiting'), findsOneWidget);
    expect(find.text('Student 1'), findsOneWidget);
    expect(linkQueries().single, {
      'pageIndex': '1',
      'perPage': '20',
      'sortBy': 'created_at',
    });
  });

  testWidgets('scrolling to the end loads the next page', (tester) async {
    await pump(tester);

    await tester.scrollUntilVisible(
      find.text('Student 21'),
      400,
      scrollable: find.byType(Scrollable).last,
    );
    await settle(tester);

    expect(find.text('Student 21'), findsOneWidget);
    expect(linkQueries().map((q) => q['pageIndex']), containsAll(['1', '2']));
  });

  testWidgets('search asks the backend', (tester) async {
    await pump(tester);

    await tester.enterText(find.byType(TextField), 'Student 4');
    await tester.pump(const Duration(seconds: 1));
    await settle(tester);

    expect(linkQueries().last['search'], 'Student 4');
    // "Student 4" and "Student 40" to "Student 45".
    expect(find.text('7 requests waiting'), findsOneWidget);
  });

  testWidgets('verifying removes the row in place, without a reload', (
    tester,
  ) async {
    adapter.routes['PATCH ${_links}link-1/'] = (_) => const FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {
        'general': ['Organization link verified.'],
      },
      'response': <String, dynamic>{},
    });
    await pump(tester);
    final loads = linkQueries().length;

    await tester.tap(find.widgetWithText(MuButton, 'Verify').first);
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Verify').last);
    await settle(tester);

    expect(find.text('Student 1'), findsNothing);
    expect(find.text('44 requests waiting'), findsOneWidget);
    expect(find.text('Organization link verified.'), findsOneWidget);
    expect(linkQueries().length, loads);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a refused verify says why and reloads the list', (tester) async {
    adapter.routes['PATCH ${_links}link-1/'] = (_) => const FakeResponse(400, {
      'hasError': true,
      'statusCode': 400,
      'message': {
        'general': ['Organization link not found.'],
      },
      'response': <String, dynamic>{},
    });
    await pump(tester);
    final loads = linkQueries().length;

    await tester.tap(find.widgetWithText(MuButton, 'Verify').first);
    await settle(tester);
    await tester.tap(find.widgetWithText(MuButton, 'Verify').last);
    await settle(tester);

    expect(find.text('Organization link not found.'), findsOneWidget);
    expect(linkQueries().length, greaterThan(loads));
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('no one waiting says so', (tester) async {
    adapter.routes['GET $_links'] = (o) => page(o, total: 0);
    await pump(tester);

    expect(find.text('No one is waiting'), findsOneWidget);
  });
}
