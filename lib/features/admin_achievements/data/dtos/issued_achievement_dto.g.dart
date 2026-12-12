// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issued_achievement_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IssuedAchievementDto _$IssuedAchievementDtoFromJson(
  Map<String, dynamic> json,
) => _IssuedAchievementDto(
  id: json['id'] as String,
  muid: json['muid'] as String? ?? '',
  userName: json['user_name'] as String? ?? '',
  achievementName: json['achievement_name'] as String? ?? '',
  isIssued: json['is_issued'] as bool? ?? false,
  createdAt: json['created_at'] as String?,
  issuedBy: json['issued_by'] as String?,
);

Map<String, dynamic> _$IssuedAchievementDtoToJson(
  _IssuedAchievementDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'muid': instance.muid,
  'user_name': instance.userName,
  'achievement_name': instance.achievementName,
  'is_issued': instance.isIssued,
  'created_at': instance.createdAt,
  'issued_by': instance.issuedBy,
};
