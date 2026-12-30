// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_appraisal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskAppraisalDto _$TaskAppraisalDtoFromJson(Map<String, dynamic> json) =>
    _TaskAppraisalDto(
      karma: intOrNull(json['karma']),
      rating: textOrNull(json['rating']),
      complexity: textOrNull(json['complexity']),
      daysLate: intOrNull(json['days_late']),
      lateCut: intOrNull(json['late_cut']),
      isAdjusted: json['is_adjusted'] == null
          ? false
          : isTrue(json['is_adjusted']),
      adjustmentReason: textOrNull(json['adjustment_reason']),
      appraisedAt: instantOrNull(json['appraised_at']),
    );

Map<String, dynamic> _$TaskAppraisalDtoToJson(_TaskAppraisalDto instance) =>
    <String, dynamic>{
      'karma': instance.karma,
      'rating': instance.rating,
      'complexity': instance.complexity,
      'days_late': instance.daysLate,
      'late_cut': instance.lateCut,
      'is_adjusted': instance.isAdjusted,
      'adjustment_reason': instance.adjustmentReason,
      'appraised_at': instance.appraisedAt?.toIso8601String(),
    };
