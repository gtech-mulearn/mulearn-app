// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mentor_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MentorTaskDto _$MentorTaskDtoFromJson(Map<String, dynamic> json) =>
    _MentorTaskDto(
      id: json['id'] as String,
      title: _text(json['title']),
      hashtag: _text(json['hashtag']),
      description: _text(json['description']),
      karma: _int(json['karma']),
      bonusKarma: _int(json['bonus_karma']),
      bonusTime: _date(json['bonus_time']),
      variableKarma: json['variable_karma'] as bool?,
      usageCount: _int(json['usage_count']),
      ig: _text(json['ig']),
      type: _text(json['type']),
      level: _text(json['level']),
      approvalStatus: _text(json['approval_status']),
      rejectionReason: _text(json['rejection_reason']),
      createdAt: _date(json['created_at']),
      reviewedAt: _date(json['reviewed_at']),
      active: json['active'] as bool?,
      skills: json['skills'] as List<dynamic>?,
    );

Map<String, dynamic> _$MentorTaskDtoToJson(_MentorTaskDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'hashtag': instance.hashtag,
      'description': instance.description,
      'karma': instance.karma,
      'bonus_karma': instance.bonusKarma,
      'bonus_time': instance.bonusTime?.toIso8601String(),
      'variable_karma': instance.variableKarma,
      'usage_count': instance.usageCount,
      'ig': instance.ig,
      'type': instance.type,
      'level': instance.level,
      'approval_status': instance.approvalStatus,
      'rejection_reason': instance.rejectionReason,
      'created_at': instance.createdAt?.toIso8601String(),
      'reviewed_at': instance.reviewedAt?.toIso8601String(),
      'active': instance.active,
      'skills': instance.skills,
    };
