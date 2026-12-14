import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/features/push_admin/presentation/push_rule_labels.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';

/// Why pushes weren't sent, after their count: "150 in quiet hours".
const _notSent = <String, String>{
  'skipped_pref': 'turned off',
  'skipped_quiet': 'in quiet hours',
  'skipped_cap': 'over the daily limit',
  'skipped_cooldown': 'in cooldown',
  'skipped_disabled': 'while paused',
  'no_device': 'without a phone',
  'deferred': 'held for later',
};

/// The kind of push a line counts: "Campaigns", "Reminders", "Test pushes",
/// or an activity's notification type in words ("Karma awarded").
String pushKindLabel(PushStatsLine l) => switch (l.source) {
  'campaign' => 'Campaigns',
  'engagement' => 'Reminders',
  'test' => 'Test pushes',
  _ => pushCodeWords(l.kind),
};

/// A line's details under its sent count: how many were opened, failed and
/// not sent and why (largest first); null when there is nothing to say.
String? pushLineNote(PushStatsLine l) {
  final notSent = l.skipped.entries.where((e) => e.value > 0).toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  final parts = [
    if (l.sent > 0) '${(100 * l.opened / l.sent).round()}% opened',
    if (l.failed > 0) '${formatCount(l.failed)} failed',
    for (final e in notSent) '${formatCount(e.value)} ${_whyNotSent(e.key)}',
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

String _whyNotSent(String status) =>
    _notSent[status] ?? pushCodeWords(status).toLowerCase();

/// A copy version's line: "Keep the streak · b".
String pushVersionLabel(PushVersionStat v) =>
    [pushRuleName(v.group), if (v.key.isNotEmpty) v.key].join(' · ');

/// Under a version's sent count: "120 opened · 31%".
String? pushVersionNote(PushVersionStat v) => v.sent == 0
    ? null
    : '${formatCount(v.opened)} opened · ${(100 * v.openRate).round()}%';
