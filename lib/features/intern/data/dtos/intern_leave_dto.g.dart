// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_leave_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InternLeaveDto _$InternLeaveDtoFromJson(Map<String, dynamic> json) =>
    _InternLeaveDto(
      id: json['id'] as String,
      leaveType: json['leave_type'] as String?,
      startDate: tryParseDay(json['start_date']),
      endDate: tryParseDay(json['end_date']),
      reason: textOrNull(json['reason']),
      status: json['status'] as String?,
      reviewNote: textOrNull(json['review_note']),
      reviewedBy: personName(json['reviewed_by']),
      reviewedAt: instantOrNull(json['reviewed_at']),
      team: json['team'] == null
          ? null
          : InternTeamDto.fromJson(json['team'] as Map<String, dynamic>),
      createdAt: instantOrNull(json['created_at']),
    );

Map<String, dynamic> _$InternLeaveDtoToJson(_InternLeaveDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'leave_type': instance.leaveType,
      'start_date': instance.startDate?.toIso8601String(),
      'end_date': instance.endDate?.toIso8601String(),
      'reason': instance.reason,
      'status': instance.status,
      'review_note': instance.reviewNote,
      'reviewed_by': instance.reviewedBy,
      'reviewed_at': instance.reviewedAt?.toIso8601String(),
      'team': instance.team,
      'created_at': instance.createdAt?.toIso8601String(),
    };
