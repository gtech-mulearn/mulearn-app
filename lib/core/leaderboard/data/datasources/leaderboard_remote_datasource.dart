import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/paging.dart';

/// Raw Dio calls for the leaderboard endpoints, returning the unwrapped
/// `response` payload. DTO parsing happens in the repository.
///
/// Every call asks for a page (`pageIndex` and `perPage`, as the dashboard
/// does), which switches the backend from its cached top 20 to the whole
/// board: `{data, pagination}`, each row with its `rank` on the whole board,
/// and `search` matching a name or μID (students) or a title or code
/// (colleges) without changing anyone's rank. Asking for page 1 too keeps
/// every page from the same board, never the top 20 in front of a live page
/// 2.
///
/// Requests carry [_cacheOptions] (see `CacheConfig.leaderboard`) to force
/// client-side caching regardless of the backend's missing `Cache-Control`
/// header — see that doc comment for why. A `fresh` request (pull to
/// refresh) goes to the server and replaces the kept copy; if the server
/// can't answer, it fails rather than serve that copy as if new.
class LeaderboardRemoteDataSource {
  const LeaderboardRemoteDataSource(this._dio, this._cacheOptions);

  final Dio _dio;
  final CacheOptions _cacheOptions;

  /// One page of `/students/` (all time) or `/students-monthly/`.
  Future<Map<String, dynamic>> fetchStudentBoard({
    required bool monthly,
    required int pageIndex,
    String search = '',
    bool fresh = false,
  }) => _fetchPage(
    monthly ? ApiPaths.studentLeaderboardMonthly : ApiPaths.studentLeaderboard,
    pageIndex: pageIndex,
    search: search,
    fresh: fresh,
  );

  /// One page of `/college/` (all time) or `/college-monthly/`.
  Future<Map<String, dynamic>> fetchCollegeBoard({
    required bool monthly,
    required int pageIndex,
    String search = '',
    bool fresh = false,
  }) => _fetchPage(
    monthly ? ApiPaths.collegeLeaderboardMonthly : ApiPaths.collegeLeaderboard,
    pageIndex: pageIndex,
    search: search,
    fresh: fresh,
  );

  Future<Map<String, dynamic>> _fetchPage(
    String path, {
    required int pageIndex,
    required String search,
    required bool fresh,
  }) async {
    final options = fresh
        ? _cacheOptions.copyWith(
            policy: CachePolicy.refreshForceCache,
            hitCacheOnNetworkFailure: false,
            hitCacheOnErrorCodes: const [],
          )
        : _cacheOptions;
    final response = await _dio.get<dynamic>(
      path,
      queryParameters: {
        ...PageIndexPaging.query(pageIndex),
        if (search.isNotEmpty) 'search': search,
      },
      options: options.toOptions(),
    );
    return ApiEnvelope.unwrapObject(response);
  }
}
