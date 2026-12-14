import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/team/domain/entities/activity_entry.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'activity_log_controller.g.dart';

/// The team activity log, page by page, for one [action] filter (`null` is
/// every action), narrowed to one [actor] (a μID) and to the UTC days
/// [from] and [to] (`YYYY-MM-DD`) when given. Loads on open, on
/// pull-to-refresh and on scroll-to-end; nothing polls.
@Riverpod(retry: noRetry)
class ActivityLogController extends _$ActivityLogController {
  int _page = 1;
  final _inFlight = SingleFlight();

  /// Bumped by every (re)load from page 1. A page reply for an older
  /// generation is dropped, so it can't put back what a refresh replaced.
  int _generation = 0;

  @override
  Future<PagedState<ActivityEntry>> build(
    String? action, {
    String? actor,
    String? from,
    String? to,
  }) async {
    _page = 1;
    _inFlight.reset();
    _generation++;
    final page = await ref
        .watch(teamRepositoryProvider)
        .activity(1, action: action, actor: actor, from: from, to: to);
    return PagedState(items: page.items, hasMore: page.hasNext);
  }

  /// Refetches page 1. On failure the loaded items stay and the error is
  /// rethrown (pull-to-refresh shows it as a toast).
  Future<void> refresh() async {
    final generation = ++_generation;
    final page = await ref
        .read(teamRepositoryProvider)
        .activity(1, action: action, actor: actor, from: from, to: to);
    if (!ref.mounted || generation != _generation) return;
    // A page asked for while this ran counted from the old list: drop it.
    _generation++;
    _page = 1;
    state = AsyncData(PagedState(items: page.items, hasMore: page.hasNext));
  }

  /// Loads the next page, or retries it after a failure. Calls made while a
  /// page is in flight share that request.
  Future<void> loadMore() => _inFlight.run(_loadNextPage);

  Future<void> _loadNextPage() async {
    final current = state.value;
    if (current == null || !current.hasMore) return;
    state = AsyncData(
      current.copyWith(isLoadingMore: true, loadMoreError: null),
    );
    final generation = _generation;
    final next = _page + 1;
    try {
      final page = await ref
          .read(teamRepositoryProvider)
          .activity(next, action: action, actor: actor, from: from, to: to);
      if (!_stillCurrent(generation)) return;
      _page = next;
      state = AsyncData(
        PagedState(
          items: mergeUniqueBy(state.value!.items, page.items, (e) => e.id),
          hasMore: page.hasNext,
        ),
      );
    } on Object catch (e, st) {
      appLogger.w('Loading more activity failed', error: e, stackTrace: st);
      if (!_stillCurrent(generation)) return;
      state = AsyncData(
        state.value!.copyWith(isLoadingMore: false, loadMoreError: e),
      );
    }
  }

  /// Whether a reply started in [generation] may still be applied. When not,
  /// the loading flag it set is cleared from whatever is shown now.
  bool _stillCurrent(int generation) {
    if (!ref.mounted) return false;
    final latest = state.value;
    if (latest == null) return false;
    if (generation == _generation) return true;
    if (latest.isLoadingMore) {
      state = AsyncData(latest.copyWith(isLoadingMore: false));
    }
    return false;
  }
}
