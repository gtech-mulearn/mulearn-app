import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/region/domain/region.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'region_repository.g.dart';

@riverpod
RegionRepository regionRepository(Ref ref) =>
    RegionRepository(ref.watch(dioProvider));

/// The Zonal and District Campus Lead endpoints (`api/dashboard/zonal/`,
/// `api/dashboard/district/`). Each is open to that role only. Throws
/// `ApiException`.
class RegionRepository {
  const RegionRepository(this._dio);

  final Dio _dio;

  int _int(Object? v) => (v as num?)?.toInt() ?? 0;
  String? _text(Object? v) {
    if (v is num) return '$v';
    if (v is String && v.trim().isNotEmpty) return v.trim();
    return null;
  }

  List<Map<String, dynamic>> _maps(Object? v) => [
    if (v is List)
      for (final r in v)
        if (r is Map<String, dynamic>) r,
  ];

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  Future<RegionDetails> getDetails(RegionKind kind) => _guard(() async {
    final j = ApiEnvelope.unwrapObject(
      await _dio.get<dynamic>('${kind.base}/${kind.details}'),
    );
    final name = kind == RegionKind.zone ? j['zone'] : j['district'];
    return (
      name: _text(name) ?? '',
      zone: kind == RegionKind.district ? _text(j['zone']) : null,
      rank: (j['rank'] as num?)?.toInt(),
      lead: _text(
        kind == RegionKind.zone ? j['zonal_lead'] : j['district_lead'],
      ),
      karma: _int(j['karma']),
      totalMembers: _int(j['total_members']),
      activeMembers: _int(j['active_members']),
    );
  });

  Future<List<RegionTop>> getTop(RegionKind kind) => _guard(() async {
    final rows = ApiEnvelope.unwrapList(
      await _dio.get<dynamic>('${kind.base}/${kind.top}'),
    );
    final top = [
      for (final r in _maps(rows))
        (
          name: _text(r['district'] ?? r['campus_code']) ?? '',
          rank: _int(r['rank']),
          karma: _int(r['karma']),
        ),
    ]..sort((a, b) => a.rank.compareTo(b.rank));
    return top;
  });

  Future<List<RegionLevel>> getLevels(RegionKind kind) => _guard(() async {
    final rows = ApiEnvelope.unwrapList(
      await _dio.get<dynamic>('${kind.base}/student-level/'),
    );
    final levels = [
      for (final r in _maps(rows))
        (level: _int(r['level_order']), students: _int(r['students_count'])),
    ]..sort((a, b) => a.level.compareTo(b.level));
    return levels;
  });

  Future<RegionPage<T>> _page<T>(
    String path,
    Map<String, Object> query,
    T Function(Map<String, dynamic>) parse,
  ) => _guard(() async {
    final body = ApiEnvelope.unwrapObject(
      await _dio.get<dynamic>(path, queryParameters: query),
    );
    final page = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    return (
      items: [for (final r in _maps(body['data'])) parse(r)],
      hasNext: page.hasNext,
      count: page.count,
    );
  });

  /// [search] matches names and levels (not muIDs).
  Future<RegionPage<RegionStudent>> getStudents(
    RegionKind kind, {
    required int pageIndex,
    String search = '',
    RegionStudentSort sort = RegionStudentSort.karma,
  }) => _page(
    '${kind.base}/student-details/',
    {
      ...PageIndexPaging.query(pageIndex),
      'sortBy': sort.query,
      if (search.trim().isNotEmpty) 'search': search.trim(),
    },
    (r) => (
      fullName: _text(r['full_name']) ?? '',
      muid: _text(r['muid']) ?? '',
      karma: _int(r['karma']),
      rank: (r['rank'] as num?)?.toInt(),
      level: _text(r['level']) ?? '',
    ),
  );

  /// [search] matches college names and codes.
  Future<RegionPage<RegionCollege>> getColleges(
    RegionKind kind, {
    required int pageIndex,
    String search = '',
    RegionCollegeSort sort = RegionCollegeSort.name,
  }) => _page(
    '${kind.base}/college-details/',
    {
      ...PageIndexPaging.query(pageIndex),
      'sortBy': sort.query,
      if (search.trim().isNotEmpty) 'search': search.trim(),
    },
    (r) => (
      id: _text(r['id']) ?? '',
      title: _text(r['title']) ?? '',
      code: _text(r['code']) ?? '',
      level: _text(r['level']),
      lead: _text(r['lead']),
    ),
  );
}
