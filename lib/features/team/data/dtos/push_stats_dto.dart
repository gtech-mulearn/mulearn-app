import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';

part 'push_stats_dto.freezed.dart';
part 'push_stats_dto.g.dart';

/// One item of `GET /api/v1/push/admin/stats/` `response.rows`: the
/// delivery log counted by `source`, `kind` and `status`, with how many were
/// [opened].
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

/// Parses `response` of `GET /api/v1/push/admin/stats/`:
/// `{days, devices: {devices, users}, rows: [...], variants: [{variant,
/// sent, opened}]}`. A malformed row or variant is skipped and reported.
PushStats parsePushStats(Map<String, dynamic> json, {required int days}) {
  final devices = json['devices'];
  return PushStats(
    days: (json['days'] as num?)?.toInt() ?? days,
    devices: devices is Map ? (devices['devices'] as num?)?.toInt() ?? 0 : 0,
    users: devices is Map ? (devices['users'] as num?)?.toInt() ?? 0 : 0,
    rows: parseEachOrReport(
      json['rows'] as List<dynamic>? ?? const [],
      (row) => PushStatsRowDto.fromJson(row).toDomain(),
      what: 'PushStatsRowDto',
    ),
    versions: parseEachOrReport(
      json['variants'] as List<dynamic>? ?? const [],
      _version,
      what: 'PushVersionStat',
    ),
  );
}

/// `{variant: "RULE:key", sent, opened}`; a variant without a colon is all
/// group.
PushVersionStat _version(Map<String, dynamic> json) {
  final variant = json['variant'] as String;
  final colon = variant.indexOf(':');
  return PushVersionStat(
    group: colon < 0 ? variant : variant.substring(0, colon),
    key: colon < 0 ? '' : variant.substring(colon + 1),
    sent: (json['sent'] as num?)?.toInt() ?? 0,
    opened: (json['opened'] as num?)?.toInt() ?? 0,
  );
}
