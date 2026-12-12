import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/admin_members/data/dtos/admin_member_dtos.dart';
import 'package:mulearn_app/features/admin_members/domain/entities/admin_member.dart';
import 'package:mulearn_app/features/admin_members/domain/member_sort.dart';
import 'package:mulearn_app/features/admin_members/domain/repositories/admin_members_repository.dart';

/// `api/dashboard/user/urls.py` and `api/dashboard/roles/urls.py`, as the
/// dashboard's Manage Users page calls them.
abstract final class AdminMemberPaths {
  const AdminMemberPaths._();

  static const String _base = '/api/v1/dashboard';

  /// `GET ?pageIndex&perPage&search&sortBy` (`UserAPI`, Admin).
  static const String members = '$_base/user/';

  /// `GET` one member (`UserGetPatchDeleteAPI`, Admin). Never `PATCH`ed or
  /// `PUT` for roles: that replaces every link (mulearnbackend#3514).
  static String member(String id) => '$_base/user/${Uri.encodeComponent(id)}/';

  /// `GET ?search` — role links waiting for approval (`UserVerificationAPI`,
  /// verified Admin).
  static const String pendingRoles = '$_base/user/verification/';

  /// `GET ?search` — people with their organisations and interest groups
  /// (`UserSearchAPI`).
  static const String userSearch = '$_base/user/search/';

  /// `GET ?pageIndex&perPage&sortBy` — the role catalogue (`RoleAPI`).
  static const String roles = '$_base/roles/';

  /// `POST` / `DELETE` `{user_id, role_id}` — one role link (`UserRole`).
  static const String userRole = '$_base/roles/user-role/';
}

class AdminMembersRemoteDataSource {
  const AdminMembersRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> _get(
    String path, [
    Map<String, Object>? query,
  ]) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(path, queryParameters: query),
  );

  /// `{data, pagination}`.
  Future<Map<String, dynamic>> fetchMembers(Map<String, Object> query) =>
      _get(AdminMemberPaths.members, query);

  Future<Map<String, dynamic>> fetchMember(String id) =>
      _get(AdminMemberPaths.member(id));

  /// `{data, pagination}`.
  Future<Map<String, dynamic>> fetchPendingRoles(Map<String, Object> query) =>
      _get(AdminMemberPaths.pendingRoles, query);

  /// `{data, pagination}`.
  Future<Map<String, dynamic>> searchUsers(Map<String, Object> query) =>
      _get(AdminMemberPaths.userSearch, query);

  /// `{data, pagination}`.
  Future<Map<String, dynamic>> fetchRoles(Map<String, Object> query) =>
      _get(AdminMemberPaths.roles, query);

  Future<void> addRole(Map<String, Object> body) async {
    ApiEnvelope.unwrapMessage(
      await _dio.post<dynamic>(AdminMemberPaths.userRole, data: body),
    );
  }

  /// The backend reads `user_id` and `role_id` from the JSON body.
  Future<void> removeRole(Map<String, Object> body) async {
    ApiEnvelope.unwrapMessage(
      await _dio.delete<dynamic>(AdminMemberPaths.userRole, data: body),
    );
  }
}

class AdminMembersRepositoryImpl implements AdminMembersRepository {
  const AdminMembersRepositoryImpl(this._remote);

  final AdminMembersRemoteDataSource _remote;

  /// Searches that look for one person and match them by id ask for this
  /// many rows: a search also matches anyone whose email or muID contains
  /// the one asked for.
  static const int _lookupPerPage = 50;

  /// The most pages of such a search read, so a broad match can't run on.
  static const int _maxLookupPages = 10;

  /// The role catalogue is set by Admins and stays small (some tens of
  /// roles plus a few per interest group), so it is read whole, this many a
  /// page. The page cap only stops a reply that never says it has ended.
  static const int _rolesPerPage = 100;
  static const int _maxRolePages = 10;

  static List<Map<String, dynamic>> _rows(Map<String, dynamic> page) => [
    if (page['data'] case final List<dynamic> data)
      ...data.whereType<Map<String, dynamic>>(),
  ];

  static PageInfo _info(Map<String, dynamic> page) => PageIndexPaging.parse(
    page['pagination'] is Map<String, dynamic>
        ? page['pagination'] as Map<String, dynamic>
        : null,
  );

  /// Ids compare without regard to case, as the database does.
  static bool _same(String a, String b) => a.toLowerCase() == b.toLowerCase();

  /// The rows [fetch] finds for [search], page after page until [found]
  /// holds for one of them (every page when null) or the pages run out.
  Future<List<Map<String, dynamic>>> _lookup(
    Future<Map<String, dynamic>> Function(Map<String, Object> query) fetch,
    String search, {
    bool Function(Map<String, dynamic> row)? found,
  }) async {
    final rows = <Map<String, dynamic>>[];
    for (var pageIndex = 1; pageIndex <= _maxLookupPages; pageIndex++) {
      final page = await fetch({
        ...PageIndexPaging.query(pageIndex, perPage: _lookupPerPage),
        'search': search,
      });
      final more = _rows(page);
      rows.addAll(more);
      if ((found != null && more.any(found)) || !_info(page).hasNext) break;
    }
    return rows;
  }

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<AdminMemberPage> members({
    required int pageIndex,
    String search = '',
    MemberSort sort = MemberSort.newest,
  }) => _guard(() async {
    final page = await _remote.fetchMembers({
      ...PageIndexPaging.query(pageIndex),
      'sortBy': sort.query,
      if (search.trim().isNotEmpty) 'search': search.trim(),
    });
    final info = _info(page);
    return (
      items: [
        for (final r in _rows(page)) AdminMemberRowDto.fromJson(r).toDomain(),
      ],
      hasNext: info.hasNext,
      count: info.count,
    );
  });

  @override
  Future<AdminMember> member(String userId) => _guard(() async {
    final detail = MemberDetailDto.fromJson(await _remote.fetchMember(userId));
    // The detail has neither the muID nor which roles are verified. The
    // members list (muID, karma, level) and the role links waiting for
    // approval are both searched by email, which is unique, and matched by
    // id.
    final email = detail.email.trim();
    final key = email.isNotEmpty ? email : detail.fullName.trim();
    final [list, pending] = await Future.wait([
      _lookup(
        _remote.fetchMembers,
        key,
        found: (r) => _same(AdminMemberRowDto.fromJson(r).id, detail.userId),
      ),
      // Every page: a role missing from them would read as verified.
      _lookup(_remote.fetchPendingRoles, key),
    ]);
    final row = list
        .map(AdminMemberRowDto.fromJson)
        .where((r) => _same(r.id, detail.userId))
        .firstOrNull
        ?.toDomain();
    final waiting = {
      for (final link in pending.map(PendingRoleLinkDto.fromJson))
        if (_same(link.userId, detail.userId) && !link.verified) link.roleId,
    };
    return AdminMember(
      id: detail.userId,
      fullName: detail.fullName.trim(),
      email: email,
      // One row per role: a role can be linked more than once (per
      // interest group).
      roles: [
        for (final id in detail.role.toSet())
          MemberRole(roleId: id, verified: !waiting.contains(id)),
      ],
      muid: row?.muid,
      karma: row?.karma,
      level: row?.level,
    );
  });

  @override
  Future<MemberLinks?> links({required String userId, required String muid}) =>
      _guard(() async {
        final rows = await _lookup(
          _remote.searchUsers,
          muid,
          found: (r) => _same(MemberSearchRowDto.fromJson(r).id, userId),
        );
        return rows
            .map(MemberSearchRowDto.fromJson)
            .where((r) => _same(r.id, userId))
            .firstOrNull
            ?.toDomain();
      });

  @override
  Future<List<AdminRole>> roles() => _guard(() async {
    var roles = <AdminRole>[];
    for (var pageIndex = 1; pageIndex <= _maxRolePages; pageIndex++) {
      final page = await _remote.fetchRoles({
        ...PageIndexPaging.query(pageIndex, perPage: _rolesPerPage),
        'sortBy': 'title',
      });
      roles = mergeUniqueBy(roles, [
        for (final r in _rows(page)) AdminRoleDto.fromJson(r).toDomain(),
      ], (r) => r.id);
      if (!_info(page).hasNext) break;
    }
    return roles;
  });

  @override
  Future<void> addRole({required String userId, required String roleId}) =>
      _guard(() => _remote.addRole({'user_id': userId, 'role_id': roleId}));

  @override
  Future<void> removeRole({required String userId, required String roleId}) =>
      _guard(() => _remote.removeRole({'user_id': userId, 'role_id': roleId}));
}
