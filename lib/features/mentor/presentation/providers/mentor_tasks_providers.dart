import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/mentor/data/mentor_tasks_repository_provider.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_choices.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_draft.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_filter.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';
import 'package:mulearn_app/features/mentor/domain/repositories/mentor_tasks_repository.dart';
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

/// How many tasks the mentor proposed, how many of them the reviewer wants
/// changed and how many await approval.
typedef MentorTaskCounts = ({int all, int toChange, int pending});

/// For the hub. A mentor without tasks costs one request; the backend counts
/// one status at a time, so the others cost three.
@Riverpod(retry: noRetry)
Future<MentorTaskCounts> mentorTaskCounts(Ref ref) async {
  final tasks = ref.watch(mentorTasksRepositoryProvider);
  final all = await tasks.count();
  if (all == 0) return (all: 0, toChange: 0, pending: 0);
  final [toChange, pending] = await Future.wait([
    tasks.count(TaskRequestStatus.changesRequested),
    tasks.count(TaskRequestStatus.pending),
  ]);
  return (all: all, toChange: toChange, pending: pending);
}

/// One of the mentor's tasks, fresh from the backend.
@Riverpod(retry: noRetry)
Future<MentorTask> mentorTask(Ref ref, String id) =>
    ref.watch(mentorTasksRepositoryProvider).get(id);

/// What a task's group, type, level and skills are picked from.
@Riverpod(retry: noRetry)
Future<MentorTaskChoices> mentorTaskChoices(Ref ref) =>
    ref.watch(mentorTasksRepositoryProvider).choices();

/// What the form needs to open: the choices, and the task when it edits one.
/// Both as they are now, because the fields are filled in only once.
@Riverpod(retry: noRetry)
Future<({MentorTaskChoices choices, MentorTask? task})> mentorTaskForm(
  Ref ref,
  String? id,
) async {
  final choices = ref.watch(mentorTaskChoicesProvider.future);
  final task = id == null ? null : ref.watch(mentorTaskProvider(id).future);
  return (choices: await choices, task: await task);
}

/// Proposing, changing and deleting a task. Each reloads the lists and the
/// hub's counts, even if the screen closed meanwhile (keep-alive), and
/// returns the backend's message. Errors are thrown to the caller, which
/// shows them.
@riverpod
class MentorTaskActions extends _$MentorTaskActions {
  @override
  void build() {}

  /// Loads the lists and the hub's counts again: what they show of a task is
  /// out of date.
  void reloadLists() => ref
    ..invalidate(mentorTasksControllerProvider)
    ..invalidate(mentorTaskCountsProvider);

  Future<String> propose(MentorTaskDraft draft) =>
      _run((tasks) => tasks.propose(draft));

  /// Sends what differs from [before], [task] as the form opened. Not when
  /// a reviewer answered meanwhile: the backend takes an edit in any status,
  /// so it would take an approved task offline or wipe a note the mentor
  /// hasn't read. Nor when it would replace what someone else changed since
  /// [task] was loaded.
  Future<String> update(
    MentorTask task,
    MentorTaskDraft draft, {
    required MentorTaskDraft before,
    required MentorTaskChoices choices,
  }) => _run((tasks) async {
    try {
      final now = await tasks.get(task.id);
      final replaced = draft.replaces(
        before: before,
        then: MentorTaskDraft.of(task, choices),
        now: MentorTaskDraft.of(now, choices),
      );
      if (now.hasMovedOnSince(task) || replaced.isNotEmpty) {
        const why =
            'This changed while you were editing. Saving again replaces it.';
        throw ApiException(
          message: 'Not saved: this task changed while you were editing.',
          fieldErrors: {
            for (final field in replaced) field: const [why],
          },
        );
      }
      return await tasks.update(task.id, draft, before: before);
    } finally {
      // After a refusal too: show where the task is now.
      ref.invalidate(mentorTaskProvider(task.id));
    }
  });

  Future<String> delete(String id) => _run((tasks) async {
    try {
      return await tasks.delete(id);
    } on Object {
      // Usually an Admin decided on it meanwhile: show where it is now.
      ref.invalidate(mentorTaskProvider(id));
      rethrow;
    }
  });

  Future<String> _run(
    Future<String> Function(MentorTasksRepository tasks) call,
  ) async {
    final link = ref.keepAlive();
    try {
      return await call(ref.read(mentorTasksRepositoryProvider));
    } finally {
      reloadLists();
      link.close();
    }
  }
}
