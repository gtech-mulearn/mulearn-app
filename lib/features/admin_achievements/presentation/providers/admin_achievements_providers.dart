import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/admin_achievements/data/admin_achievements_repository_provider.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/admin_achievement.dart';
import 'package:mulearn_app/features/admin_achievements/domain/entities/issued_achievement.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_achievements_providers.g.dart';

/// Every achievement, by name. The backend sends the whole catalogue in one
/// unpaged response (admins curate it, so it stays short); the screen
/// filters it on the phone and builds its rows lazily.
@Riverpod(retry: noRetry)
Future<List<AdminAchievement>> achievementCatalogue(Ref ref) async {
  final achievements = await ref
      .watch(adminAchievementsRepositoryProvider)
      .catalogue();
  return [...achievements]
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
}

/// The loaded log entries and how many there are in all.
typedef IssuedAchievementsView = ({
  PagedState<IssuedAchievement> paged,
  int count,
});

/// Issued achievements, newest first, page by page. Loads on open, on
/// pull-to-refresh and on scroll-to-end; nothing polls. No search: see
/// `AdminAchievementsRemoteDataSource.fetchIssuedLog`.
@Riverpod(retry: noRetry)
class IssuedAchievementsController extends _$IssuedAchievementsController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<IssuedAchievementsView> build() async {
    _pageIndex = 1;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(adminAchievementsRepositoryProvider)
        .issued(pageIndex: 1);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  /// Loads the next page, or retries it after a failure. Calls made while a
  /// page is in flight share that request.
  Future<void> loadMore() =>
      _inFlight ??= _loadNextPage().whenComplete(() => _inFlight = null);

  /// A reload dropped the page on its way: see [rowsAfterDroppedPage].
  Future<void> _afterDroppedPage() async {
    final rows = await rowsAfterDroppedPage(
      future,
      () => ref.mounted ? state : null,
    );
    if (rows != null && ref.mounted) state = AsyncData(rows);
  }

  Future<void> _loadNextPage() async {
    final current = state.value;
    // Not while page 1 (re)loads: the rows held are about to be replaced.
    if (state.isLoading || current == null || !current.paged.hasMore) {
      return;
    }
    final generation = _generation;
    state = AsyncData((
      paged: current.paged.copyWith(isLoadingMore: true, loadMoreError: null),
      count: current.count,
    ));
    final next = _pageIndex + 1;
    try {
      final page = await ref
          .read(adminAchievementsRepositoryProvider)
          .issued(pageIndex: next);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (e) => e.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more issued achievements failed',
        error: e,
        stackTrace: st,
      );
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// Award and revoke. Each success reloads the issued log; so does a refused
/// revoke, since the usual cause is the entry being gone already. Rethrows
/// the backend's error.
@riverpod
class AchievementActions extends _$AchievementActions {
  @override
  void build() {}

  Future<void> award({
    required String muid,
    required AdminAchievement achievement,
  }) => _run(
    () => ref
        .read(adminAchievementsRepositoryProvider)
        .award(muid: muid, achievementId: achievement.id),
  );

  Future<void> revoke(IssuedAchievement entry, {required String reason}) =>
      _run(
        () => ref
            .read(adminAchievementsRepositoryProvider)
            .revoke(entry, reason: reason),
        reloadOnRefusal: true,
      );

  Future<void> _run(
    Future<void> Function() action, {
    bool reloadOnRefusal = false,
  }) async {
    // Finish the reload even if the sheet or screen closes meanwhile.
    final link = ref.keepAlive();
    try {
      await action();
      ref.invalidate(issuedAchievementsControllerProvider);
    } on ApiException catch (e) {
      if (reloadOnRefusal && !e.isNetworkError) {
        ref.invalidate(issuedAchievementsControllerProvider);
      }
      rethrow;
    } finally {
      link.close();
    }
  }
}
