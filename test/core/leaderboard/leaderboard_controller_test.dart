import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/college_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/student_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/repositories/leaderboard_repository.dart';
import 'package:mulearn_app/core/leaderboard/leaderboard_providers.dart';
import 'package:mulearn_app/core/network/paging.dart';

typedef _Call = ({
  String board,
  bool monthly,
  String search,
  int pageIndex,
  bool fresh,
});

/// Answers each page with [students] / [colleges] and records every call.
class _Repo implements LeaderboardRepository {
  final calls = <_Call>[];
  Future<LeaderboardPage<StudentLeaderboardEntry>> Function(_Call call)?
  students;
  Future<LeaderboardPage<CollegeLeaderboardEntry>> Function(_Call call)?
  colleges;

  @override
  Future<LeaderboardPage<StudentLeaderboardEntry>> getStudentLeaderboard({
    required bool monthly,
    String search = '',
    int pageIndex = 1,
    bool fresh = false,
  }) {
    final call = (
      board: 'students',
      monthly: monthly,
      search: search,
      pageIndex: pageIndex,
      fresh: fresh,
    );
    calls.add(call);
    return students!(call);
  }

  @override
  Future<LeaderboardPage<CollegeLeaderboardEntry>> getCollegeLeaderboard({
    required bool monthly,
    String search = '',
    int pageIndex = 1,
    bool fresh = false,
  }) {
    final call = (
      board: 'colleges',
      monthly: monthly,
      search: search,
      pageIndex: pageIndex,
      fresh: fresh,
    );
    calls.add(call);
    return colleges!(call);
  }
}

StudentLeaderboardEntry _student(int rank) => StudentLeaderboardEntry(
  fullName: 'Student $rank',
  totalKarma: 1000 - rank,
  muid: 'student-$rank@mulearn',
  rank: rank,
);

/// Students [from]…[to] (ranks), [hasNext] when more follow.
LeaderboardPage<StudentLeaderboardEntry> _students(
  int from,
  int to, {
  bool hasNext = true,
}) => (items: [for (var r = from; r <= to; r++) _student(r)], hasNext: hasNext);

void main() {
  late _Repo repo;
  late ProviderContainer container;

  setUp(() {
    repo = _Repo();
    container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [leaderboardRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
  });

  final allTime = studentBoardProvider(monthly: false);

  Future<List<int?>> ranks(StudentBoardProvider board) async =>
      (await container.read(board.future)).items.map((e) => e.rank).toList();

  List<int?> shown(StudentBoardProvider board) =>
      container.read(board).requireValue.items.map((e) => e.rank).toList();

  test('opens on page 1 of the board asked for', () async {
    repo.students = (_) async => _students(1, 20);

    final board = studentBoardProvider(monthly: true, search: 'ann');
    container.listen(board, (_, __) {});

    expect(await ranks(board), hasLength(20));
    expect(repo.calls.single, (
      board: 'students',
      monthly: true,
      search: 'ann',
      pageIndex: 1,
      fresh: false,
    ));
    expect(container.read(board).requireValue.hasMore, isTrue);
  });

  test('loading more adds the next page, until the last one', () async {
    repo.students = (call) async => switch (call.pageIndex) {
      1 => _students(1, 20),
      2 => _students(21, 40),
      _ => _students(41, 45, hasNext: false),
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    await container.read(allTime.notifier).loadMore();
    await container.read(allTime.notifier).loadMore();

    expect(shown(allTime), [for (var r = 1; r <= 45; r++) r]);
    expect(container.read(allTime).requireValue.hasMore, isFalse);

    await container.read(allTime.notifier).loadMore();
    expect(repo.calls.map((c) => c.pageIndex), [1, 2, 3]);
  });

  test('someone sent again on the next page shows once', () async {
    repo.students = (call) async => call.pageIndex == 1
        ? _students(1, 20)
        // The board moved: #20 slipped to the top of page 2.
        : _students(20, 39);
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    await container.read(allTime.notifier).loadMore();

    final muids = container.read(allTime).requireValue.items.map((e) => e.muid);
    expect(muids, hasLength(39));
    expect(muids.toSet(), hasLength(39));
  });

  test('two calls at once ask for the next page once', () async {
    final page2 = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    repo.students = (call) =>
        call.pageIndex == 1 ? Future.value(_students(1, 20)) : page2.future;
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    final notifier = container.read(allTime.notifier);
    final first = notifier.loadMore();
    final second = notifier.loadMore();
    expect(container.read(allTime).requireValue.isLoadingMore, isTrue);
    page2.complete(_students(21, 40));
    await Future.wait([first, second]);

    expect(repo.calls.where((c) => c.pageIndex == 2), hasLength(1));
    expect(shown(allTime), hasLength(40));
  });

  test('a page that fails keeps the rows, and Try again loads it', () async {
    var fail = true;
    repo.students = (call) async {
      if (call.pageIndex == 2 && fail) throw Exception('offline');
      return call.pageIndex == 1 ? _students(1, 20) : _students(21, 40);
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    await container.read(allTime.notifier).loadMore();
    final failed = container.read(allTime).requireValue;
    expect(failed.items, hasLength(20));
    expect(failed.loadMoreError, isNotNull);
    expect(failed.isLoadingMore, isFalse);

    fail = false;
    await container.read(allTime.notifier).loadMore();
    final loaded = container.read(allTime).requireValue;
    expect(loaded.items, hasLength(40));
    expect(loaded.loadMoreError, isNull);
  });

  test('pull to refresh reads past the kept copy, page 2 too', () async {
    repo.students = (call) async =>
        call.pageIndex == 1 ? _students(1, 20) : _students(21, 40);
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    await container.read(allTime.notifier).loadMore();
    await container.read(allTime.notifier).refresh();
    expect(shown(allTime), hasLength(20), reason: 'back to the first page');
    await container.read(allTime.notifier).loadMore();

    expect(repo.calls.map((c) => (c.pageIndex, c.fresh)), [
      (1, false),
      (2, false),
      (1, true),
      (2, true),
    ]);
  });

  test('load more after a refresh does not wait on an old page', () async {
    final oldPage2 = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    repo.students = (call) => switch ((call.pageIndex, call.fresh)) {
      (2, false) => oldPage2.future,
      (2, true) => Future.value(_students(21, 40)),
      _ => Future.value(_students(1, 20)),
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    unawaited(container.read(allTime.notifier).loadMore());
    await container.read(allTime.notifier).refresh();
    await container.read(allTime.notifier).loadMore();

    expect(shown(allTime), hasLength(40));
    oldPage2.complete(_students(21, 40));
  });

  test('a reload overtaken by another does not move the paging', () async {
    final overtaken = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    var firstPages = 0;
    repo.students = (call) {
      if (call.pageIndex > 1) {
        final from = (call.pageIndex - 1) * 20 + 1;
        return Future.value(_students(from, from + 19));
      }
      return ++firstPages == 2
          ? overtaken.future
          : Future.value(_students(1, 20));
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    container
      ..invalidate(allTime)
      ..read(allTime)
      ..invalidate(allTime);
    await container.read(allTime.future);
    await container.read(allTime.notifier).loadMore();
    overtaken.complete(_students(1, 20));
    await Future<void>.delayed(Duration.zero);
    await container.read(allTime.notifier).loadMore();

    expect(repo.calls.map((c) => c.pageIndex).skip(3), [2, 3]);
  });

  test('a rebuild of a board already shown asks the server', () async {
    repo.students = (call) async =>
        call.pageIndex == 1 ? _students(1, 20) : _students(21, 40);
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    // keepRecent rebuilds a board left too long: the device's copy is as old.
    container.invalidate(allTime);
    await container.read(allTime.future);
    await container.read(allTime.notifier).loadMore();

    expect(repo.calls.map((c) => (c.pageIndex, c.fresh)), [
      (1, false),
      (1, true),
      (2, true),
    ]);
  });

  test('Try again after a first load that failed uses the kept copy', () async {
    var down = true;
    repo.students = (_) async {
      if (down) throw Exception('offline');
      return _students(1, 20);
    };
    container.listen(allTime, (_, __) {});
    await expectLater(container.read(allTime.future), throwsException);

    down = false;
    container.invalidate(allTime);
    await container.read(allTime.future);

    expect(repo.calls.map((c) => c.fresh), [false, false]);
  });

  test('a page that lands after a refresh is dropped', () async {
    final stalePage = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    var refreshed = false;
    repo.students = (call) {
      if (call.pageIndex == 2) return stalePage.future;
      return Future.value(
        refreshed ? _students(1, 20, hasNext: false) : _students(1, 20),
      );
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    final loading = container.read(allTime.notifier).loadMore();
    refreshed = true;
    await container.read(allTime.notifier).refresh();
    stalePage.complete(_students(21, 40));
    await loading;

    final state = container.read(allTime).requireValue;
    expect(state.items, hasLength(20));
    expect(state.hasMore, isFalse);
    expect(state.isLoadingMore, isFalse);
  });

  test('a refresh that fails says so and keeps the rows', () async {
    var down = false;
    repo.students = (_) async {
      if (down) throw Exception('offline');
      return _students(1, 20);
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    down = true;
    await expectLater(
      container.read(allTime.notifier).refresh(),
      throwsException,
    );

    expect(container.read(allTime).value?.items, hasLength(20));
  });

  test('a refresh that fails keeps the paging where it was', () async {
    var down = false;
    repo.students = (call) async {
      if (down && call.pageIndex == 1) throw Exception('offline');
      final from = (call.pageIndex - 1) * 20 + 1;
      return _students(from, from + 19);
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);
    final notifier = container.read(allTime.notifier);
    await notifier.loadMore();
    await notifier.loadMore();

    down = true;
    await expectLater(notifier.refresh(), throwsException);
    await notifier.loadMore();

    expect(shown(allTime), [for (var r = 1; r <= 80; r++) r]);
    expect(repo.calls.last, (
      board: 'students',
      monthly: false,
      search: '',
      pageIndex: 4,
      fresh: false,
    ), reason: 'page 4 follows the three shown, from the same copy');
  });

  test('a page on its way when a refresh fails still lands', () async {
    final page2 = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    var down = false;
    repo.students = (call) {
      if (call.pageIndex == 2) return page2.future;
      if (down) return Future.error(Exception('offline'));
      return Future.value(_students(1, 20));
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    final loading = container.read(allTime.notifier).loadMore();
    down = true;
    await expectLater(
      container.read(allTime.notifier).refresh(),
      throwsException,
    );
    page2.complete(_students(21, 40));
    await loading;

    final state = container.read(allTime).requireValue;
    expect(state.items, hasLength(40));
    expect(state.isLoadingMore, isFalse);
  });

  test('load more while the board loads again waits for page 1', () async {
    var page1 = Completer<LeaderboardPage<StudentLeaderboardEntry>>()
      ..complete(_students(1, 20));
    repo.students = (call) =>
        call.pageIndex == 1 ? page1.future : Future.value(_students(21, 40));
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);
    await container.read(allTime.notifier).loadMore();

    page1 = Completer();
    container
      ..invalidate(allTime)
      ..read(allTime);
    await container.read(allTime.notifier).loadMore();
    expect(
      repo.calls.where((c) => c.pageIndex == 2),
      hasLength(1),
      reason: 'no page 2 for a board whose page 1 is not in yet',
    );

    page1.complete(_students(1, 20));
    await container.read(allTime.future);
    expect(shown(allTime), hasLength(20));
    await container.read(allTime.notifier).loadMore();
    expect(shown(allTime), hasLength(40));
  });

  test('pull to refresh while the board loads waits for it', () async {
    final page1 = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    repo.students = (_) => page1.future;
    container
      ..listen(allTime, (_, __) {})
      ..read(allTime);

    var done = false;
    final refreshing = container
        .read(allTime.notifier)
        .refresh()
        .whenComplete(() => done = true);
    await Future<void>.delayed(Duration.zero);
    expect(done, isFalse);

    page1.complete(_students(1, 20));
    await refreshing;
    expect(repo.calls, hasLength(1));
    expect(shown(allTime), hasLength(20));
  });

  test('a refresh overtaken by a reload is dropped', () async {
    final refreshed = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    var calls = 0;
    repo.students = (_) => switch (++calls) {
      1 => Future.value(_students(1, 20)),
      2 => refreshed.future,
      _ => Future.value(_students(1, 5, hasNext: false)),
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);

    final refreshing = container.read(allTime.notifier).refresh();
    container.invalidate(allTime);
    await container.read(allTime.future);
    refreshed.complete(_students(1, 20));
    await refreshing;

    expect(shown(allTime), [1, 2, 3, 4, 5]);
  });

  test('a refresh that lands after the board is gone does nothing', () async {
    final own = ProviderContainer(
      retry: (_, __) => null,
      overrides: [leaderboardRepositoryProvider.overrideWithValue(repo)],
    );
    final refreshed = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    var calls = 0;
    repo.students = (_) =>
        ++calls == 1 ? Future.value(_students(1, 20)) : refreshed.future;
    own.listen(allTime, (_, __) {});
    await own.read(allTime.future);

    final refreshing = own.read(allTime.notifier).refresh();
    own.dispose();
    refreshed.complete(_students(1, 20));

    await expectLater(refreshing, completes);
  });

  test('a reload that fails while a page loads leaves a retry, not a '
      'spinner', () async {
    final page3 = Completer<LeaderboardPage<StudentLeaderboardEntry>>();
    var down = false;
    repo.students = (call) {
      if (call.pageIndex == 3) return page3.future;
      if (down) return Future.error(Exception('offline'));
      final from = (call.pageIndex - 1) * 20 + 1;
      return Future.value(_students(from, from + 19));
    };
    container.listen(allTime, (_, __) {});
    await container.read(allTime.future);
    await container.read(allTime.notifier).loadMore();
    final loading = container.read(allTime.notifier).loadMore();
    expect(container.read(allTime).requireValue.isLoadingMore, isTrue);

    down = true;
    container.invalidate(allTime);
    await expectLater(container.read(allTime.future), throwsException);
    page3.complete(_students(41, 60));
    await loading;

    final failed = shownPaged(container.read(allTime))!;
    expect(failed.items, hasLength(40), reason: 'the rows stay');
    expect(failed.isLoadingMore, isFalse);
    expect(failed.loadMoreError, isException);

    // Its retry is page 1 again, from the server, not page 3; a second tap
    // while that loads asks for nothing more.
    down = false;
    final retry = container.read(allTime.notifier).loadMore();
    await container.read(allTime.notifier).loadMore();
    await retry;
    expect(repo.calls.skip(4).map((c) => (c.pageIndex, c.fresh)), [(1, true)]);
    expect(shown(allTime), hasLength(20));
    expect(shownPaged(container.read(allTime))!.loadMoreError, isNull);
  });

  test('the college board pages by college, keeping each rank', () async {
    CollegeLeaderboardEntry college(int rank, {String? id}) =>
        CollegeLeaderboardEntry(
          id: id ?? 'c$rank',
          title: 'College $rank',
          totalStudents: 10,
          totalKarma: 1000 - rank,
          rank: rank,
        );
    repo.colleges = (call) async => call.pageIndex == 1
        ? (items: [college(1), college(2)], hasNext: true)
        : (items: [college(2), college(3)], hasNext: false);
    final board = collegeBoardProvider(monthly: false, search: 'col');
    container.listen(board, (_, __) {});
    await container.read(board.future);

    await container.read(board.notifier).loadMore();

    final rows = container.read(board).requireValue.items;
    expect(rows.map((e) => e.rank), [1, 2, 3]);
    expect(repo.calls.map((c) => (c.board, c.search, c.pageIndex)), [
      ('colleges', 'col', 1),
      ('colleges', 'col', 2),
    ]);
  });

  test('the college board retries a failed reload from page 1', () async {
    var down = false;
    repo.colleges = (call) async {
      if (down) throw Exception('offline');
      return (
        items: [
          CollegeLeaderboardEntry(
            id: 'c${call.pageIndex}',
            title: 'College ${call.pageIndex}',
            totalStudents: 10,
            totalKarma: 100,
            rank: call.pageIndex,
          ),
        ],
        hasNext: true,
      );
    };
    final board = collegeBoardProvider(monthly: false);
    container.listen(board, (_, __) {});
    await container.read(board.future);
    await container.read(board.notifier).loadMore();

    down = true;
    container.invalidate(board);
    await expectLater(container.read(board.future), throwsException);
    down = false;
    await container.read(board.notifier).loadMore();

    expect(repo.calls.map((c) => c.pageIndex), [1, 2, 1, 1]);
    expect(container.read(board).requireValue.items, hasLength(1));
  });
}
