// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timesheet_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimesheetTaskDto _$TimesheetTaskDtoFromJson(Map<String, dynamic> json) =>
    _TimesheetTaskDto(
      taskId: textOrNull(json['task_id']),
      title: textOrNull(json['title']),
      status: textOrNull(json['status']),
      remark: textOrNull(json['remark']),
    );

Map<String, dynamic> _$TimesheetTaskDtoToJson(_TimesheetTaskDto instance) =>
    <String, dynamic>{
      'task_id': instance.taskId,
      'title': instance.title,
      'status': instance.status,
      'remark': instance.remark,
    };
