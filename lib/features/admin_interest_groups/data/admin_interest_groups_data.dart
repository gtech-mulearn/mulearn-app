import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/admin_interest_groups/data/dtos/admin_interest_group_dto.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/interest_group_changes.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/repositories/admin_interest_groups_repository.dart';

/// `api/dashboard/ig/urls.py` and `dash_ig_view.py` on `dev`.
abstract final class AdminInterestGroupPaths {
  const AdminInterestGroupPaths._();

  static const String _base = '/api/v1/dashboard/ig';

  /// `GET ?pageIndex&perPage&search&sortBy`: every IG, any status, as
  /// `{data, pagination}` (`InterestGroupAPI.get`).
  static const String list = '$_base/';

  /// `GET`: one IG under `response.interestGroup` (`InterestGroupGetAPI`).
  /// `ig/<id>/` has no GET of its own: it only edits and deletes.
  static String detail(String id) => '$_base/get/$id/';

  /// `PUT` a partial body (`InterestGroupAPI.put`). Renames the IG's roles
  /// when the name or code changes.
  static String edit(String id) => '$_base/$id/';

  /// `POST`; fails when it already is ("Interest Group is already active").
  static String activate(String id) => '$_base/$id/activate/';

  /// `POST`; fails when it already is.
  static String deactivate(String id) => '$_base/$id/deactivate/';
}

class AdminInterestGroupsRemoteDataSource {
  const AdminInterestGroupsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> fetchPage({
    required int pageIndex,
    required int perPage,
    String search = '',
  }) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      AdminInterestGroupPaths.list,
      queryParameters: {
        ...PageIndexPaging.query(pageIndex, perPage: perPage),
        'sortBy': 'name',
        if (search.trim().isNotEmpty) 'search': search.trim(),
      },
    ),
  );

  Future<Map<String, dynamic>> fetchOne(String id) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(AdminInterestGroupPaths.detail(id)),
      );

  Future<void> update(String id, Map<String, Object?> body) async {
    ApiEnvelope.unwrapMessage(
      await _dio.put<dynamic>(AdminInterestGroupPaths.edit(id), data: body),
    );
  }

  Future<String?> activate(String id) async => ApiEnvelope.unwrapMessage(
    await _dio.post<dynamic>(
      AdminInterestGroupPaths.activate(id),
      data: const <String, Object?>{},
    ),
  );

  Future<String?> deactivate(String id) async => ApiEnvelope.unwrapMessage(
    await _dio.post<dynamic>(
      AdminInterestGroupPaths.deactivate(id),
      data: const <String, Object?>{},
    ),
  );
}

class AdminInterestGroupsRepositoryImpl
    implements AdminInterestGroupsRepository {
  const AdminInterestGroupsRepositoryImpl(this._remote);

  final AdminInterestGroupsRemoteDataSource _remote;

  static AdminIgPage parsePage(Map<String, dynamic> body) {
    final info = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    final rows = body['data'];
    return (
      items: parseEachOrReport(
        rows is List ? rows : const <dynamic>[],
        (json) => AdminInterestGroupDto.fromJson(json).toDomain(),
        what: 'admin interest group',
      ),
      hasNext: info.hasNext,
      count: info.count,
    );
  }

  /// The PUT body: only the fields that changed, under the backend's names
  /// (the serializer is partial, so the rest stay as they are). A cleared
  /// text field is sent as null.
  static Map<String, Object?> body(InterestGroupChanges changes) => {
    if (changes.name case final name?) 'name': name,
    if (changes.code case final code?) 'code': code,
    if (changes.category case final category?) 'category': category,
    if (changes.about case final about?) 'about': about.isEmpty ? null : about,
    if (changes.resource case final resource?)
      'resource': resource.isEmpty ? null : resource,
    if (changes.officeHours case final hours?)
      'office_hours': hours.isEmpty ? null : hours,
  };

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<AdminIgPage> list({required int pageIndex, String search = ''}) =>
      _guard(
        () async => parsePage(
          await _remote.fetchPage(
            pageIndex: pageIndex,
            perPage: PageIndexPaging.defaultPerPage,
            search: search,
          ),
        ),
      );

  @override
  Future<AdminInterestGroup> get(String id) => _guard(() async {
    final group = (await _remote.fetchOne(id))['interestGroup'];
    if (group is! Map<String, dynamic>) {
      throw const ApiException(message: "Couldn't load this interest group.");
    }
    return AdminInterestGroupDto.fromJson(group).toDomain();
  });

  @override
  Future<void> update(String id, InterestGroupChanges changes) =>
      _guard(() => _remote.update(id, body(changes)));

  @override
  Future<String> activate(String id) => _guard(
    () async => await _remote.activate(id) ?? 'Interest group activated',
  );

  @override
  Future<String> deactivate(String id) => _guard(
    () async => await _remote.deactivate(id) ?? 'Interest group deactivated',
  );
}
