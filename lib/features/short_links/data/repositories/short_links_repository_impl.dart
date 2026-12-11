import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/short_links/data/datasources/short_links_remote_datasource.dart';
import 'package:mulearn_app/features/short_links/data/dtos/short_link_dto.dart';
import 'package:mulearn_app/features/short_links/data/dtos/short_link_stats_dto.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_draft.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_stats.dart';
import 'package:mulearn_app/features/short_links/domain/repositories/short_links_repository.dart';

class ShortLinksRepositoryImpl implements ShortLinksRepository {
  const ShortLinksRepositoryImpl(this._remote);

  final ShortLinksRemoteDataSource _remote;

  /// `list/` answers a failure, not an empty page, while no short link
  /// exists at all (`UrlShortenerAPI.get` tests the whole table first).
  static const _noLinksYet = 'No URL related data available';

  static ShortLinkPage parsePage(Map<String, dynamic> json) {
    final rows = json['data'];
    final info = PageIndexPaging.parse(
      json['pagination'] as Map<String, dynamic>?,
    );
    return (
      items: [
        if (rows is List)
          for (final r in rows.whereType<Map<String, dynamic>>())
            ShortLinkDto.fromJson(r).toDomain(),
      ],
      hasNext: info.hasNext,
      count: info.count,
    );
  }

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<ShortLinkPage> list({
    required int pageIndex,
    String search = '',
  }) async {
    try {
      return await _guard(
        () async => parsePage(
          await _remote.fetchPage(pageIndex: pageIndex, search: search),
        ),
      );
    } on ApiException catch (e) {
      if (e.statusCode == 400 && e.message.trim() == _noLinksYet) {
        return (items: const <ShortLink>[], hasNext: false, count: 0);
      }
      rethrow;
    }
  }

  @override
  Future<ShortLinkStats> stats(String id) => _guard(
    () async => ShortLinkStatsDto.fromJson(
      await _remote.fetchAnalytics(id),
    ).toDomain(id),
  );

  @override
  Future<void> create(ShortLinkDraft draft) => _guard(
    () => _remote.create({
      'title': draft.title.trim(),
      'short_url': draft.code.trim(),
      'long_url': draft.longUrl.trim(),
    }),
  );

  /// `title` isn't sent: the backend's update ignores it
  /// (mulearnbackend#3517), and the form doesn't let it change.
  @override
  Future<void> update(String id, ShortLinkDraft draft) => _guard(
    () => _remote.update(id, {
      'short_url': draft.code.trim(),
      'long_url': draft.longUrl.trim(),
    }),
  );

  @override
  Future<void> delete(String id) => _guard(() => _remote.delete(id));
}
