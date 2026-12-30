import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_tasks_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_task_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_filter.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_submission.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_tasks_repository.dart';

class InternTasksRepositoryImpl implements InternTasksRepository {
  const InternTasksRepositoryImpl(this._remote);

  final InternTasksRemoteDataSource _remote;

  @override
  Future<InternPage<InternTask>> list({
    required int pageIndex,
    required InternTaskFilter filter,
  }) => internCall(() async {
    final search = switch (filter) {
      AllInternTasks() => '',
      InternTasksWithStatus(:final status) => status.wire,
      InternTasksMatching(:final text) => text.trim(),
    };
    final page = internPage(
      await _remote.fetchPage({
        ...PageIndexPaging.query(pageIndex),
        'all': true,
        // Without one, rows can move between pages.
        'sortBy': '-created_at',
        if (search.isNotEmpty) 'search': search,
      }),
      (json) => InternTaskDto.fromJson(json).toDomain(),
      what: 'intern task',
    );
    return switch (filter) {
      // The search also finds the word in a title.
      InternTasksWithStatus(:final status) => (
        items: [
          for (final task in page.items)
            if (task.status == status) task,
        ],
        hasNext: page.hasNext,
        count: page.count,
      ),
      _ => page,
    };
  });

  @override
  Future<InternTask> get(String id) => internItem(
    () async => InternTaskDto.fromJson(await _remote.fetchOne(id)).toDomain(),
  );

  @override
  Future<void> setStatus(String id, InternTaskStatus status) =>
      internCall(() => _remote.change(id, {'status': status.wire}));

  @override
  Future<void> submit(String id, TaskSubmission submission) => internCall(
    () => _remote.change(id, {
      'status': InternTaskStatus.waitingForReview.wire,
      ..._json(submission),
    }),
  );

  @override
  Future<void> editSubmission(String id, TaskSubmission submission) =>
      internCall(() => _remote.change(id, _json(submission)));

  static Map<String, Object> _json(TaskSubmission submission) {
    final TaskSubmission(:link, :lateReason) = submission.trimmed;
    return {
      TaskSubmission.linkField: link,
      // The backend ignores an empty one.
      if (lateReason.isNotEmpty) TaskSubmission.lateReasonField: lateReason,
    };
  }
}
