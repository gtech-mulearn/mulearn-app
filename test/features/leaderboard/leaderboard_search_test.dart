import 'dart:convert';

import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/leaderboard/leaderboard_providers.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/cache_store_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/leaderboard/presentation/screens/leaderboard_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_leaderboard.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// An unsigned access token for [muid], like the authserver's.
String _tokenFor(String muid) {
  String part(Map<String, Object> json) =>
      base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
  return '${part({'alg': 'HS256'})}.${part({'id': 'u', 'muid': muid})}.sig';
}

const _colleges = [
  {
    'id': 'c1',
    'code': 'CET',
    'title': 'COLLEGE OF ENGINEERING TRIVANDRUM',
    'total_karma': 9000,
    'total_students': 900,
  },
  {
    'id': 'c2',
    'code': 'MEC',
    'title': 'MODEL ENGINEERING COLLEGE',
    'total_karma': 8000,
    'total_students': 800,
  },
  {
    'id': 'c3',
    'code': 'TKM',
    'title': 'TKM COLLEGE OF ENGINEERING',
    'total_karma': 7000,
    'total_students': 700,
  },
  {
    'id': 'c4',
    'code': 'AWH',
    'title': 'AWH ENGINEERING COLLEGE',
    'total_karma': 600,
    'total_students': 60,
  },
];

/// Issue #241: the whole board, a page at a time, and a search that finds
/// anyone on it at their real rank, under the board and period chosen.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture('dev/user_info')),
      'GET ${ApiPaths.studentLeaderboard}': fakeBoard(
        fakeStudents(45),
        searchFields: studentSearchFields,
      ),
      'GET ${ApiPaths.studentLeaderboardMonthly}': fakeBoard(
        fakeStudents(30, karmaOf: (place) => 100 - place),
        searchFields: studentSearchFields,
      ),
      'GET ${ApiPaths.collegeLeaderboard}': fakeBoard(
        _colleges,
        searchFields: collegeSearchFields,
      ),
      'GET ${ApiPaths.collegeLeaderboardMonthly}': fakeBoard(
        _colleges,
        searchFields: collegeSearchFields,
      ),
    });
  });

  late ProviderContainer container;

  Future<void> pump(
    WidgetTester tester, {
    String me = 'someone-else@mulearn',
    Size size = const Size(1080, 6000),
  }) async {
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: _tokenFor(me), refreshToken: 'r');
    container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        cacheStoreProvider.overrideWithValue(MemCacheStore()),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/s',
      routes: [
        GoRoute(path: '/s', builder: (_, __) => const LeaderboardScreen()),
        GoRoute(
          path: '/u/:muid',
          builder: (_, state) =>
              Text('profile ${state.pathParameters['muid']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await settle(tester);
  }

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
  }

  /// The rank shown on [name]'s row.
  int rankOf(WidgetTester tester, String name) => tester
      .widget<MuRankRow>(
        find.ancestor(of: find.text(name), matching: find.byType(MuRankRow)),
      )
      .rank;

  Iterable<Map<String, dynamic>> boardQueries(String path) => adapter.requests
      .where((r) => r.path == path)
      .map((r) => r.queryParameters);

  testWidgets('a student outside the top 20 is found at their real rank', (
    tester,
  ) async {
    await pump(tester);
    await search(tester, 'Student 37');

    expect(rankOf(tester, 'Student 37'), 37);
    expect(find.byType(MuPodium), findsNothing);
    expect(boardQueries(ApiPaths.studentLeaderboard).last, {
      'pageIndex': 1,
      'perPage': 20,
      'search': 'Student 37',
    });
  });

  testWidgets('a found student opens their profile', (tester) async {
    await pump(tester);
    await search(tester, 'Student 37');
    await tester.tap(
      find.descendant(
        of: find.byType(MuRankRow),
        matching: find.text('Student 37'),
      ),
    );
    await settle(tester);

    expect(find.text('profile student-37@mulearn'), findsOneWidget);
  });

  testWidgets('scrolling down the board loads the rest, rank by rank', (
    tester,
  ) async {
    await pump(tester, size: const Size(1080, 2340));
    expect(boardQueries(ApiPaths.studentLeaderboard), hasLength(1));

    await tester.scrollUntilVisible(
      find.text('Student 45'),
      400,
      scrollable: find.byType(Scrollable).first,
      maxScrolls: 200,
    );
    await settle(tester);

    expect(rankOf(tester, 'Student 45'), 45);
    expect(
      boardQueries(ApiPaths.studentLeaderboard).map((q) => q['pageIndex']),
      [1, 2, 3],
    );
  });

  testWidgets('a search keeps the board and the period', (tester) async {
    await pump(tester);
    await search(tester, 'Student 2');
    await tester.tap(find.text('This month'));
    await settle(tester);

    // The unsearched board loads too: its #1 scales the bars.
    expect(
      boardQueries(ApiPaths.studentLeaderboardMonthly).map((q) => q['search']),
      unorderedEquals(['Student 2', null]),
    );
    expect(
      tester
          .widget<MuFilterChip>(
            find.ancestor(
              of: find.text('This month'),
              matching: find.byType(MuFilterChip),
            ),
          )
          .selected,
      isTrue,
    );
    expect(rankOf(tester, 'Student 2'), 2, reason: 'still the students');
    expect(find.widgetWithText(TextField, 'Student 2'), findsOneWidget);

    await tester.tap(find.text('All time'));
    await settle(tester);

    expect(rankOf(tester, 'Student 20'), 20, reason: 'still searching');
    expect(
      find.descendant(
        of: find.byType(MuRankRow),
        matching: find.text('Student 1'),
      ),
      findsNothing,
    );
  });

  testWidgets('a search lists its rows without the podium', (tester) async {
    await pump(tester);
    await search(tester, 'Student 2');

    expect(find.byType(MuPodium), findsNothing);
    expect(rankOf(tester, 'Student 2'), 2);
    expect(rankOf(tester, 'Student 29'), 29);
  });

  testWidgets('the other board starts without the search', (tester) async {
    await pump(tester);
    await search(tester, 'Student 2');
    await tester.tap(find.text('Colleges'));
    await settle(tester);

    expect(
      boardQueries(ApiPaths.collegeLeaderboard).single.containsKey('search'),
      isFalse,
    );
    expect(find.widgetWithText(TextField, 'Student 2'), findsNothing);
    expect(find.text('Search college name or code'), findsOneWidget);
  });

  testWidgets("a search's bars are scaled to the board's #1", (tester) async {
    await pump(tester);
    await search(tester, 'Student 37');

    final row = tester.widget<MuRankRow>(find.byType(MuRankRow));
    expect(row.maxKarma, 4500, reason: "#1's karma, not Student 37's 900");
  });

  testWidgets('a search that finds no one says so', (tester) async {
    await pump(tester);
    await search(tester, 'zzz');

    expect(find.text('No student matches "zzz". Try their μID.'), findsOne);
  });

  testWidgets('clearing the search brings back the podium', (tester) async {
    await pump(tester);
    await search(tester, 'Student 37');
    final semantics = tester.ensureSemantics();
    await tester.tap(find.bySemanticsLabel('Clear search'));
    semantics.dispose();
    await settle(tester);

    expect(find.byType(MuPodium), findsOneWidget);
    expect(rankOf(tester, 'Student 4'), 4);
  });

  testWidgets('your own row is marked', (tester) async {
    await pump(tester, me: 'student-37@mulearn');
    await search(tester, 'Student 37');

    expect(tester.widget<MuRankRow>(find.byType(MuRankRow)).isMe, isTrue);
  });

  testWidgets('a college is found by its code at its real rank', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Colleges'));
    await settle(tester);
    await search(tester, 'AWH');

    final row = tester.widget<MuCampusRankRow>(find.byType(MuCampusRankRow));
    expect(row.rank, 4);
    expect(row.maxKarma, 9000);
    expect(find.byType(MuCampusPodium), findsNothing);
  });

  testWidgets('a reload that fails keeps the rows and offers Try again', (
    tester,
  ) async {
    await pump(tester, size: const Size(1080, 2340));
    final board = adapter.routes['GET ${ApiPaths.studentLeaderboard}']!;
    adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = (_) =>
        const FakeResponse(-1, null);
    container.invalidate(studentBoardProvider(monthly: false));
    await settle(tester);

    expect(find.text('Student 4'), findsOneWidget, reason: 'the rows stay');
    await tester.scrollUntilVisible(
      find.text('Try again'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Student 20'), findsOneWidget);
    expect(
      boardQueries(ApiPaths.studentLeaderboard),
      hasLength(2),
      reason: 'the failed reload is not retried on its own',
    );

    adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = board;
    await tester.tap(find.text('Try again'));
    await settle(tester);

    expect(find.text('Try again'), findsNothing);
    expect(
      boardQueries(
        ApiPaths.studentLeaderboard,
      ).map((q) => q['pageIndex']).take(3),
      [1, 1, 1],
      reason: 'the retry is page 1 again, not page 2',
    );
  });

  testWidgets('a search that found no one keeps Try again if it fails', (
    tester,
  ) async {
    await pump(tester);
    await search(tester, 'nobody-at-all');
    expect(find.textContaining('No student matches'), findsOneWidget);
    adapter.routes['GET ${ApiPaths.studentLeaderboard}'] = (_) =>
        const FakeResponse(-1, null);
    container.invalidate(
      studentBoardProvider(monthly: false, search: 'nobody-at-all'),
    );
    await settle(tester);

    expect(find.textContaining('No student matches'), findsNothing);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('a college search that found none keeps Try again too', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Colleges'));
    await settle(tester);
    await search(tester, 'nowhere-at-all');
    expect(find.textContaining('No college matches'), findsOneWidget);
    adapter.routes['GET ${ApiPaths.collegeLeaderboard}'] = (_) =>
        const FakeResponse(-1, null);
    container.invalidate(
      collegeBoardProvider(monthly: false, search: 'nowhere-at-all'),
    );
    await settle(tester);

    expect(find.textContaining('No college matches'), findsNothing);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('a college board whose reload fails offers Try again', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Colleges'));
    await settle(tester);
    final board = adapter.routes['GET ${ApiPaths.collegeLeaderboard}']!;
    adapter.routes['GET ${ApiPaths.collegeLeaderboard}'] = (_) =>
        const FakeResponse(-1, null);
    container.invalidate(collegeBoardProvider(monthly: false));
    await settle(tester);

    expect(find.textContaining('AWH'), findsWidgets, reason: 'the rows stay');
    expect(find.text('Try again'), findsOneWidget);

    adapter.routes['GET ${ApiPaths.collegeLeaderboard}'] = board;
    await tester.tap(find.text('Try again'));
    await settle(tester);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('pull to refresh asks the server for page 1 again', (
    tester,
  ) async {
    await pump(tester, size: const Size(1080, 2340));
    await tester.fling(
      find.byType(Scrollable).first,
      const Offset(0, 500),
      1000,
    );
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(
      boardQueries(ApiPaths.studentLeaderboard).map((q) => q['pageIndex']),
      [1, 1],
    );
  });
}

/// Network replies and route pushes without waiting on endless spinners.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
