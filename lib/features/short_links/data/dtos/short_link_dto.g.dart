// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'short_link_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShortLinkDto _$ShortLinkDtoFromJson(Map<String, dynamic> json) =>
    _ShortLinkDto(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      longUrl: json['long_url'] as String? ?? '',
      shortUrl: json['short_url'] as String? ?? '',
      createdBy: json['created_by'] as String?,
      updatedBy: json['updated_by'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ShortLinkDtoToJson(_ShortLinkDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'long_url': instance.longUrl,
      'short_url': instance.shortUrl,
      'created_by': instance.createdBy,
      'updated_by': instance.updatedBy,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
