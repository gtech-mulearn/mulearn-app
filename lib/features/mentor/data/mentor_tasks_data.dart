import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/mentor/data/dtos/mentor_task_dto.dart';
import 'package:mulearn_app/features/mentor/data/parse_choices.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_choices.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_draft.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_task_filter.dart';
import 'package:mulearn_app/features/mentor/domain/entities/task_request_status.dart';
import 'package:mulearn_app/features/mentor/domain/repositories/mentor_tasks_repository.dart';

/// `api/dashboard/mentor/task_views.py` on `dev`, and the lists a task picks
/// from. The interest groups are [MentorPaths.igDropdown].
abstract final class MentorTaskPaths {
  const MentorTaskPaths._();

  /// `GET ?approval_status&search&sortBy&pageIndex&perPage`: the caller's own
  /// tasks, as `{data, pagination}`; `POST` a new one.
  static const String tasks = '/api/v1/dashboard/mentor/tasks/';

  /// `GET` and `PUT` one of the caller's tasks; `DELETE` one that still
  /// waits.
  static String task(String id) => '$tasks$id/';

  /// `GET` `[{id, title}]`.
  static const String types = '/api/v1/dashboard/task/task-types/';

  /// `GET` `[{id, name, level_order}]`, in order.
  static const String levels = '/api/v1/dashboard/task/level/';

  /// `GET` `[{id, name, code}]`: every active skill, by name.
  static const String skills = '/api/v1/dashboard/skill/dropdown/';
}

class MentorTasksRemoteDataSource {
  const MentorTasksRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchPage(Map<String, Object> query) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(MentorTaskPaths.tasks, queryParameters: query),
      );

  Future<Map<String, dynamic>> fetchOne(String id) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(MentorTaskPaths.task(id)),
      );

  Future<List<dynamic>> fetchList(String path) async =>
      ApiEnvelope.unwrapList(await _dio.get<dynamic>(path));

  Future<String?> create(Map<String, Object?> body) async =>
      ApiEnvelope.unwrapMessage(
        await _dio.post<dynamic>(MentorTaskPaths.tasks, data: body),
      );

  Future<String?> update(String id, Map<String, Object?> body) async =>
      ApiEnvelope.unwrapMessage(
        await _dio.put<dynamic>(MentorTaskPaths.task(id), data: body),
      );

  Future<String?> delete(String id) async => ApiEnvelope.unwrapMessage(
    await _dio.delete<dynamic>(MentorTaskPaths.task(id)),
  );
}

class MentorTasksRepositoryImpl implements MentorTasksRepository {
  const MentorTasksRepositoryImpl(this._remote);

  final MentorTasksRemoteDataSource _remote;

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<MentorTaskPage> list({
    required int pageIndex,
    required MentorTaskFilter filter,
  }) => _guard(() async {
    final search = filter.search.trim();
    final body = await _remote.fetchPage({
      ...PageIndexPaging.query(pageIndex),
      // Without a sort the backend orders by a random id.
      'sortBy': '-created_at',
      if (search.isNotEmpty) 'search': search,
      if (filter.status case final status?) 'approval_status': status.wire,
    });
    final info = _pageInfo(body);
    final rows = body['data'];
    return (
      items: parseEachOrReport(
        rows is List ? rows : const <dynamic>[],
        (json) => MentorTaskDto.fromJson(json).toDomain(),
        what: 'mentor task',
      ),
      hasNext: info.hasNext,
      count: info.count,
    );
  });

  static PageInfo _pageInfo(Map<String, dynamic> body) =>
      PageIndexPaging.parse(body['pagination'] as Map<String, dynamic>?);

  @override
  Future<int> count([TaskRequestStatus? status]) => _guard(
    () async => _pageInfo(
      await _remote.fetchPage({
        ...PageIndexPaging.query(1, perPage: 1),
        if (status != null) 'approval_status': status.wire,
      }),
    ).count,
  );

  @override
  Future<MentorTask> get(String id) => _guard(
    () async => MentorTaskDto.fromJson(await _remote.fetchOne(id)).toDomain(),
  );

  @override
  Future<MentorTaskChoices> choices() => _guard(() async {
    final lists = await Future.wait([
      _remote.fetchList(MentorPaths.igDropdown),
      _remote.fetchList(MentorTaskPaths.types),
      _remote.fetchList(MentorTaskPaths.levels),
      _remote.fetchList(MentorTaskPaths.skills),
    ]);
    return MentorTaskChoices(
      interestGroups: parseChoicesByName(lists[0], name: 'name'),
      types: parseChoicesByName(lists[1], name: 'title'),
      // Already in level order.
      levels: parseChoices(lists[2], name: 'name'),
      skills: parseChoicesByName(lists[3], name: 'name'),
    );
  });

  @override
  Future<String> propose(MentorTaskDraft draft) => _guard(
    () async =>
        await _remote.create(draft.toCreateJson()) ??
        'Task submitted for approval.',
  );

  @override
  Future<String> update(
    String id,
    MentorTaskDraft draft, {
    required MentorTaskDraft before,
  }) => _guard(
    () async =>
        await _remote.update(id, draft.toUpdateJson(before)) ??
        'Task updated and sent for approval again.',
  );

  @override
  Future<String> delete(String id) =>
      _guard(() async => await _remote.delete(id) ?? 'Task deleted.');
}
