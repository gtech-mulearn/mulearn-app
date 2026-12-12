// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_achievement_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminAchievementDto _$AdminAchievementDtoFromJson(Map<String, dynamic> json) =>
    _AdminAchievementDto(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      type: json['type'] as String?,
      tags: json['tags'] == null
          ? const <String>[]
          : _tagsFromJson(json['tags']),
      hasVc: json['has_vc'] as bool? ?? false,
    );

Map<String, dynamic> _$AdminAchievementDtoToJson(
  _AdminAchievementDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'type': instance.type,
  'tags': instance.tags,
  'has_vc': instance.hasVc,
};
