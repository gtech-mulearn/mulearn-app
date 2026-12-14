import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

/// The engagement rules the backend knows (`api/push/config.py`), by key:
/// the reminder each one sends, as people read it.
const _ruleNames = <String, String>{
  'MEETING_SOON': 'Circle meeting soon',
  'EVENT_SOON': 'Event coming up',
  'STREAK_RESCUE': 'Keep the streak',
  'COMEBACK': 'Come back',
};

/// A reminder's name: "Keep the streak" for `STREAK_RESCUE`, else the key
/// in words.
String pushRuleName(String key) => _ruleNames[key] ?? pushCodeWords(key);

/// A backend code in words: "LC_JOIN_REQUEST" is "Circle join request".
String pushCodeWords(String code) {
  final words = [
    for (final w in code.split('_'))
      if (w == 'LC') 'circle' else if (w.isNotEmpty) w.toLowerCase(),
  ];
  if (words.isEmpty) return code;
  final text = words.join(' ');
  return '${text[0].toUpperCase()}${text.substring(1)}';
}

/// "10:00 PM" for 22, held together so a line never breaks before its AM
/// or PM. 24 (a window's end) is midnight, "12:00 AM".
String pushHourLabel(int hour) =>
    formatTime(DateTime(2000, 1, 1, hour)).replaceAll(' ', '\u00a0');

/// What a reminder does, from its own settings as the engine reads them
/// (`api/push/engine.py`); null for a rule the app doesn't know or one
/// whose settings are missing.
String? pushRuleAbout(PushRuleConfig rule) {
  int? n(String key) => switch (rule.values[key]) {
    final num v => v.toInt(),
    _ => null,
  };
  return switch (rule.key) {
    // Meetings starting between the two leads from now.
    'MEETING_SOON' => switch ((n('lead_minutes_min'), n('lead_minutes_max'))) {
      (final lo?, final hi?) =>
        '${_minutesSpan(lo, hi)} before a meeting of the person’s circle.',
      _ => null,
    },
    // Events starting within the lead.
    'EVENT_SOON' => switch (n('lead_hours')) {
      final h? =>
        'Up to ${_count(h, 'hour')} before an event they marked '
            'interested.',
      null => null,
    },
    // Local hour in [start, end), no karma today, a streak of the minimum.
    'STREAK_RESCUE' => switch ((
      n('local_hour_start'),
      n('local_hour_end'),
      n('min_streak_days'),
    )) {
      (final from?, final to?, final days?) =>
        'Between ${pushHourLabel(from)} and ${pushHourLabel(to)}, when a '
            '$days+ day karma streak would break today.',
      _ => null,
    },
    // Each tier once per absence; the copy counts new tasks when there are.
    'COMEBACK' => switch (rule.values['tiers_days']) {
      final List<Object?> tiers
          when tiers.isNotEmpty && tiers.every((t) => t is num) =>
        'After ${_and([for (final t in tiers) '${(t! as num).toInt()}'])} '
            'days away, with what’s new in their groups.',
      _ => null,
    },
    _ => null,
  };
}

/// "1–2 hours" for 60 and 120 minutes, "45–90 minutes" otherwise.
String _minutesSpan(int lo, int hi) {
  final hours = lo % 60 == 0 && hi % 60 == 0;
  final a = hours ? lo ~/ 60 : lo;
  final b = hours ? hi ~/ 60 : hi;
  final unit = hours ? 'hour' : 'minute';
  return a == b ? _count(b, unit) : '$a–${_count(b, unit)}';
}

String _count(int n, String unit) => '$n ${n == 1 ? unit : '${unit}s'}';

/// "3, 7, 14 and 30".
String _and(List<String> items) => items.length < 2
    ? items.join()
    : '${items.sublist(0, items.length - 1).join(', ')} and ${items.last}';
