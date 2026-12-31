import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _board = 'GET $internBase/leaderboard/';
const _own = 'GET $internBase/leaderboard/me/';

/// The board of all interns. The signed-in intern is Arjun Menon, second of
/// five.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(360, 900),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/leaderboard',
    size: size,
    textScale: textScale,
  );

  /// Who is on the podium, the first first.
  List<String> podium(WidgetTester tester) => [
    for (final podium in tester.widgetList<MuPodium>(find.byType(MuPodium)))
      for (final entry in podium.top) entry.name,
  ];

  /// The rows under it.
  List<MuRankRow> rows(WidgetTester tester) =>
      tester.widgetList<MuRankRow>(find.byType(MuRankRow)).toList();

  Map<String, dynamic> intern(int rank, {int karma = 50}) => {
    'rank': rank,
    'muid': 'intern$rank@mulearn',
    'full_name': 'Intern $rank',
    'karma': karma,
    'team': {'id': 'team-be', 'name': 'Backend Builders', 'code': 'BE'},
    'profile_pic': null,
  };

  void answer(List<Map<String, dynamic>> interns) =>
      adapter.routes[_board] = (_) => FakeResponse(200, internPageOf(interns));

  testWidgets('the home leads to it', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: internHomeSize);
    await tester.tap(find.text('Full board'));
    await settleIntern(tester);
    expect(find.text('You’re #2 with 168 karma.'), findsOneWidget);
  });

  testWidgets('says where you stand, and has everyone in order', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('You’re #2 with 168 karma.'), findsOneWidget);
    expect(podium(tester), ['Meera Nair', 'Arjun Menon', 'Diya Joseph']);
    expect(
      [
        for (final row in rows(tester))
          (row.rank, row.entry.name, row.entry.karma, row.entry.subtitle),
      ],
      [
        (4, 'Ravi Kumar', 60, 'Backend Builders'),
        (5, 'Sana Rahman', 60, 'Pixel Pioneers'),
      ],
    );
    // The bars compare with the first, who is on the podium.
    expect(rows(tester).map((row) => row.maxKarma), everyElement(300));
    expect(rows(tester).map((row) => row.isMe), everyElement(isFalse));
  });

  testWidgets('is still there soon after', (tester) async {
    final router = await pumpIntern(tester, adapter, '/intern/leaderboard');
    router.go('/home');
    await settleIntern(tester);
    expect(find.byType(MuPodium), findsNothing);
    router.go('/intern/leaderboard');
    await settleIntern(tester);
    expect(podium(tester), hasLength(3));
    expect(find.text('You’re #2 with 168 karma.'), findsOneWidget);
    for (final route in [_board, _own]) {
      expect(sentTo(adapter, route), hasLength(1));
    }
  });

  testWidgets('your own place on the podium is marked', (tester) async {
    await pump(tester);
    expect(find.text('You · Arjun Menon'), findsOneWidget);
    expect(find.textContaining('You · '), findsOneWidget);
  });

  testWidgets('your own row is marked', (tester) async {
    answer([
      for (var rank = 1; rank <= 5; rank++)
        {...intern(rank), if (rank == 4) 'muid': 'arjun@mulearn'},
    ]);
    await pump(tester);
    expect(
      [for (final row in rows(tester)) (row.rank, row.isMe)],
      [(4, true), (5, false)],
    );
  });

  testWidgets('a place on the podium and a row open the profile', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Diya Joseph'));
    await settleIntern(tester);
    expect(find.text('profile of diya@mulearn'), findsOneWidget);
    await goBack(tester);

    await tester.tap(find.text('Ravi Kumar'));
    await settleIntern(tester);
    expect(find.text('profile of ravi@mulearn'), findsOneWidget);
    await goBack(tester);

    expect(podium(tester), hasLength(3));
    expect(sentTo(adapter, _board), hasLength(1));
  });

  testWidgets('photos are shown', (tester) async {
    const photo = 'https://dev.mulearn.org/media/user/profile/x.png';
    answer([
      for (var rank = 1; rank <= 4; rank++)
        {...intern(rank), if (rank.isEven) 'profile_pic': photo},
    ]);
    await pump(tester);
    expect(
      tester.widget<MuPodium>(find.byType(MuPodium)).top[1].photoUrl,
      photo,
    );
    expect(rows(tester).single.entry.photoUrl, photo);
  });

  group('no podium', () {
    testWidgets('for two', (tester) async {
      answer([intern(1, karma: 70), intern(2)]);
      await pump(tester);
      expect(podium(tester), isEmpty);
      expect([for (final row in rows(tester)) row.rank], [1, 2]);
      expect(rows(tester).first.maxKarma, 70);
    });

    testWidgets('when one of the first three is missing', (tester) async {
      answer([
        intern(1),
        {...intern(2), 'muid': null},
        intern(3),
        intern(4),
      ]);
      await pump(tester);
      expect(podium(tester), isEmpty);
      expect([for (final row in rows(tester)) row.rank], [1, 3, 4]);
    });

    testWidgets('when nobody is on the board', (tester) async {
      answer(const []);
      await pump(tester);
      expect(podium(tester), isEmpty);
      expect(find.text('No one is on the board yet'), findsOneWidget);
    });
  });

  testWidgets('exactly three are all on the podium', (tester) async {
    answer([intern(1), intern(2), intern(3)]);
    await pump(tester);
    expect(podium(tester), ['Intern 1', 'Intern 2', 'Intern 3']);
    expect(rows(tester), isEmpty);
    expect(find.text('No one is on the board yet'), findsNothing);
  });

  testWidgets('someone who isn’t on it reads why, and still sees it', (
    tester,
  ) async {
    adapter.routes[_own] = (_) =>
        FakeResponse(400, loadFixture('serializer/intern_rank_none'));
    await pump(tester);
    expect(
      find.text(
        'You’re not on the board. It has everyone whose internship is '
        'running.',
      ),
      findsOneWidget,
    );
    expect(podium(tester), hasLength(3));
    expect(find.byIcon(LucideIcons.alertTriangle), findsNothing);
  });

  testWidgets('more come as the end comes into view', (tester) async {
    adapter.routes[_board] = (request) {
      final first = request.uri.queryParameters['page'] == '1';
      return FakeResponse(
        200,
        internPageOf([
          for (var i = first ? 1 : 21; i <= (first ? 20 : 25); i++) intern(i),
        ], hasNext: first),
      );
    };
    await pump(tester);
    expect(sentTo(adapter, _board), hasLength(1));
    await tester.scrollUntilVisible(
      find.text('Intern 25'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(sentTo(adapter, _board), hasLength(2));
    expect(rows(tester).last.rank, 25);
  });

  testWidgets('the board is there before your own place is', (tester) async {
    final own = Completer<void>();
    adapter.holds[_own] = own.future;
    // Wide enough for one line of the test's wide letters.
    await pump(tester, size: const Size(600, 900));
    expect(podium(tester), hasLength(3));
    final before = tester.getTopLeft(find.byType(MuPodium));

    own.complete();
    await settleIntern(tester);
    expect(find.text('You’re #2 with 168 karma.'), findsOneWidget);
    // Nothing jumps.
    expect(tester.getTopLeft(find.byType(MuPodium)), before);
  });

  testWidgets('without your own place the board is there, with a Retry', (
    tester,
  ) async {
    final works = adapter.routes[_own]!;
    adapter.routes[_own] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(podium(tester), hasLength(3));
    expect(find.text('Down.'), findsOneWidget);

    adapter.routes[_own] = works;
    await tester.tap(find.text('Retry'));
    await settleIntern(tester);
    expect(find.text('You’re #2 with 168 karma.'), findsOneWidget);
  });

  testWidgets('a failed load says so, and Retry shows that it loads', (
    tester,
  ) async {
    final works = adapter.routes[_board]!;
    adapter.routes[_board] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.byType(ErrorRetryView), findsOneWidget);

    final reply = Completer<void>();
    adapter
      ..routes[_board] = works
      ..holds[_board] = reply.future;
    await tester.tap(find.text('Retry'));
    await settleIntern(tester);
    expect(find.text('Loading the board…'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);

    reply.complete();
    await settleIntern(tester);
    expect(podium(tester), hasLength(3));
  });

  testWidgets('a pull loads both again', (tester) async {
    await pump(tester);
    adapter
      ..routes[_own] = ((_) =>
          FakeResponse(200, internEnvelope({'rank': 1, 'karma': 1418})))
      ..routes[_board] = (_) => FakeResponse(200, internPageOf([intern(1)]));
    await pullToRefresh(tester, find.byType(CustomScrollView));
    expect(find.text('You’re #1 with 1,418 karma.'), findsOneWidget);
    expect(rows(tester).single.entry.name, 'Intern 1');
  });

  for (final route in [_board, _own]) {
    testWidgets('a pull keeps everything and says so when $route fails', (
      tester,
    ) async {
      await pump(tester);
      adapter.routes[route] = (_) => internRefusal('Down.', status: 500);
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(find.text('You’re #2 with 168 karma.'), findsOneWidget);
      expect(podium(tester), hasLength(3));
      expect(rows(tester), hasLength(2));
      expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
      await letToastLeave(tester);
    });
  }

  testWidgets('fits a small phone with twice the text size', (tester) async {
    answer([
      for (var rank = 1; rank <= 5; rank++)
        {
          ...intern(rank, karma: 12480),
          'full_name': 'Meenakshi Venkataraman',
          if (rank == 5) 'muid': 'arjun@mulearn',
        },
    ]);
    await pump(tester, size: const Size(360, 640), textScale: 2);
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(
      find.text('You · Meenakshi Venkataraman'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(tester.takeException(), isNull);
  });
}
