// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_overview_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InternOverviewDto _$InternOverviewDtoFromJson(Map<String, dynamic> json) =>
    _InternOverviewDto(
      team: json['team'] == null
          ? null
          : InternTeamDto.fromJson(json['team'] as Map<String, dynamic>),
      status: textOrNull(json['status']),
      joinDate: tryParseDay(json['join_date']),
      totalInternKarma: intOrNull(json['total_intern_karma']),
      completedTasks: intOrNull(json['completed_tasks']),
    );

Map<String, dynamic> _$InternOverviewDtoToJson(_InternOverviewDto instance) =>
    <String, dynamic>{
      'team': instance.team,
      'status': instance.status,
      'join_date': instance.joinDate?.toIso8601String(),
      'total_intern_karma': instance.totalInternKarma,
      'completed_tasks': instance.completedTasks,
    };
