import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_team_dto.dart';
import 'package:mulearn_app/features/intern/domain/entities/ranked_intern.dart';

part 'ranked_intern_dto.freezed.dart';
part 'ranked_intern_dto.g.dart';

/// A row of `GET intern/leaderboard/` (`InternLeaderboardAPI`).
@freezed
abstract class RankedInternDto with _$RankedInternDto {
  const factory RankedInternDto({
    required int rank,
    required String muid,
    @JsonKey(fromJson: textOrNull) String? fullName,
    @JsonKey(fromJson: textOrNull) String? profilePic,
    InternTeamDto? team,
    @JsonKey(fromJson: intOrNull) int? karma,
  }) = _RankedInternDto;

  const RankedInternDto._();

  factory RankedInternDto.fromJson(Map<String, dynamic> json) =>
      _$RankedInternDtoFromJson(json);

  RankedIntern toDomain() => RankedIntern(
    rank: rank,
    muid: muid,
    name: fullName ?? muid,
    karma: karma ?? 0,
    photoUrl: profilePic,
    team: team?.toDomain(),
  );
}
