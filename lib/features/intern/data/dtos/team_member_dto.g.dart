// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_member_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamMemberDto _$TeamMemberDtoFromJson(Map<String, dynamic> json) =>
    _TeamMemberDto(
      muid: json['muid'] as String,
      fullName: textOrNull(json['full_name']),
      profilePic: textOrNull(json['profile_pic']),
      isLead: json['is_lead'] == null ? false : isTrue(json['is_lead']),
    );

Map<String, dynamic> _$TeamMemberDtoToJson(_TeamMemberDto instance) =>
    <String, dynamic>{
      'muid': instance.muid,
      'full_name': instance.fullName,
      'profile_pic': instance.profilePic,
      'is_lead': instance.isLead,
    };
