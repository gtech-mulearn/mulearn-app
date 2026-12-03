import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_admin.freezed.dart';

/// Target audience for an admin push campaign.
/// `custom` is a type this app doesn't know; it is shown, never created.
enum PushAudienceType { all, roles, igs, colleges, muids, custom }

/// Lifecycle state of a push campaign.
enum PushCampaignStatus { draft, scheduled, sending, sent, cancelled, failed }

/// Target audience descriptor.
@freezed
abstract class PushAudience with _$PushAudience {
  const factory PushAudience({
    required PushAudienceType type,
    @Default(<String>[]) List<String> ids,
  }) = _PushAudience;
}

/// An admin-written push campaign.
@freezed
abstract class PushCampaign with _$PushCampaign {
  const factory PushCampaign({
    required String id,
    required String title,
    required String body,
    required PushAudience audience,
    required PushCampaignStatus status,
    required bool respectQuietHours,
    required int targetCount,
    required int sentCount,
    required int skippedCount,
    required int failedCount,
    required DateTime createdAt,
    String? route,
    DateTime? scheduledAt,
    DateTime? sentAt,
    String? createdBy,
  }) = _PushCampaign;
}

/// Payload for creating a push campaign.
@freezed
abstract class PushCampaignInput with _$PushCampaignInput {
  const factory PushCampaignInput({
    required String title,
    required String body,
    required PushAudience audience,
    required bool respectQuietHours,
    String? route,
    DateTime? scheduledAt,
  }) = _PushCampaignInput;
}

/// Payload for sending a test push to the caller's own devices.
@freezed
abstract class PushTestInput with _$PushTestInput {
  const factory PushTestInput({
    required String title,
    required String body,
    String? route,
  }) = _PushTestInput;
}

/// Outcome of `POST /api/v1/push/admin/test/`.
@freezed
abstract class PushTestResult with _$PushTestResult {
  const factory PushTestResult({
    @Default(0) int sent,
    @Default(0) int failed,
    @Default(0) int deferred,
    @Default(0) int retryAfter,
  }) = _PushTestResult;
}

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

/// Raw delivery log breakdown row.
@freezed
abstract class PushStatsRow with _$PushStatsRow {
  const factory PushStatsRow({
    required String source,
    required String kind,
    required String status,
    required int count,
    required int opened,
  }) = _PushStatsRow;
}

/// Aggregated stats per `(source, kind)`.
@freezed
abstract class PushStatsLine with _$PushStatsLine {
  const factory PushStatsLine({
    required String source,
    required String kind,
    required int sent,
    required int opened,
    required int failed,
    required Map<String, int> skipped,
  }) = _PushStatsLine;
}

/// Delivery, skip, and open-rate summary from `/api/v1/push/admin/stats/`.
@freezed
abstract class PushStats with _$PushStats {
  const factory PushStats({
    required int days,
    required int devices,
    required int users,
    required List<PushStatsRow> rows,
  }) = _PushStats;

  const PushStats._();

  /// Groups raw rows by `(source, kind)` for display, sorted by total volume.
  List<PushStatsLine> groupedLines() {
    final map = <String, _MutableStatsLine>{};
    for (final r in rows) {
      final key = '${r.source}:${r.kind}';
      final entry = map.putIfAbsent(
        key,
        () => _MutableStatsLine(source: r.source, kind: r.kind),
      );
      if (r.status == 'sent') {
        entry
          ..sent += r.count
          ..opened += r.opened;
      } else if (r.status == 'failed') {
        entry.failed += r.count;
      } else {
        entry.skipped[r.status] = (entry.skipped[r.status] ?? 0) + r.count;
      }
    }
    return [
      for (final e in map.values)
        PushStatsLine(
          source: e.source,
          kind: e.kind,
          sent: e.sent,
          opened: e.opened,
          failed: e.failed,
          skipped: Map.unmodifiable(e.skipped),
        ),
    ]..sort((a, b) => _volume(b).compareTo(_volume(a)));
  }

  static int _volume(PushStatsLine l) =>
      l.sent + l.failed + l.skipped.values.fold(0, (sum, n) => sum + n);
}

class _MutableStatsLine {
  _MutableStatsLine({required this.source, required this.kind});

  final String source;
  final String kind;
  int sent = 0;
  int opened = 0;
  int failed = 0;
  final Map<String, int> skipped = {};
}
