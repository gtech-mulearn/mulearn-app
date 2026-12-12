import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/admin_tasks/data/dtos/admin_task_dtos.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/admin_task_filter.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_changes.dart';
import 'package:mulearn_app/features/admin_tasks/domain/entities/task_choices.dart';
import 'package:mulearn_app/features/admin_tasks/domain/repositories/admin_tasks_repository.dart';

/// `api/dashboard/task/urls.py` and `dash_task_view.py` on `dev`.
abstract final class AdminTaskPaths {
  const AdminTaskPaths._();

  static const String _base = '/api/v1/dashboard/task';

  /// `GET ?pageIndex&perPage&search&sortBy&task_source`: every task, as
  /// `{data, pagination}` (`TaskListAPI`). Soft-deleted tasks are left out.
  static const String all = '$_base/';

  /// The same, active tasks only (`TaskActiveListAPI`).
  static const String active = '$_base/active/';

  /// The same, inactive tasks only (`TaskInactiveListAPI`).
  static const String inactive = '$_base/inactive/';

  /// `GET` one task (`TaskModifySerializer`); `PUT` a partial body.
  static String task(String id) => '$_base/$id/';

  /// `GET` `[{id, name}]`: every interest group, unpaged. Not capped: it is
  /// the IG catalogue (a few dozen groups, growing by hand), the same whole
  /// list the learner screens load, and a cap would hide groups from the
  /// picker.
  static const String interestGroups = '$_base/ig/';

  /// `GET` `[{id, title}]`.
  static const String types = '$_base/task-types/';

  /// `GET` `[{id, name, level_order}]`, in order.
  static const String levels = '$_base/level/';
}

class AdminTasksRemoteDataSource {
  const AdminTasksRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchPage(
    String path,
    Map<String, Object> query,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(path, queryParameters: query),
  );

  Future<Map<String, dynamic>> fetchOne(String id) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(AdminTaskPaths.task(id)),
      );

  Future<List<dynamic>> fetchList(String path) async =>
      ApiEnvelope.unwrapList(await _dio.get<dynamic>(path));

  /// The success message is the saved task itself, so it isn't returned.
  Future<void> update(String id, Map<String, Object?> body) async {
    ApiEnvelope.unwrapMessage(
      await _dio.put<dynamic>(AdminTaskPaths.task(id), data: body),
    );
  }
}

class AdminTasksRepositoryImpl implements AdminTasksRepository {
  const AdminTasksRepositoryImpl(this._remote);

  final AdminTasksRemoteDataSource _remote;

  static String _path(TaskStatusFilter status) => switch (status) {
    TaskStatusFilter.all => AdminTaskPaths.all,
    TaskStatusFilter.active => AdminTaskPaths.active,
    TaskStatusFilter.inactive => AdminTaskPaths.inactive,
  };

  /// Newest first: the tasks most likely to need a fix.
  static Map<String, Object> query(int pageIndex, AdminTaskFilter filter) => {
    ...PageIndexPaging.query(pageIndex),
    'sortBy': '-created_at',
    if (filter.search.trim().isNotEmpty) 'search': filter.search.trim(),
    if (filter.source case final source?) 'task_source': source.query,
  };

  static AdminTaskPage parsePage(Map<String, dynamic> body) {
    final info = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    final rows = body['data'];
    return (
      items: parseEachOrReport(
        rows is List ? rows : const <dynamic>[],
        (json) => AdminTaskRowDto.fromJson(json).toDomain(),
        what: 'admin task',
      ),
      hasNext: info.hasNext,
      count: info.count,
    );
  }

  /// `[{id, <name>}]` as choices, skipping rows without either.
  static List<TaskChoice> parseChoices(List<dynamic> rows, String name) => [
    for (final row in rows.whereType<Map<String, dynamic>>())
      if (_text(row['id']) case final id?)
        if (_text(row[name]) case final label?) (id: id, name: label),
  ];

  static String? _text(Object? value) {
    if (value == null) return null;
    final text = '$value'.trim();
    return text.isEmpty ? null : text;
  }

  /// The PUT body: only the fields that changed, under the backend's names
  /// (the serializer is partial, so the rest stay as they are). A cleared
  /// description, interest group or level is sent as null.
  static Map<String, Object?> body(TaskChanges changes) => {
    if (changes.title case final title?) 'title': title,
    if (changes.hashtag case final hashtag?) 'hashtag': hashtag,
    if (changes.description case final description?)
      'description': description.isEmpty ? null : description,
    if (changes.karma case final karma?) 'karma': karma,
    if (changes.variableKarma case final variable?) 'variable_karma': variable,
    if (changes.usageCount case final count?) 'usage_count': count,
    if (changes.interestGroupId case final ig?) 'ig': ig.isEmpty ? null : ig,
    if (changes.typeId case final type?) 'type': type,
    if (changes.levelId case final level?)
      'level': level.isEmpty ? null : level,
  };

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<AdminTaskPage> list({
    required int pageIndex,
    required AdminTaskFilter filter,
  }) => _guard(
    () async => parsePage(
      await _remote.fetchPage(_path(filter.status), query(pageIndex, filter)),
    ),
  );

  @override
  Future<AdminTask> get(String id) => _guard(
    () async => AdminTaskDto.fromJson(await _remote.fetchOne(id)).toDomain(id),
  );

  @override
  Future<TaskChoices> choices() => _guard(() async {
    final lists = await Future.wait([
      _remote.fetchList(AdminTaskPaths.interestGroups),
      _remote.fetchList(AdminTaskPaths.types),
      _remote.fetchList(AdminTaskPaths.levels),
    ]);
    int byName(TaskChoice a, TaskChoice b) =>
        a.name.toLowerCase().compareTo(b.name.toLowerCase());
    return TaskChoices(
      interestGroups: parseChoices(lists[0], 'name')..sort(byName),
      types: parseChoices(lists[1], 'title')..sort(byName),
      // Already in level order.
      levels: parseChoices(lists[2], 'name'),
    );
  });

  @override
  Future<void> update(String id, TaskChanges changes) =>
      _guard(() => _remote.update(id, body(changes)));

  @override
  Future<void> setActive(String id, {required bool active}) =>
      _guard(() => _remote.update(id, {'active': active}));
}
