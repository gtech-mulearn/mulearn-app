import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_team_dto.dart';
import 'package:mulearn_app/features/intern/data/dtos/timesheet_task_dto.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';

part 'intern_timesheet_dto.freezed.dart';
part 'intern_timesheet_dto.g.dart';

/// A timesheet as the intern gets it (`InternTimesheetHistorySerializer`,
/// `timesheet/serializers.py`).
@freezed
abstract class InternTimesheetDto with _$InternTimesheetDto {
  const factory InternTimesheetDto({
    required String id,
    @JsonKey(fromJson: tryParseDay) DateTime? entryDate,
    @JsonKey(fromJson: doubleOrNull) double? hours,
    @JsonKey(fromJson: textOrNull) String? description,

    /// A stored list, or null.
    @JsonKey(fromJson: objectsIn)
    @Default(<Map<String, dynamic>>[])
    List<Map<String, dynamic>> task,
    @JsonKey(fromJson: textOrNull) String? blockers,
    @JsonKey(fromJson: textOrNull) String? endOfDayNote,
    @JsonKey(fromJson: textOrNull) String? editReason,
    @JsonKey(fromJson: textOrNull) String? reviewNote,
    @JsonKey(fromJson: personName) String? reviewedBy,
    @JsonKey(fromJson: instantOrNull) DateTime? reviewedAt,
    InternTeamDto? team,
    bool? isCurrentTeam,
    @JsonKey(fromJson: instantOrNull) DateTime? createdAt,
  }) = _InternTimesheetDto;

  const InternTimesheetDto._();

  factory InternTimesheetDto.fromJson(Map<String, dynamic> json) =>
      _$InternTimesheetDtoFromJson(json);

  /// Throws a [FormatException] without a day: everything about a timesheet
  /// hangs on it.
  InternTimesheet toDomain() => InternTimesheet(
    id: id,
    day: entryDate ?? (throw FormatException('Timesheet $id has no day')),
    hours: hours ?? 0,
    description: description ?? '',
    tasks: [
      for (final json in task) TimesheetTaskDto.fromJson(json).toDomain(),
    ],
    blockers: blockers,
    endOfDayNote: endOfDayNote,
    editReason: editReason,
    reviewNote: reviewNote,
    reviewedByName: reviewedBy,
    reviewedAt: reviewedAt,
    team: team?.toDomain(),
    isCurrentTeam: isCurrentTeam ?? true,
    createdAt: createdAt,
  );
}
