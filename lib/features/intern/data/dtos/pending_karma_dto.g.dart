// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_karma_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PendingKarmaDto _$PendingKarmaDtoFromJson(Map<String, dynamic> json) =>
    _PendingKarmaDto(
      taskId: json['task_id'] as String,
      taskTitle: json['task_title'] as String,
      pendingKarma: intOrNull(json['pending_karma']),
      submittedAt: instantOrNull(json['submitted_at']),
    );

Map<String, dynamic> _$PendingKarmaDtoToJson(_PendingKarmaDto instance) =>
    <String, dynamic>{
      'task_id': instance.taskId,
      'task_title': instance.taskTitle,
      'pending_karma': instance.pendingKarma,
      'submitted_at': instance.submittedAt?.toIso8601String(),
    };
