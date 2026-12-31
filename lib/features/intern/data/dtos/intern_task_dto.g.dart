// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InternTaskDto _$InternTaskDtoFromJson(
  Map<String, dynamic> json,
) => _InternTaskDto(
  id: json['id'] as String,
  title: textOrNull(json['title']),
  description: textOrNull(json['description']),
  acceptanceCriteria: textOrNull(json['acceptance_criteria']),
  hashtag: textOrNull(json['hashtag']),
  category: textOrNull(json['category']),
  complexity: textOrNull(json['complexity']),
  status: textOrNull(json['status']),
  deadline: tryParseDay(json['deadline']),
  team: json['team'] == null
      ? null
      : InternTeamDto.fromJson(json['team'] as Map<String, dynamic>),
  remark: textOrNull(json['remark']),
  createdByName: textOrNull(json['created_by_name']),
  createdAt: instantOrNull(json['created_at']),
  updatedAt: instantOrNull(json['updated_at']),
  outputLink: textOrNull(json['output_link']),
  submittedAt: instantOrNull(json['submitted_at']),
  daysLate: intOrNull(json['days_late']),
  lateReason: textOrNull(json['late_reason']),
  lateReasonStatus: textOrNull(json['late_reason_status']),
  lateReasonRequired: json['late_reason_required'] == null
      ? false
      : isTrue(json['late_reason_required']),
  isVerified: json['is_verified'] == null ? false : isTrue(json['is_verified']),
  appraisalStatus: textOrNull(json['appraisal_status']),
  pendingKarma: intOrNull(json['pending_karma']),
  karmaAwarded: intOrNull(json['karma_awarded']),
  appraisal: json['appraisal'] == null
      ? null
      : TaskAppraisalDto.fromJson(json['appraisal'] as Map<String, dynamic>),
);

Map<String, dynamic> _$InternTaskDtoToJson(_InternTaskDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'acceptance_criteria': instance.acceptanceCriteria,
      'hashtag': instance.hashtag,
      'category': instance.category,
      'complexity': instance.complexity,
      'status': instance.status,
      'deadline': instance.deadline?.toIso8601String(),
      'team': instance.team,
      'remark': instance.remark,
      'created_by_name': instance.createdByName,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'output_link': instance.outputLink,
      'submitted_at': instance.submittedAt?.toIso8601String(),
      'days_late': instance.daysLate,
      'late_reason': instance.lateReason,
      'late_reason_status': instance.lateReasonStatus,
      'late_reason_required': instance.lateReasonRequired,
      'is_verified': instance.isVerified,
      'appraisal_status': instance.appraisalStatus,
      'pending_karma': instance.pendingKarma,
      'karma_awarded': instance.karmaAwarded,
      'appraisal': instance.appraisal,
    };
