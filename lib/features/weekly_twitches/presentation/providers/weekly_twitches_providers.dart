import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/weekly_twitches/data/weekly_twitches_data.dart';
import 'package:mulearn_app/features/weekly_twitches/domain/entities/twitch.dart';
import 'package:mulearn_app/features/weekly_twitches/domain/repositories/weekly_twitches_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'weekly_twitches_providers.g.dart';

@riverpod
WeeklyTwitchesRepository weeklyTwitchesRepository(Ref ref) =>
    WeeklyTwitchesRepositoryImpl(
      WeeklyTwitchesRemoteDataSource(ref.watch(dioProvider)),
    );

const _comingUp = {TwitchStatus.upcoming, TwitchStatus.ongoing};
const _past = {TwitchStatus.completed};

/// Today's and upcoming episodes of [show], soonest first, page by page.
/// The server orders them by date; rows loaded so far are kept in time
/// order, so two on one day read in the order they happen.
@Riverpod(retry: noRetry)
class TwitchesComingUp extends _$TwitchesComingUp {
  int _pageIndex = 1;
  final _inFlight = SingleFlight();

  /// By start time; ties keep the server's order.
  static List<TwitchEpisode> _byTime(List<TwitchEpisode> items) {
    final indexed = items.indexed.toList()
      ..sort((a, b) {
        final byTime = a.$2.startsAt.compareTo(b.$2.startsAt);
        return byTime != 0 ? byTime : a.$1.compareTo(b.$1);
      });
    return [for (final (_, e) in indexed) e];
  }

  @override
  Future<PagedState<TwitchEpisode>> build(TwitchShow show) async {
    _pageIndex = 1;
    _inFlight.reset();
    final page = await ref
        .watch(weeklyTwitchesRepositoryProvider)
        .episodes(show, statuses: _comingUp, soonestFirst: true);
    return PagedState(items: _byTime(page.items), hasMore: page.hasNext);
  }

  /// Loads the next page (or retries it); concurrent calls share one request.
  /// After a failed refresh, with older rows still showing, it reloads page
  /// 1 instead: it is the footer's retry then.
  Future<void> loadMore() async {
    if (state.hasError && !state.isLoading) return ref.invalidateSelf();
    return _nextPage();
  }

  Future<void> _nextPage() => _inFlight.run(
    () => _loadNextPage(
      ref,
      // Not while a refresh is on its way (its page 1 replaces these rows),
      // nor after one failed: these rows are then older than the cursor.
      get: () => state.isLoading || state.hasError ? null : state.value,
      set: (s) => state = AsyncData(s),
      what: 'coming-up episodes',
      next: _pageIndex + 1,
      fetch: (next) => ref
          .read(weeklyTwitchesRepositoryProvider)
          .episodes(
            show,
            statuses: _comingUp,
            soonestFirst: true,
            pageIndex: next,
          ),
      accepted: (next) => _pageIndex = next,
      order: _byTime,
    ),
  );
}

/// Past episodes of [show], newest first, page by page.
@Riverpod(retry: noRetry)
class TwitchesPast extends _$TwitchesPast {
  int _pageIndex = 1;
  final _inFlight = SingleFlight();

  @override
  Future<PagedState<TwitchEpisode>> build(TwitchShow show) async {
    _pageIndex = 1;
    _inFlight.reset();
    final page = await ref
        .watch(weeklyTwitchesRepositoryProvider)
        .episodes(show, statuses: _past);
    return PagedState(items: page.items, hasMore: page.hasNext);
  }

  /// Loads the next page (or retries it); concurrent calls share one request.
  /// After a failed refresh, with older rows still showing, it reloads page
  /// 1 instead: it is the footer's retry then.
  Future<void> loadMore() async {
    if (state.hasError && !state.isLoading) return ref.invalidateSelf();
    return _nextPage();
  }

  Future<void> _nextPage() => _inFlight.run(
    () => _loadNextPage(
      ref,
      // Not while a refresh is on its way (its page 1 replaces these rows),
      // nor after one failed: these rows are then older than the cursor.
      get: () => state.isLoading || state.hasError ? null : state.value,
      set: (s) => state = AsyncData(s),
      what: 'past episodes',
      next: _pageIndex + 1,
      fetch: (next) => ref
          .read(weeklyTwitchesRepositoryProvider)
          .episodes(show, statuses: _past, pageIndex: next),
      accepted: (next) => _pageIndex = next,
    ),
  );
}

/// The next page of an episode list: rows stay while it loads, and a
/// failure keeps them with the error so the footer can offer a retry.
/// The cursor moves to [next] (through [accepted]) only when the page is
/// shown: a page that lands after a refresh, or fails, leaves it alone.
Future<void> _loadNextPage(
  Ref ref, {
  required PagedState<TwitchEpisode>? Function() get,
  required void Function(PagedState<TwitchEpisode>) set,
  required String what,
  required int next,
  required Future<TwitchPage> Function(int pageIndex) fetch,
  required void Function(int pageIndex) accepted,
  List<TwitchEpisode> Function(List<TwitchEpisode>)? order,
}) async {
  final current = get();
  if (current == null || !current.hasMore) return;
  set(current.copyWith(isLoadingMore: true, loadMoreError: null));
  try {
    final page = await fetch(next);
    if (!ref.mounted) return;
    accepted(next);
    final items = mergeUniqueBy(current.items, page.items, (e) => e.id);
    set(
      PagedState(
        items: order == null ? items : order(items),
        hasMore: page.hasNext,
      ),
    );
  } on Object catch (e, st) {
    appLogger.w('Loading more $what failed', error: e, stackTrace: st);
    if (!ref.mounted) return;
    set(current.copyWith(isLoadingMore: false, loadMoreError: e));
  }
}

/// One episode (from a notification or a list row).
@Riverpod(retry: noRetry)
Future<TwitchEpisode> twitchEpisode(Ref ref, TwitchShow show, String id) =>
    ref.watch(weeklyTwitchesRepositoryProvider).episode(show, id);
