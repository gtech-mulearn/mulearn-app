import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/admin_tasks/data/admin_tasks_repository_provider.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task_filter.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_changes.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_choices.dart';
import 'package:mulearn_app/features/admin_tasks/domain/repositories/admin_tasks_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_tasks_providers.g.dart';

/// The tasks matching a filter, page by page, with the total the backend
/// reports.
typedef AdminTasksView = ({PagedState<AdminTaskRow> paged, int count});

@Riverpod(retry: noRetry)
class AdminTasksController extends _$AdminTasksController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<AdminTasksView> build(AdminTaskFilter filter) async {
    ref.keepRecent();
    _pageIndex = 1;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(adminTasksRepositoryProvider)
        .list(pageIndex: 1, filter: filter);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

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
          .read(adminTasksRepositoryProvider)
          .list(pageIndex: next, filter: filter);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (t) => t.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w('Loading more tasks failed', error: e, stackTrace: st);
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// One task, fresh from the backend.
@Riverpod(retry: noRetry)
Future<AdminTask> adminTask(Ref ref, String id) =>
    ref.watch(adminTasksRepositoryProvider).get(id);

/// The interest groups, types and levels a task picks from. Kept for a
/// little while, so going from task to task doesn't fetch them each time.
@Riverpod(retry: noRetry)
Future<TaskChoices> adminTaskChoices(Ref ref) {
  ref.keepRecent();
  return ref.watch(adminTasksRepositoryProvider).choices();
}

/// Saving and activating. Each reloads the task's page and the list
/// afterwards, after a refusal too: the usual cause is that someone else
/// changed it first.
@riverpod
class AdminTaskActions extends _$AdminTaskActions {
  @override
  void build() {}

  Future<void> save(String id, TaskChanges changes) =>
      _run(id, (r) => r.update(id, changes));

  Future<void> setActive(String id, {required bool active}) =>
      _run(id, (r) => r.setActive(id, active: active));

  Future<void> _run(
    String id,
    Future<void> Function(AdminTasksRepository r) action,
  ) async {
    final link = ref.keepAlive();
    try {
      await action(ref.read(adminTasksRepositoryProvider));
    } finally {
      ref
        ..invalidate(adminTaskProvider(id))
        ..invalidate(adminTasksControllerProvider);
      link.close();
    }
  }
}
