// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AchievementDto _$AchievementDtoFromJson(Map<String, dynamic> json) =>
    _AchievementDto(
      id: json['id'] as String,
      achievementName: json['achievement_name'] as String,
      description: json['description'] as String?,
      icon: json['icon'] as String?,
      iconUrl: json['icon_url'] as String?,
      levelId: json['level_id'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      templateId: json['template_id'] as String?,
    );

Map<String, dynamic> _$AchievementDtoToJson(_AchievementDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'achievement_name': instance.achievementName,
      'description': instance.description,
      'icon': instance.icon,
      'icon_url': instance.iconUrl,
      'level_id': instance.levelId,
      'tags': instance.tags,
      'template_id': instance.templateId,
    };
