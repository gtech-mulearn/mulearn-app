// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_month_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewMonthDto _$ReviewMonthDtoFromJson(Map<String, dynamic> json) =>
    _ReviewMonthDto(
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      opensOn: tryParseDay(json['opens_on']),
      closesOn: tryParseDay(json['closes_on']),
      windowOpen: json['window_open'] == null
          ? false
          : isTrue(json['window_open']),
      existingReview: json['existing_review'] as Map<String, dynamic>?,
      leaveDays: intOrNull(json['leave_days']),
      tasks: json['tasks'] == null
          ? const <Map<String, dynamic>>[]
          : objectsIn(json['tasks']),
    );

Map<String, dynamic> _$ReviewMonthDtoToJson(_ReviewMonthDto instance) =>
    <String, dynamic>{
      'year': instance.year,
      'month': instance.month,
      'opens_on': instance.opensOn?.toIso8601String(),
      'closes_on': instance.closesOn?.toIso8601String(),
      'window_open': instance.windowOpen,
      'existing_review': instance.existingReview,
      'leave_days': instance.leaveDays,
      'tasks': instance.tasks,
    };
