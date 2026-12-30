// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_timesheet_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InternTimesheetDto _$InternTimesheetDtoFromJson(Map<String, dynamic> json) =>
    _InternTimesheetDto(
      id: json['id'] as String,
      entryDate: tryParseDay(json['entry_date']),
      hours: doubleOrNull(json['hours']),
      description: textOrNull(json['description']),
      task: json['task'] == null
          ? const <Map<String, dynamic>>[]
          : objectsIn(json['task']),
      blockers: textOrNull(json['blockers']),
      endOfDayNote: textOrNull(json['end_of_day_note']),
      editReason: textOrNull(json['edit_reason']),
      reviewNote: textOrNull(json['review_note']),
      reviewedBy: personName(json['reviewed_by']),
      reviewedAt: instantOrNull(json['reviewed_at']),
      team: json['team'] == null
          ? null
          : InternTeamDto.fromJson(json['team'] as Map<String, dynamic>),
      isCurrentTeam: json['is_current_team'] as bool?,
      createdAt: instantOrNull(json['created_at']),
    );

Map<String, dynamic> _$InternTimesheetDtoToJson(_InternTimesheetDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'entry_date': instance.entryDate?.toIso8601String(),
      'hours': instance.hours,
      'description': instance.description,
      'task': instance.task,
      'blockers': instance.blockers,
      'end_of_day_note': instance.endOfDayNote,
      'edit_reason': instance.editReason,
      'review_note': instance.reviewNote,
      'reviewed_by': instance.reviewedBy,
      'reviewed_at': instance.reviewedAt?.toIso8601String(),
      'team': instance.team,
      'is_current_team': instance.isCurrentTeam,
      'created_at': instance.createdAt?.toIso8601String(),
    };
