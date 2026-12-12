import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_admin.freezed.dart';

/// Global push engine limits and defaults.
@freezed
abstract class PushGlobalConfig with _$PushGlobalConfig {
  const factory PushGlobalConfig({
    required bool killSwitch,
    required int dailyCap,
    required int engagementDailyCap,
    required int maxPerMinute,
    required int defaultQuietStart,
    required int defaultQuietEnd,
    required String defaultTimezone,
    required int nudgeWindowStart,
    required int nudgeWindowEnd,
  }) = _PushGlobalConfig;
}

/// One engagement rule's summary configuration.
@freezed
abstract class PushRuleConfig with _$PushRuleConfig {
  const factory PushRuleConfig({
    required String key,
    required bool enabled,
    required int weight,
    required bool urgent,
  }) = _PushRuleConfig;
}

/// Full push engine config returned by `/api/v1/push/admin/config/`.
@freezed
abstract class PushAdminConfig with _$PushAdminConfig {
  const factory PushAdminConfig({
    required bool configured,
    required PushGlobalConfig global,
    required List<PushRuleConfig> rules,
    required Map<String, bool> types,
  }) = _PushAdminConfig;
}
