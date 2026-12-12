import 'package:mulearn_app/core/utils/count_format.dart';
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
  _ => _words(l.kind),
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
    _notSent[status] ?? _words(status).toLowerCase();

/// A backend code in words: "LC_JOIN_REQUEST" is "Circle join request".
String _words(String code) {
  final words = [
    for (final w in code.split('_'))
      if (w == 'LC') 'circle' else if (w.isNotEmpty) w.toLowerCase(),
  ];
  if (words.isEmpty) return code;
  final text = words.join(' ');
  return '${text[0].toUpperCase()}${text.substring(1)}';
}
