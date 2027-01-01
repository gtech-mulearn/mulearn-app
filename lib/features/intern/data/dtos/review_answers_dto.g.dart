// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_answers_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewAnswersDto _$ReviewAnswersDtoFromJson(Map<String, dynamic> json) =>
    _ReviewAnswersDto(
      rating: intOrNull(json['rating']),
      learnings: textOrNull(json['learnings']),
      challengesFaced: textOrNull(json['challenges_faced']),
      nextMonthPlan: textOrNull(json['next_month_plan']),
    );

Map<String, dynamic> _$ReviewAnswersDtoToJson(_ReviewAnswersDto instance) =>
    <String, dynamic>{
      'rating': instance.rating,
      'learnings': instance.learnings,
      'challenges_faced': instance.challengesFaced,
      'next_month_plan': instance.nextMonthPlan,
    };
