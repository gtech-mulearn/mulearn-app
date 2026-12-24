import 'package:mulearn_app/core/leaderboard/data/datasources/leaderboard_remote_datasource.dart';
import 'package:mulearn_app/core/leaderboard/data/repositories/leaderboard_repository_impl.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/college_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/student_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/repositories/leaderboard_repository.dart';
import 'package:mulearn_app/core/network/cache_config.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/storage/cache_store_provider.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'leaderboard_providers.g.dart';

@riverpod
LeaderboardRemoteDataSource leaderboardRemoteDataSource(Ref ref) =>
    LeaderboardRemoteDataSource(
      ref.watch(dioProvider),
      CacheConfig.leaderboard(
        ref.watch(cacheStoreProvider),
        ref.watch(cacheScopeProvider),
      ),
    );

/// The leaderboard read model (rules.md §2). Presentation depends on the
/// [LeaderboardRepository] contract.
@riverpod
LeaderboardRepository leaderboardRepository(Ref ref) =>
    LeaderboardRepositoryImpl(ref.watch(leaderboardRemoteDataSourceProvider));

/// Loads a board page after page.
///
/// A failed "load more" keeps what is shown. A page that arrives after the
/// board started again (a refresh, a reload) is dropped, so it can't land
/// on the new first page. Pull to refresh swaps the board only once the
/// new first page is in: if it fails, the board and its paging stay as
/// they were.
mixin _BoardPager<T> {
  int _pageIndex = 1;
  int _generation = 0;
  bool _fresh = false;
  final _inFlight = SingleFlight();

  /// Page [pageIndex] of this board and search; [fresh] skips the copy
  /// kept on the device.
  Future<LeaderboardPage<T>> fetch(int pageIndex, {required bool fresh});

  /// What makes a row the same row on another page: a board that moved
  /// between two pages can send someone twice.
  Object key(T row);

  AsyncValue<PagedState<T>> get current;
  set current(AsyncValue<PagedState<T>> value);
  bool get alive;

  /// The board as it stands now, once loaded.
  Future<PagedState<T>> get loaded;

  /// Builds the board again from its first page.
  void restart();

  /// The first page; call from build. A rebuild of a board already shown
  /// (kept too long, see [KeepRecentResults.keepRecent]) asks the server,
  /// as the copy on the device would be just as old.
  Future<PagedState<T>> first() async {
    final fresh = current.hasValue;
    final generation = ++_generation;
    _inFlight.reset();
    final page = await fetch(1, fresh: fresh);
    if (generation == _generation) {
      _pageIndex = 1;
      _fresh = fresh;
    }
    return PagedState(items: page.items, hasMore: page.hasNext);
  }

  /// Pull to refresh: the first page again from the server, not the copy
  /// kept on the device, and later pages likewise. Throws if it fails;
  /// what is shown stays.
  Future<void> refresh() async {
    if (current.isLoading) {
      await loaded;
      return;
    }
    final generation = _generation;
    final page = await fetch(1, fresh: true);
    if (!alive || generation != _generation) return;
    _generation++;
    _inFlight.reset();
    _pageIndex = 1;
    _fresh = true;
    current = AsyncData(PagedState(items: page.items, hasMore: page.hasNext));
  }

  /// Loads the next page (or retries it); concurrent calls share one request.
  /// After the first page failed to load again (see [shownPaged]), it loads
  /// that page again instead.
  Future<void> loadMore() {
    if (current.hasError && !current.isLoading) {
      restart();
      return loaded.then((_) {}, onError: (Object _) {});
    }
    return _inFlight.run(_next);
  }

  Future<void> _next() async {
    // While the board loads again its first page decides what comes next.
    if (current.isLoading) return;
    final now = current.value;
    if (now == null || !now.hasMore) return;
    final generation = _generation;
    bool stale() => !alive || generation != _generation;
    current = AsyncData(now.copyWith(isLoadingMore: true, loadMoreError: null));
    final next = _pageIndex + 1;
    try {
      final page = await fetch(next, fresh: _fresh);
      if (stale()) return;
      _pageIndex = next;
      current = AsyncData(
        PagedState(
          items: mergeUniqueBy(now.items, page.items, key),
          hasMore: page.hasNext,
        ),
      );
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more of a leaderboard failed',
        error: e,
        stackTrace: st,
      );
      if (stale()) return;
      current = AsyncData(now.copyWith(isLoadingMore: false, loadMoreError: e));
    }
  }
}

/// The student board, all time or this month, page by page; with a
/// [search], only the students whose name or μID matches, each at their
/// rank on the whole board. Each is kept for a while once seen.
@Riverpod(retry: noRetry)
class StudentBoard extends _$StudentBoard
    with _BoardPager<StudentLeaderboardEntry> {
  @override
  Future<PagedState<StudentLeaderboardEntry>> build({
    required bool monthly,
    String search = '',
  }) {
    ref
      ..keepRecent()
      ..watch(leaderboardRepositoryProvider);
    return first();
  }

  @override
  Future<LeaderboardPage<StudentLeaderboardEntry>> fetch(
    int pageIndex, {
    required bool fresh,
  }) => ref
      .read(leaderboardRepositoryProvider)
      .getStudentLeaderboard(
        monthly: monthly,
        search: search,
        pageIndex: pageIndex,
        fresh: fresh,
      );

  @override
  Object key(StudentLeaderboardEntry row) => row.muid ?? row;

  @override
  AsyncValue<PagedState<StudentLeaderboardEntry>> get current => state;
  @override
  set current(AsyncValue<PagedState<StudentLeaderboardEntry>> value) =>
      state = value;
  @override
  bool get alive => ref.mounted;
  @override
  Future<PagedState<StudentLeaderboardEntry>> get loaded => future;
  @override
  void restart() => ref.invalidateSelf();
}

/// The college board, all time or this month, page by page; with a
/// [search], only the colleges whose name or code matches, each at its
/// rank on the whole board. Each is kept for a while once seen.
@Riverpod(retry: noRetry)
class CollegeBoard extends _$CollegeBoard
    with _BoardPager<CollegeLeaderboardEntry> {
  @override
  Future<PagedState<CollegeLeaderboardEntry>> build({
    required bool monthly,
    String search = '',
  }) {
    ref
      ..keepRecent()
      ..watch(leaderboardRepositoryProvider);
    return first();
  }

  @override
  Future<LeaderboardPage<CollegeLeaderboardEntry>> fetch(
    int pageIndex, {
    required bool fresh,
  }) => ref
      .read(leaderboardRepositoryProvider)
      .getCollegeLeaderboard(
        monthly: monthly,
        search: search,
        pageIndex: pageIndex,
        fresh: fresh,
      );

  @override
  Object key(CollegeLeaderboardEntry row) => row.id ?? row;

  @override
  AsyncValue<PagedState<CollegeLeaderboardEntry>> get current => state;
  @override
  set current(AsyncValue<PagedState<CollegeLeaderboardEntry>> value) =>
      state = value;
  @override
  bool get alive => ref.mounted;
  @override
  Future<PagedState<CollegeLeaderboardEntry>> get loaded => future;
  @override
  void restart() => ref.invalidateSelf();
}
