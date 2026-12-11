// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_task_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminTaskRowDto _$AdminTaskRowDtoFromJson(Map<String, dynamic> json) =>
    _AdminTaskRowDto(
      id: json['id'] as String,
      title: json['title'] as String?,
      hashtag: json['hashtag'] as String?,
      active: json['active'] as bool?,
      karma: _int(json['karma']),
      variableKarma: json['variable_karma'] as bool?,
      ig: _text(json['ig']),
      type: _text(json['type']),
      level: _text(json['level']),
    );

Map<String, dynamic> _$AdminTaskRowDtoToJson(_AdminTaskRowDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'hashtag': instance.hashtag,
      'active': instance.active,
      'karma': instance.karma,
      'variable_karma': instance.variableKarma,
      'ig': instance.ig,
      'type': instance.type,
      'level': instance.level,
    };

_AdminTaskDto _$AdminTaskDtoFromJson(Map<String, dynamic> json) =>
    _AdminTaskDto(
      title: json['title'] as String?,
      hashtag: json['hashtag'] as String?,
      description: json['description'] as String?,
      karma: _int(json['karma']),
      active: json['active'] as bool?,
      variableKarma: json['variable_karma'] as bool?,
      usageCount: _int(json['usage_count']),
      ig: _text(json['ig']),
      type: _text(json['type']),
      level: _text(json['level']),
    );

Map<String, dynamic> _$AdminTaskDtoToJson(_AdminTaskDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'hashtag': instance.hashtag,
      'description': instance.description,
      'karma': instance.karma,
      'active': instance.active,
      'variable_karma': instance.variableKarma,
      'usage_count': instance.usageCount,
      'ig': instance.ig,
      'type': instance.type,
      'level': instance.level,
    };
