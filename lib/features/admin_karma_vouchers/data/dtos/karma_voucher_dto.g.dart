// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'karma_voucher_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KarmaVoucherDto _$KarmaVoucherDtoFromJson(Map<String, dynamic> json) =>
    _KarmaVoucherDto(
      id: json['id'] as String,
      code: json['code'] as String? ?? '',
      user: json['user'] as String? ?? '',
      muid: json['muid'] as String? ?? '',
      task: json['task'] as String? ?? '',
      hashtag: json['hashtag'] as String? ?? '',
      karma: (json['karma'] as num?)?.toInt() ?? 0,
      month: json['month'] as String? ?? '',
      claimed: json['claimed'] as bool? ?? false,
      week: json['week'] as String?,
      event: json['event'] as String?,
      description: json['description'] as String?,
      createdBy: json['created_by'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$KarmaVoucherDtoToJson(_KarmaVoucherDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'user': instance.user,
      'muid': instance.muid,
      'task': instance.task,
      'hashtag': instance.hashtag,
      'karma': instance.karma,
      'month': instance.month,
      'claimed': instance.claimed,
      'week': instance.week,
      'event': instance.event,
      'description': instance.description,
      'created_by': instance.createdBy,
      'created_at': instance.createdAt,
    };
