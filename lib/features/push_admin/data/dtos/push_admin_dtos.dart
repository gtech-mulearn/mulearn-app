import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

part 'push_admin_dtos.freezed.dart';
part 'push_admin_dtos.g.dart';

@freezed
abstract class PushGlobalConfigDto with _$PushGlobalConfigDto {
  const factory PushGlobalConfigDto({
    @Default(false) bool killSwitch,
    @Default(6) int dailyCap,
    @Default(1) int engagementDailyCap,
    @Default(6000) int maxPerMinute,
    @Default(22) int defaultQuietStart,
    @Default(8) int defaultQuietEnd,
    @Default('Asia/Kolkata') String defaultTimezone,
    @Default(10) int nudgeWindowStart,
    @Default(20) int nudgeWindowEnd,
  }) = _PushGlobalConfigDto;

  const PushGlobalConfigDto._();

  factory PushGlobalConfigDto.fromJson(Map<String, dynamic> json) =>
      _$PushGlobalConfigDtoFromJson(json);

  PushGlobalConfig toDomain() => PushGlobalConfig(
    killSwitch: killSwitch,
    dailyCap: dailyCap,
    engagementDailyCap: engagementDailyCap,
    maxPerMinute: maxPerMinute,
    defaultQuietStart: defaultQuietStart,
    defaultQuietEnd: defaultQuietEnd,
    defaultTimezone: defaultTimezone,
    nudgeWindowStart: nudgeWindowStart,
    nudgeWindowEnd: nudgeWindowEnd,
  );
}

/// What a save accepts (`GLOBAL_LIMITS`, `api/push/views.py`), for a
/// backend that doesn't send `limits` yet.
const _knownLimits = <String, PushLimit>{
  'daily_cap': (min: 0, max: 50),
  'engagement_daily_cap': (min: 0, max: 10),
  'max_per_minute': (min: 60, max: 60000),
  'default_quiet_start': (min: 0, max: 23),
  'default_quiet_end': (min: 0, max: 23),
  'nudge_window_start': (min: 0, max: 23),
  'nudge_window_end': (min: 1, max: 24),
};

/// Parses `/api/v1/push/admin/config/` into [PushAdminConfig].
PushAdminConfig parsePushAdminConfig(Map<String, dynamic> json) {
  final globalJson = json['global'] as Map<String, dynamic>? ?? const {};
  final rulesJson = json['rules'] as Map<String, dynamic>? ?? const {};
  final typesJson = json['types'] as Map<String, dynamic>? ?? const {};
  final limitsJson = json['limits'] as Map<String, dynamic>? ?? const {};

  final rules = <PushRuleConfig>[];
  for (final entry in rulesJson.entries) {
    final map = entry.value;
    if (map is Map<String, dynamic>) {
      rules.add(
        PushRuleConfig(
          key: entry.key,
          enabled: map['enabled'] != false,
          weight: (map['weight'] as num?)?.toInt() ?? 0,
          urgent: map['urgent'] == true,
          values: {
            for (final e in map.entries)
              if (e.key != 'variants') e.key: e.value,
          },
        ),
      );
    }
  }
  rules.sort((a, b) => b.weight.compareTo(a.weight));

  final types = <String, bool>{
    for (final entry in typesJson.entries) entry.key: entry.value == true,
  };

  return PushAdminConfig(
    configured: json['configured'] == true,
    global: PushGlobalConfigDto.fromJson(globalJson).toDomain(),
    rules: rules,
    types: types,
    limits: {
      ..._knownLimits,
      for (final e in limitsJson.entries)
        if (e.value case [final num min, final num max])
          e.key: (min: min.toInt(), max: max.toInt()),
    },
  );
}
