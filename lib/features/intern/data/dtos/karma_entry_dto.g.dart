// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'karma_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KarmaEntryDto _$KarmaEntryDtoFromJson(Map<String, dynamic> json) =>
    _KarmaEntryDto(
      id: json['id'] as String,
      taskTitle: json['task_title'] as String,
      hashtag: textOrNull(json['hashtag']),
      source: textOrNull(json['source']),
      karma: intOrNull(json['karma']),
      createdAt: instantOrNull(json['created_at']),
    );

Map<String, dynamic> _$KarmaEntryDtoToJson(_KarmaEntryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'task_title': instance.taskTitle,
      'hashtag': instance.hashtag,
      'source': instance.source,
      'karma': instance.karma,
      'created_at': instance.createdAt?.toIso8601String(),
    };
