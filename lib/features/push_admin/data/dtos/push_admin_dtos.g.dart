// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_admin_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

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
