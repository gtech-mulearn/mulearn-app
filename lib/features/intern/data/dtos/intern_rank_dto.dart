import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_rank.dart';

part 'intern_rank_dto.freezed.dart';
part 'intern_rank_dto.g.dart';

/// `GET intern/leaderboard/me/` (`InternLeaderboardMeAPI`).
@freezed
abstract class InternRankDto with _$InternRankDto {
  const factory InternRankDto({
    required int rank,
    @JsonKey(fromJson: intOrNull) int? karma,
  }) = _InternRankDto;

  const InternRankDto._();

  factory InternRankDto.fromJson(Map<String, dynamic> json) =>
      _$InternRankDtoFromJson(json);

  InternRank toDomain() => InternRank(rank: rank, karma: karma ?? 0);
}
