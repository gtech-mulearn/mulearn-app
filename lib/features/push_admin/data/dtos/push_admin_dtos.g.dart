// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_admin_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PushAudienceDto _$PushAudienceDtoFromJson(Map<String, dynamic> json) =>
    _PushAudienceDto(
      type: json['type'] as String,
      ids:
          (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
    );

Map<String, dynamic> _$PushAudienceDtoToJson(_PushAudienceDto instance) =>
    <String, dynamic>{'type': instance.type, 'ids': instance.ids};

_PushCampaignDto _$PushCampaignDtoFromJson(Map<String, dynamic> json) =>
    _PushCampaignDto(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      audience: PushAudienceDto.fromJson(
        json['audience'] as Map<String, dynamic>,
      ),
      status: json['status'] as String,
      respectQuietHours: json['respect_quiet_hours'] as bool,
      createdAt: json['created_at'] as String,
      targetCount: (json['target_count'] as num?)?.toInt() ?? 0,
      sentCount: (json['sent_count'] as num?)?.toInt() ?? 0,
      skippedCount: (json['skipped_count'] as num?)?.toInt() ?? 0,
      failedCount: (json['failed_count'] as num?)?.toInt() ?? 0,
      route: json['route'] as String?,
      scheduledAt: json['scheduled_at'] as String?,
      sentAt: json['sent_at'] as String?,
      createdBy: json['created_by'] as String?,
    );

Map<String, dynamic> _$PushCampaignDtoToJson(_PushCampaignDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'audience': instance.audience,
      'status': instance.status,
      'respect_quiet_hours': instance.respectQuietHours,
      'created_at': instance.createdAt,
      'target_count': instance.targetCount,
      'sent_count': instance.sentCount,
      'skipped_count': instance.skippedCount,
      'failed_count': instance.failedCount,
      'route': instance.route,
      'scheduled_at': instance.scheduledAt,
      'sent_at': instance.sentAt,
      'created_by': instance.createdBy,
    };

_PushTestResultDto _$PushTestResultDtoFromJson(Map<String, dynamic> json) =>
    _PushTestResultDto(
      sent: (json['sent'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
      deferred: (json['deferred'] as num?)?.toInt() ?? 0,
      retryAfter: (json['retry_after'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PushTestResultDtoToJson(_PushTestResultDto instance) =>
    <String, dynamic>{
      'sent': instance.sent,
      'failed': instance.failed,
      'deferred': instance.deferred,
      'retry_after': instance.retryAfter,
    };

_PushGlobalConfigDto _$PushGlobalConfigDtoFromJson(Map<String, dynamic> json) =>
    _PushGlobalConfigDto(
      killSwitch: json['kill_switch'] as bool? ?? false,
      dailyCap: (json['daily_cap'] as num?)?.toInt() ?? 6,
      engagementDailyCap: (json['engagement_daily_cap'] as num?)?.toInt() ?? 1,
      maxPerMinute: (json['max_per_minute'] as num?)?.toInt() ?? 6000,
      defaultQuietStart: (json['default_quiet_start'] as num?)?.toInt() ?? 22,
      defaultQuietEnd: (json['default_quiet_end'] as num?)?.toInt() ?? 8,
      defaultTimezone: json['default_timezone'] as String? ?? 'Asia/Kolkata',
      nudgeWindowStart: (json['nudge_window_start'] as num?)?.toInt() ?? 10,
      nudgeWindowEnd: (json['nudge_window_end'] as num?)?.toInt() ?? 20,
    );

Map<String, dynamic> _$PushGlobalConfigDtoToJson(
  _PushGlobalConfigDto instance,
) => <String, dynamic>{
  'kill_switch': instance.killSwitch,
  'daily_cap': instance.dailyCap,
  'engagement_daily_cap': instance.engagementDailyCap,
  'max_per_minute': instance.maxPerMinute,
  'default_quiet_start': instance.defaultQuietStart,
  'default_quiet_end': instance.defaultQuietEnd,
  'default_timezone': instance.defaultTimezone,
  'nudge_window_start': instance.nudgeWindowStart,
  'nudge_window_end': instance.nudgeWindowEnd,
};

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
