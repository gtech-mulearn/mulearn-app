import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/short_links/data/short_link_paths.dart';

/// Raw calls to `api/url_shortener` ([ShortLinkPaths]).
class ShortLinksRemoteDataSource {
  const ShortLinksRemoteDataSource(this._dio);

  final Dio _dio;

  /// `{data, pagination}`, newest first. `sortBy` repeats the view's own
  /// order so the backend adds its id tie-break and pages stay stable.
  Future<Map<String, dynamic>> fetchPage({
    required int pageIndex,
    String search = '',
  }) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      ShortLinkPaths.list,
      queryParameters: {
        ...PageIndexPaging.query(pageIndex),
        'sortBy': '-created_at',
        if (search.isNotEmpty) 'search': search,
      },
    ),
  );

  Future<Map<String, dynamic>> fetchAnalytics(String id) async =>
      ApiEnvelope.unwrapObject(
        await _dio.get<dynamic>(ShortLinkPaths.analytics(id)),
      );

  Future<void> create(Map<String, Object?> body) async =>
      ApiEnvelope.unwrapMessage(
        await _dio.post<dynamic>(ShortLinkPaths.create, data: body),
      );

  Future<void> update(String id, Map<String, Object?> body) async =>
      ApiEnvelope.unwrapMessage(
        await _dio.put<dynamic>(ShortLinkPaths.edit(id), data: body),
      );

  Future<void> delete(String id) async => ApiEnvelope.unwrapMessage(
    await _dio.delete<dynamic>(ShortLinkPaths.delete(id)),
  );
}
