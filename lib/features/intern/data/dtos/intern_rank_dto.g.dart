// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_rank_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InternRankDto _$InternRankDtoFromJson(Map<String, dynamic> json) =>
    _InternRankDto(
      rank: (json['rank'] as num).toInt(),
      karma: intOrNull(json['karma']),
    );

Map<String, dynamic> _$InternRankDtoToJson(_InternRankDto instance) =>
    <String, dynamic>{'rank': instance.rank, 'karma': instance.karma};
