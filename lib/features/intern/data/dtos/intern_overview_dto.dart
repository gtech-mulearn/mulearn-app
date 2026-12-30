import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_team_dto.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_overview.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_status.dart';

part 'intern_overview_dto.freezed.dart';
part 'intern_overview_dto.g.dart';

/// `GET intern/overview/status/` (`InternOverviewStatusAPI`). `guild` is the
/// team's name again, for old clients.
@freezed
abstract class InternOverviewDto with _$InternOverviewDto {
  const factory InternOverviewDto({
    InternTeamDto? team,
    @JsonKey(fromJson: textOrNull) String? status,

    /// The day the person was first added to a team, not the day their
    /// internship starts.
    @JsonKey(fromJson: tryParseDay) DateTime? joinDate,
    @JsonKey(fromJson: intOrNull) int? totalInternKarma,

    /// Tasks whose status is COMPLETED, verified or not.
    @JsonKey(fromJson: intOrNull) int? completedTasks,
  }) = _InternOverviewDto;

  const InternOverviewDto._();

  factory InternOverviewDto.fromJson(Map<String, dynamic> json) =>
      _$InternOverviewDtoFromJson(json);

  InternOverview toDomain() => InternOverview(
    team: team?.toDomain(),
    status: InternStatus.fromWire(status),
    addedOn: joinDate,
    karma: totalInternKarma ?? 0,
    completedTasks: completedTasks ?? 0,
  );
}
