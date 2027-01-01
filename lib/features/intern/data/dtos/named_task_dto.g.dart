// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'named_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NamedTaskDto _$NamedTaskDtoFromJson(Map<String, dynamic> json) =>
    _NamedTaskDto(
      taskId: textOrNull(json['task_id']),
      title: textOrNull(json['title']),
      status: textOrNull(json['status']),
      finalStatus: textOrNull(json['final_status']),
      remark: textOrNull(json['remark']),
    );

Map<String, dynamic> _$NamedTaskDtoToJson(_NamedTaskDto instance) =>
    <String, dynamic>{
      'task_id': instance.taskId,
      'title': instance.title,
      'status': instance.status,
      'final_status': instance.finalStatus,
      'remark': instance.remark,
    };
