// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PushStatsRowDto _$PushStatsRowDtoFromJson(Map<String, dynamic> json) =>
    _PushStatsRowDto(
      source: json['source'] as String,
      kind: json['kind'] as String,
      status: json['status'] as String,
      n: (json['n'] as num?)?.toInt() ?? 0,
      opened: (json['opened'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PushStatsRowDtoToJson(_PushStatsRowDto instance) =>
    <String, dynamic>{
      'source': instance.source,
      'kind': instance.kind,
      'status': instance.status,
      'n': instance.n,
      'opened': instance.opened,
    };
