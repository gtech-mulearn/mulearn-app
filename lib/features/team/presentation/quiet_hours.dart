import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';

/// UTC offsets of the time zones the app can place a moment in without a
/// time zone database. None of them changes for daylight saving.
const _fixedOffsets = <String, Duration>{
  'Asia/Kolkata': Duration(hours: 5, minutes: 30),
  'UTC': Duration.zero,
  'Etc/UTC': Duration.zero,
};

/// Whether [moment] falls in the default quiet hours of [global], in its
/// default time zone, read as the backend reads quiet hours
/// (`api/push/policy.py` `in_quiet_hours`): from the start hour (in) to the
/// end hour (out), past midnight when the start is later, and never when
/// they are equal. False when the app can't place a moment in that zone.
bool inDefaultQuietHours(DateTime moment, PushGlobalConfig global) {
  final offset = _fixedOffsets[global.defaultTimezone];
  final start = global.defaultQuietStart;
  final end = global.defaultQuietEnd;
  if (offset == null || start == end) return false;
  final hour = moment.toUtc().add(offset).hour;
  return start < end
      ? start <= hour && hour < end
      : hour >= start || hour < end;
}

/// "10:00 PM – 8:00 AM, Asia/Kolkata": the default quiet hours, each time
/// held together so a line wraps at the dash.
String defaultQuietHoursLabel(PushGlobalConfig global) {
  String hour(int h) =>
      formatTime(DateTime(2000, 1, 1, h)).replaceAll(' ', '\u00a0');
  return '${hour(global.defaultQuietStart)} – '
      '${hour(global.defaultQuietEnd)}, ${global.defaultTimezone}';
}
