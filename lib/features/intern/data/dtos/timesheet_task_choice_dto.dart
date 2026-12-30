import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_task_choice.dart';

part 'timesheet_task_choice_dto.freezed.dart';
part 'timesheet_task_choice_dto.g.dart';

/// A task a new timesheet can name (`InternTimesheetPrefillAPI`,
/// `timesheet/timesheet_views.py`).
@freezed
abstract class TimesheetTaskChoiceDto with _$TimesheetTaskChoiceDto {
  const factory TimesheetTaskChoiceDto({
    required String taskId,
    @JsonKey(fromJson: textOrNull) String? title,
    @JsonKey(fromJson: textOrNull) String? status,
    @JsonKey(fromJson: tryParseDay) DateTime? deadline,
    @JsonKey(fromJson: textOrNull) String? outputLink,
  }) = _TimesheetTaskChoiceDto;

  const TimesheetTaskChoiceDto._();

  factory TimesheetTaskChoiceDto.fromJson(Map<String, dynamic> json) =>
      _$TimesheetTaskChoiceDtoFromJson(json);

  TimesheetTaskChoice toDomain() => TimesheetTaskChoice(
    id: taskId,
    title: title ?? 'Untitled task',
    status: InternTaskStatus.fromWire(status),
    deadline: deadline,
    hasLink: outputLink != null,
  );
}
