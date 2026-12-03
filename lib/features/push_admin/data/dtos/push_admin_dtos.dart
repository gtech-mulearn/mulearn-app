import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

part 'push_admin_dtos.freezed.dart';
part 'push_admin_dtos.g.dart';

@freezed
abstract class PushAudienceDto with _$PushAudienceDto {
  const factory PushAudienceDto({
    required String type,
    @Default(<String>[]) List<String> ids,
  }) = _PushAudienceDto;

  const PushAudienceDto._();

  factory PushAudienceDto.fromJson(Map<String, dynamic> json) =>
      _$PushAudienceDtoFromJson(json);

  PushAudience toDomain() => PushAudience(
    type: switch (type) {
      'roles' => PushAudienceType.roles,
      'igs' => PushAudienceType.igs,
      'colleges' => PushAudienceType.colleges,
      'muids' => PushAudienceType.muids,
      'all' => PushAudienceType.all,
      // Unknown: never shown as "Everyone".
      _ => PushAudienceType.custom,
    },
    ids: ids,
  );
}

@freezed
abstract class PushCampaignDto with _$PushCampaignDto {
  const factory PushCampaignDto({
    required String id,
    required String title,
    required String body,
    required PushAudienceDto audience,
    required String status,
    required bool respectQuietHours,
    required String createdAt,
    @Default(0) int targetCount,
    @Default(0) int sentCount,
    @Default(0) int skippedCount,
    @Default(0) int failedCount,
    String? route,
    String? scheduledAt,
    String? sentAt,
    String? createdBy,
  }) = _PushCampaignDto;

  const PushCampaignDto._();

  factory PushCampaignDto.fromJson(Map<String, dynamic> json) =>
      _$PushCampaignDtoFromJson(json);

  PushCampaign toDomain() => PushCampaign(
    id: id,
    title: title,
    body: body,
    route: route,
    audience: audience.toDomain(),
    status: switch (status) {
      'scheduled' => PushCampaignStatus.scheduled,
      'sending' => PushCampaignStatus.sending,
      'sent' => PushCampaignStatus.sent,
      'cancelled' => PushCampaignStatus.cancelled,
      'draft' => PushCampaignStatus.draft,
      // Unknown (like the team parser): no Send or Cancel offered.
      _ => PushCampaignStatus.failed,
    },
    scheduledAt: scheduledAt == null ? null : DateTime.tryParse(scheduledAt!),
    respectQuietHours: respectQuietHours,
    targetCount: targetCount,
    sentCount: sentCount,
    skippedCount: skippedCount,
    failedCount: failedCount,
    createdAt: DateTime.tryParse(createdAt) ?? DateTime.now(),
    sentAt: sentAt == null ? null : DateTime.tryParse(sentAt!),
    createdBy: createdBy,
  );
}

@freezed
abstract class PushTestResultDto with _$PushTestResultDto {
  const factory PushTestResultDto({
    @Default(0) int sent,
    @Default(0) int failed,
    @Default(0) int deferred,
    @Default(0) int retryAfter,
  }) = _PushTestResultDto;

  const PushTestResultDto._();

  factory PushTestResultDto.fromJson(Map<String, dynamic> json) =>
      _$PushTestResultDtoFromJson(json);

  PushTestResult toDomain() => PushTestResult(
    sent: sent,
    failed: failed,
    deferred: deferred,
    retryAfter: retryAfter,
  );
}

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

@freezed
abstract class PushStatsRowDto with _$PushStatsRowDto {
  const factory PushStatsRowDto({
    required String source,
    required String kind,
    required String status,
    @Default(0) int n,
    @Default(0) int opened,
  }) = _PushStatsRowDto;

  const PushStatsRowDto._();

  factory PushStatsRowDto.fromJson(Map<String, dynamic> json) =>
      _$PushStatsRowDtoFromJson(json);

  PushStatsRow toDomain() => PushStatsRow(
    source: source,
    kind: kind,
    status: status,
    count: n,
    opened: opened,
  );
}

/// Parses `/api/v1/push/admin/config/` into [PushAdminConfig].
PushAdminConfig parsePushAdminConfig(Map<String, dynamic> json) {
  final globalJson = json['global'] as Map<String, dynamic>? ?? const {};
  final rulesJson = json['rules'] as Map<String, dynamic>? ?? const {};
  final typesJson = json['types'] as Map<String, dynamic>? ?? const {};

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
  );
}

/// Parses `/api/v1/push/admin/stats/` into [PushStats].
PushStats parsePushStats(Map<String, dynamic> json) {
  final devicesMap = json['devices'] as Map<String, dynamic>? ?? const {};
  final rowsList = json['rows'] as List<dynamic>? ?? const [];
  return PushStats(
    days: (json['days'] as num?)?.toInt() ?? 14,
    devices: (devicesMap['devices'] as num?)?.toInt() ?? 0,
    users: (devicesMap['users'] as num?)?.toInt() ?? 0,
    rows: [
      for (final row in rowsList)
        if (row is Map<String, dynamic>)
          PushStatsRowDto.fromJson(row).toDomain(),
    ],
  );
}
