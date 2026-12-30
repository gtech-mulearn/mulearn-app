import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/mentor/data/mentor_tasks_repository_provider.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_filter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mentor_tasks_providers.g.dart';

/// The mentor's tasks matching a filter, page by page, with the total the
/// backend reports.
typedef MentorTasksView = ({PagedState<MentorTask> paged, int count});

@Riverpod(retry: noRetry)
class MentorTasksController extends _$MentorTasksController {
  int _pageIndex = 1;
  final _inFlight = SingleFlight();

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<MentorTasksView> build(MentorTaskFilter filter) async {
    ref.keepRecent();
    _pageIndex = 1;
    _inFlight.reset();
    _generation++;
    stopWaitingForDroppedPage(state, (rows) => state = rows);
    final page = await ref
        .watch(mentorTasksRepositoryProvider)
        .list(pageIndex: 1, filter: filter);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  Future<void> loadMore() => _inFlight.run(_loadNextPage);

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
          .read(mentorTasksRepositoryProvider)
          .list(pageIndex: next, filter: filter);
      if (!ref.mounted || generation != _generation) return;
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (t) => t.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w('Loading more mentor tasks failed', error: e, stackTrace: st);
      if (!ref.mounted || generation != _generation) return;
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// One of the mentor's tasks, fresh from the backend.
@Riverpod(retry: noRetry)
Future<MentorTask> mentorTask(Ref ref, String id) =>
    ref.watch(mentorTasksRepositoryProvider).get(id);

/// Deletes a task and reloads the lists, even if the screen closed
/// meanwhile (keep-alive). Errors are thrown to the caller, which shows
/// them.
@riverpod
class MentorTaskActions extends _$MentorTaskActions {
  @override
  void build() {}

  /// Returns the backend's message.
  Future<String> delete(String id) async {
    final link = ref.keepAlive();
    try {
      return await ref.read(mentorTasksRepositoryProvider).delete(id);
    } on Object {
      // Usually an Admin decided on it meanwhile: show where it is now.
      ref.invalidate(mentorTaskProvider(id));
      rethrow;
    } finally {
      ref.invalidate(mentorTasksControllerProvider);
      link.close();
    }
  }
}
