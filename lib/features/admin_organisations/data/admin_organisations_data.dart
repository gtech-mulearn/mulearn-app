import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/admin_organisations/data/dtos/admin_organisation_dtos.dart';
import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';
import 'package:mulearn_app/features/admin_organisations/domain/repositories/admin_organisations_repository.dart';

/// `api/dashboard/organisation/urls.py` and the district search in
/// `api/register/urls.py`, as the dashboard's Organisations page calls them.
abstract final class AdminOrganisationPaths {
  const AdminOrganisationPaths._();

  static const String _base = '/api/v1/dashboard/organisation';

  /// `GET ?pageIndex&perPage&search` — one kind's organisations, most karma
  /// first (`InstitutionAPI`). With [districtId], only that district's.
  static String list(AdminOrgType type, {String? districtId}) =>
      districtId == null
      ? '$_base/institutes/${type.value}/'
      : '$_base/institutes/${type.value}/${Uri.encodeComponent(districtId)}/';

  /// `GET` — a list with the organisation's row, empty when no organisation
  /// has the code (`InstitutionDetailsAPI`, Admin).
  static String info(String code) =>
      '$_base/institutes/info/${Uri.encodeComponent(code)}/';

  /// `PUT {title, code, org_type, district, affiliation}` — not a partial
  /// update: title, code, type and district are all required
  /// (`InstitutionCreateUpdateSerializer`, Admin).
  static String edit(String code) =>
      '$_base/institutes/edit/${Uri.encodeComponent(code)}/';

  /// `GET` — every affiliation, `[{id, title}]` (`AffiliationListAPI`,
  /// Admin).
  static const String affiliations = '$_base/affiliation/list/';

  /// `GET ?q` — up to seven districts (`LocationSearchView`).
  static const String locations = '/api/v1/register/location/';
}

class AdminOrganisationsRemoteDataSource {
  const AdminOrganisationsRemoteDataSource(this._dio);

  final Dio _dio;

  /// `{data, pagination}`.
  Future<Map<String, dynamic>> fetchList(
    String path,
    Map<String, Object> query,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(path, queryParameters: query),
  );

  Future<List<dynamic>> fetchInfo(String code) async => ApiEnvelope.unwrapList(
    await _dio.get<dynamic>(AdminOrganisationPaths.info(code)),
  );

  Future<List<dynamic>> fetchAffiliations() async => ApiEnvelope.unwrapList(
    await _dio.get<dynamic>(AdminOrganisationPaths.affiliations),
  );

  Future<List<dynamic>> searchLocations(String query) async =>
      ApiEnvelope.unwrapList(
        await _dio.get<dynamic>(
          AdminOrganisationPaths.locations,
          queryParameters: {'q': query},
        ),
      );

  Future<void> update(String code, Map<String, Object> body) async {
    ApiEnvelope.unwrapMessage(
      await _dio.put<dynamic>(AdminOrganisationPaths.edit(code), data: body),
    );
  }
}

class AdminOrganisationsRepositoryImpl implements AdminOrganisationsRepository {
  const AdminOrganisationsRepositoryImpl(this._remote);

  final AdminOrganisationsRemoteDataSource _remote;

  /// A code search also matches names and places that contain the code, so
  /// finding one organisation reads this many rows of each kind, within its
  /// district when known.
  static const int _findPerPage = 100;

  /// The most pages of one kind read when looking for a code.
  static const int _maxFindPages = 10;

  static List<Map<String, dynamic>> _rows(Map<String, dynamic> page) => [
    if (page['data'] case final List<dynamic> data)
      ...data.whereType<Map<String, dynamic>>(),
  ];

  static PageInfo _info(Map<String, dynamic> page) => PageIndexPaging.parse(
    page['pagination'] is Map<String, dynamic>
        ? page['pagination'] as Map<String, dynamic>
        : null,
  );

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<AdminOrgPage> organisations(
    AdminOrgType type, {
    required int pageIndex,
    String search = '',
  }) => _guard(() async {
    final page = await _remote.fetchList(AdminOrganisationPaths.list(type), {
      ...PageIndexPaging.query(pageIndex),
      if (search.trim().isNotEmpty) 'search': search.trim(),
    });
    final info = _info(page);
    return (
      items: [
        for (final r in _rows(page)) AdminOrgRowDto.fromJson(r).toDomain(type),
      ],
      hasNext: info.hasNext,
      count: info.count,
    );
  });

  @override
  Future<AdminOrganisation?> organisation(String code) => _guard(() async {
    final rows = await _remote.fetchInfo(code);
    final row = rows.whereType<Map<String, dynamic>>().firstOrNull;
    return row == null ? null : AdminOrganisationDto.fromJson(row).toDomain();
  });

  @override
  Future<AdminOrgRow?> find(String code, {String? districtId}) => _guard(
    () async {
      final wanted = code.trim().toLowerCase();
      // Page by page: the search also matches codes and names that
      // contain this one, and they can fill the first pages.
      Future<AdminOrgRow?> inKind(AdminOrgType type) async {
        for (var pageIndex = 1; pageIndex <= _maxFindPages; pageIndex++) {
          final page = await _remote.fetchList(
            AdminOrganisationPaths.list(type, districtId: districtId),
            {
              ...PageIndexPaging.query(pageIndex, perPage: _findPerPage),
              'search': code.trim(),
            },
          );
          for (final r in _rows(page).map(AdminOrgRowDto.fromJson)) {
            if (r.code.trim().toLowerCase() == wanted) return r.toDomain(type);
          }
          if (!_info(page).hasNext) break;
        }
        return null;
      }

      // A kind whose search fails doesn't hide a match in another: the
      // failure counts only when no kind has the code.
      (Object, StackTrace)? failure;
      final found = await Future.wait([
        for (final type in AdminOrgType.values)
          inKind(type).catchError((Object e, StackTrace st) {
            failure ??= (e, st);
            return null;
          }),
      ]);
      if (found.nonNulls.firstOrNull case final row?) return row;
      if (failure case (final e, final st)) Error.throwWithStackTrace(e, st);
      return null;
    },
  );

  @override
  Future<List<OrgChoice>> affiliations() => _guard(() async {
    final rows = await _remote.fetchAffiliations();
    return [
      for (final a in rows.whereType<Map<String, dynamic>>())
        if (AffiliationDto.fromJson(a).toDomain() case final choice
            when choice.label.isNotEmpty)
          choice,
    ]..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
  });

  @override
  Future<List<OrgChoice>> locations(String query) => _guard(() async {
    final rows = await _remote.searchLocations(query.trim());
    return [
      for (final l in rows.whereType<Map<String, dynamic>>())
        if (LocationDto.fromJson(l).toDomain() case final choice
            when choice.label.isNotEmpty)
          choice,
    ];
  });

  @override
  Future<void> update({
    required String code,
    required AdminOrgType type,
    required String title,
    required String districtId,
    String? affiliationId,
  }) => _guard(
    () => _remote.update(code, {
      'title': title.trim(),
      'code': code,
      'org_type': type.value,
      'district': districtId,
      // The backend keeps an affiliation only for a college (and requires
      // one). Left out for the others, so saving can't clear one.
      if (type == AdminOrgType.college && affiliationId != null)
        'affiliation': affiliationId,
    }),
  );
}
