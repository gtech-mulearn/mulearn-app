// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_team_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InternTeamDto _$InternTeamDtoFromJson(Map<String, dynamic> json) =>
    _InternTeamDto(
      id: json['id'] as String,
      name: textOrNull(json['name']),
      code: textOrNull(json['code']),
    );

Map<String, dynamic> _$InternTeamDtoToJson(_InternTeamDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
    };
