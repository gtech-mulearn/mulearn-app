import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_stats.freezed.dart';

/// Pushes logged over the last [days] (`AdminStatsAPI`, `api/push/views.py`),
/// with the active phones ([devices]) and the people they belong to
/// ([users]) as they are now.
@freezed
abstract class PushStats with _$PushStats {
  const factory PushStats({
    required int days,
    required int devices,
    required int users,
    required List<PushStatsRow> rows,

    /// How each copy version of a reminder did, sent pushes only.
    @Default(<PushVersionStat>[]) List<PushVersionStat> versions,
  }) = _PushStats;

  const PushStats._();

  /// The rows added up per `(source, kind)`, largest total first.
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

  /// [versions] by reminder, then the best open rate first, as the
  /// dashboard lists them.
  List<PushVersionStat> sortedVersions() => [...versions]
    ..sort((a, b) {
      final byGroup = a.group.compareTo(b.group);
      return byGroup != 0 ? byGroup : b.openRate.compareTo(a.openRate);
    });
}

/// One copy version of a reminder: the backend's `variant`, `RULE:key`,
/// split into the reminder ([group], an engagement rule key such as
/// `STREAK_RESCUE`) and the version ([key]), with how many were sent and
/// opened.
@freezed
abstract class PushVersionStat with _$PushVersionStat {
  const factory PushVersionStat({
    required String group,
    required String key,
    required int sent,
    required int opened,
  }) = _PushVersionStat;

  const PushVersionStat._();

  /// From 0 to 1; 0 when none was sent.
  double get openRate => sent == 0 ? 0 : opened / sent;
}

/// One `(source, kind, status)` count from the delivery log. [source] is
/// `activity`, `engagement`, `campaign` or `test`; [kind] is the
/// notification type for `activity`, else `ENGAGEMENT`, `CAMPAIGN` or
/// `TEST`.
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

/// One `(source, kind)` with its statuses added up. [skipped] holds every
/// status other than sent and failed (`skipped_quiet`, `no_device`,
/// `deferred`…) with its count.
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

class _MutableStatsLine {
  _MutableStatsLine({required this.source, required this.kind});

  final String source;
  final String kind;
  int sent = 0;
  int opened = 0;
  int failed = 0;
  final Map<String, int> skipped = {};
}
