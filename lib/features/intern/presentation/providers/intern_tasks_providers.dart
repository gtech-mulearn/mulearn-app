import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/intern/data/intern_repositories.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_filter.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_submission.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_tasks_repository.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_changes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_tasks_providers.g.dart';

/// All the intern's tasks, as the page of them starts. Whatever else needs
/// them reads this list, so that they are loaded once and say the same.
final allInternTasksProvider = internTasksControllerProvider(
  const InternTaskFilter.all(),
);

/// The intern's tasks a filter lets through, page by page.
@Riverpod(retry: noRetry)
class InternTasksController extends _$InternTasksController
    with PagedRowsNotifier<InternTask> {
  @override
  Future<PagedRows<InternTask>> build(InternTaskFilter filter) {
    ref
      ..keepRecent()
      ..watch(internTasksRepositoryProvider);
    return loadRows();
  }

  @override
  Future<InternPage<InternTask>> fetchPage(int pageIndex) => ref
      .read(internTasksRepositoryProvider)
      .list(pageIndex: pageIndex, filter: filter);

  @override
  Object idOf(InternTask row) => row.id;
}

/// One of the intern's tasks, fresh from the backend, and what the intern
/// does with it. Each change reloads the lists, even if the screen closed
/// meanwhile (keep-alive). Errors are thrown to the caller, which shows
/// them.
@Riverpod(retry: noRetry)
class InternTaskController extends _$InternTaskController {
  @override
  Future<InternTask> build(String id) =>
      ref.watch(internTasksRepositoryProvider).get(id);

  /// Marks the task as [status], in progress or on hold. Nothing else about
  /// it changes, so it isn't loaded again. Unless it was just loading: that
  /// answer may be from before.
  Future<void> setStatus(InternTaskStatus status) => _change((tasks) async {
    await tasks.setStatus(id, status);
    if (!ref.mounted) return;
    final loads = state.isLoading;
    if (state.value case final task?) {
      state = AsyncData(task.copyWith(status: status));
    }
    if (loads) ref.invalidateSelf();
  });

  /// Hands the task in.
  Future<void> submit(TaskSubmission submission) => _change((tasks) async {
    await tasks.submit(id, submission);
    if (ref.mounted) ref.invalidateSelf();
  });

  /// Replaces what was handed in.
  Future<void> editSubmission(TaskSubmission submission) =>
      _change((tasks) async {
        await tasks.editSubmission(id, submission);
        if (ref.mounted) ref.invalidateSelf();
      });

  Future<void> _change(
    Future<void> Function(InternTasksRepository tasks) call,
  ) async {
    final link = ref.keepAlive();
    try {
      await call(ref.read(internTasksRepositoryProvider));
    } on Object {
      // Often the Lead did something with it meanwhile: show where it is.
      if (ref.mounted) ref.invalidateSelf();
      rethrow;
    } finally {
      if (ref.mounted) {
        ref.invalidate(internTasksControllerProvider);
        ref.read(internChangesProvider.notifier).add();
      }
      link.close();
    }
  }
}

/// The task for its submit form: as it is now, not as the page below last
/// saw it, because the fields are filled in only once.
@Riverpod(retry: noRetry)
Future<InternTask> internTaskForm(Ref ref, String id) =>
    ref.watch(internTaskControllerProvider(id).future);
