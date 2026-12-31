// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_review_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MonthlyReviewDto _$MonthlyReviewDtoFromJson(Map<String, dynamic> json) =>
    _MonthlyReviewDto(
      id: json['id'] as String,
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      monthlyReview: textOrNull(json['monthly_review']),
      taskRemarks: json['task_remarks'] == null
          ? null
          : ReviewAnswersDto.fromJson(
              json['task_remarks'] as Map<String, dynamic>,
            ),
      blockers: textOrNull(json['blockers']),
      suggestions: textOrNull(json['suggestions']),
      status: json['status'] as String?,
      reviewNote: textOrNull(json['review_note']),
      reviewedBy: personName(json['reviewed_by']),
      reviewedAt: instantOrNull(json['reviewed_at']),
      team: json['team'] == null
          ? null
          : InternTeamDto.fromJson(json['team'] as Map<String, dynamic>),
      leaveDays: intOrNull(json['leave_days']),
      tasksCompleted: json['tasks_completed'] == null
          ? const <Map<String, dynamic>>[]
          : objectsIn(json['tasks_completed']),
      createdAt: instantOrNull(json['created_at']),
      updatedAt: instantOrNull(json['updated_at']),
    );

Map<String, dynamic> _$MonthlyReviewDtoToJson(_MonthlyReviewDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'year': instance.year,
      'month': instance.month,
      'monthly_review': instance.monthlyReview,
      'task_remarks': instance.taskRemarks,
      'blockers': instance.blockers,
      'suggestions': instance.suggestions,
      'status': instance.status,
      'review_note': instance.reviewNote,
      'reviewed_by': instance.reviewedBy,
      'reviewed_at': instance.reviewedAt?.toIso8601String(),
      'team': instance.team,
      'leave_days': instance.leaveDays,
      'tasks_completed': instance.tasksCompleted,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
