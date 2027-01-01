import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/intern/data/datasources/intern_leaderboard_remote_datasource.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_rank_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/ranked_intern_dto.dart';
import 'package:mulearn_app/features/intern/data/repositories/intern_calls.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_page.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_rank.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';
import 'package:mulearn_app/features/intern/domain/repositories/intern_leaderboard_repository.dart';

class InternLeaderboardRepositoryImpl implements InternLeaderboardRepository {
  const InternLeaderboardRepositoryImpl(this._remote);

  final InternLeaderboardRemoteDataSource _remote;

  @override
  Future<InternPage<RankedIntern>> board({required int pageIndex}) =>
      internCall(
        () async => internPage(
          await _remote.fetchBoard(PagePaging.query(pageIndex)),
          (json) => RankedInternDto.fromJson(json).toDomain(),
          what: 'ranked intern',
        ),
      );

  // "Not found in leaderboard." is null.
  @override
  Future<InternRank?> ownRank() => internCallOrNull(
    () async => InternRankDto.fromJson(await _remote.fetchOwnRank()).toDomain(),
  );
}
