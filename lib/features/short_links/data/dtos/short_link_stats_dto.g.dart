// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'short_link_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShortLinkStatsDto _$ShortLinkStatsDtoFromJson(Map<String, dynamic> json) =>
    _ShortLinkStatsDto(
      totalClicks: (json['total_clicks'] as num?)?.toInt() ?? 0,
      browsers:
          (json['browsers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      platforms:
          (json['platforms'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      devices:
          (json['devices'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      sources:
          (json['sources'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      countries:
          (json['countries'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      region:
          (json['region'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      city:
          (json['city'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      timeBasedData:
          json['time_based_data'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
      longUrl: json['long_url'] as String? ?? '',
      shortUrl: json['short_url'] as String? ?? '',
      title: json['title'] as String? ?? '',
      createdBy: json['created_by'] as String?,
      updatedBy: json['updated_by'] as String?,
    );

Map<String, dynamic> _$ShortLinkStatsDtoToJson(_ShortLinkStatsDto instance) =>
    <String, dynamic>{
      'total_clicks': instance.totalClicks,
      'browsers': instance.browsers,
      'platforms': instance.platforms,
      'devices': instance.devices,
      'sources': instance.sources,
      'countries': instance.countries,
      'region': instance.region,
      'city': instance.city,
      'time_based_data': instance.timeBasedData,
      'long_url': instance.longUrl,
      'short_url': instance.shortUrl,
      'title': instance.title,
      'created_by': instance.createdBy,
      'updated_by': instance.updatedBy,
    };
