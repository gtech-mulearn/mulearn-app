// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ranked_intern_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RankedInternDto _$RankedInternDtoFromJson(Map<String, dynamic> json) =>
    _RankedInternDto(
      rank: (json['rank'] as num).toInt(),
      muid: json['muid'] as String,
      fullName: textOrNull(json['full_name']),
      profilePic: textOrNull(json['profile_pic']),
      team: json['team'] == null
          ? null
          : InternTeamDto.fromJson(json['team'] as Map<String, dynamic>),
      karma: intOrNull(json['karma']),
    );

Map<String, dynamic> _$RankedInternDtoToJson(_RankedInternDto instance) =>
    <String, dynamic>{
      'rank': instance.rank,
      'muid': instance.muid,
      'full_name': instance.fullName,
      'profile_pic': instance.profilePic,
      'team': instance.team,
      'karma': instance.karma,
    };
