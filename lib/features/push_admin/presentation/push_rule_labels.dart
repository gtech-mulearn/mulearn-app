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
