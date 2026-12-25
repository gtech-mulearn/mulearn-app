import 'package:dio/dio.dart';
import 'package:mulearn_app/core/leaderboard/data/datasources/leaderboard_remote_datasource.dart';
import 'package:mulearn_app/core/leaderboard/data/dtos/college_leaderboard_entry_dto.dart';
import 'package:mulearn_app/core/leaderboard/data/dtos/student_leaderboard_entry_dto.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/college_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/entities/student_leaderboard_entry.dart';
import 'package:mulearn_app/core/leaderboard/domain/repositories/leaderboard_repository.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';

class LeaderboardRepositoryImpl implements LeaderboardRepository {
  const LeaderboardRepositoryImpl(this._remote);

  final LeaderboardRemoteDataSource _remote;

  @override
  Future<LeaderboardPage<StudentLeaderboardEntry>> getStudentLeaderboard({
    required bool monthly,
    String search = '',
    int pageIndex = 1,
    bool fresh = false,
  }) => _page(
    () => _remote.fetchStudentBoard(
      monthly: monthly,
      pageIndex: pageIndex,
      search: search,
      fresh: fresh,
    ),
    (json) => StudentLeaderboardEntryDto.fromJson(json).toDomain(),
    what: 'StudentLeaderboardEntryDto',
  );

  @override
  Future<LeaderboardPage<CollegeLeaderboardEntry>> getCollegeLeaderboard({
    required bool monthly,
    String search = '',
    int pageIndex = 1,
    bool fresh = false,
  }) => _page(
    () => _remote.fetchCollegeBoard(
      monthly: monthly,
      pageIndex: pageIndex,
      search: search,
      fresh: fresh,
    ),
    (json) => CollegeLeaderboardEntryDto.fromJson(json).toDomain(),
    what: 'CollegeLeaderboardEntryDto',
  );

  /// Fetches a `{data, pagination}` page and parses its rows, skipping (and
  /// reporting) any row that doesn't parse.
  Future<LeaderboardPage<T>> _page<T>(
    Future<Map<String, dynamic>> Function() fetch,
    T Function(Map<String, dynamic> json) parse, {
    required String what,
  }) async {
    try {
      final body = await fetch();
      return (
        items: parseEachOrReport(
          body['data'] as List<dynamic>? ?? const [],
          parse,
          what: what,
        ),
        hasNext: PageIndexPaging.parse(
          body['pagination'] as Map<String, dynamic>?,
        ).hasNext,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
