// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timesheet_task_choice_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimesheetTaskChoiceDto _$TimesheetTaskChoiceDtoFromJson(
  Map<String, dynamic> json,
) => _TimesheetTaskChoiceDto(
  taskId: json['task_id'] as String,
  title: textOrNull(json['title']),
  status: textOrNull(json['status']),
  deadline: tryParseDay(json['deadline']),
  outputLink: textOrNull(json['output_link']),
);

Map<String, dynamic> _$TimesheetTaskChoiceDtoToJson(
  _TimesheetTaskChoiceDto instance,
) => <String, dynamic>{
  'task_id': instance.taskId,
  'title': instance.title,
  'status': instance.status,
  'deadline': instance.deadline?.toIso8601String(),
  'output_link': instance.outputLink,
};
