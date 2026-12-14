import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';
import 'package:mulearn_app/features/team/domain/entities/push_test_result.dart';
import 'package:mulearn_app/features/team/presentation/campaign_labels.dart';
import 'package:mulearn_app/features/team/presentation/push_stats_labels.dart';

PushStatsRow _row(
  String status,
  int count, {
  String source = 'campaign',
  String kind = 'CAMPAIGN',
  int opened = 0,
}) => PushStatsRow(
  source: source,
  kind: kind,
  status: status,
  count: count,
  opened: opened,
);

PushStatsLine _line({
  String source = 'campaign',
  String kind = 'CAMPAIGN',
  int sent = 0,
  int opened = 0,
  int failed = 0,
  Map<String, int> skipped = const {},
}) => PushStatsLine(
  source: source,
  kind: kind,
  sent: sent,
  opened: opened,
  failed: failed,
  skipped: skipped,
);

void main() {
  group('groupedLines', () {
    test('adds up sent, opened, failed and each status not sent', () {
      final stats = PushStats(
        days: 14,
        devices: 10,
        users: 8,
        rows: [
          _row('sent', 5, opened: 2),
          _row('skipped_quiet', 3),
          _row('failed', 1),
          _row('skipped_quiet', 2),
          _row('sent', 4, source: 'test', kind: 'TEST', opened: 1),
        ],
      );

      final lines = stats.groupedLines();
      expect(lines, hasLength(2));
      expect(lines.first.source, 'campaign');
      expect(lines.first.sent, 5);
      expect(lines.first.opened, 2);
      expect(lines.first.failed, 1);
      expect(lines.first.skipped, {'skipped_quiet': 5});
      expect(lines.last.source, 'test');
      expect(lines.last.sent, 4);
    });

    test('are ordered by total volume, not sent alone', () {
      final stats = PushStats(
        days: 7,
        devices: 1,
        users: 1,
        rows: [
          _row('sent', 1, source: 'activity', kind: 'EVENT_REMINDER'),
          _row('failed', 100),
        ],
      );

      expect(
        [for (final l in stats.groupedLines()) l.source],
        ['campaign', 'activity'],
      );
    });
  });

  group('copy versions', () {
    PushVersionStat v(String group, String key, int sent, int opened) =>
        PushVersionStat(group: group, key: key, sent: sent, opened: opened);

    test('are listed by reminder, then the best open rate first', () {
      final stats = PushStats(
        days: 14,
        devices: 0,
        users: 0,
        rows: const [],
        versions: [
          v('STREAK_RESCUE', 'a', 100, 10),
          v('COMEBACK', 'a', 10, 1),
          v('STREAK_RESCUE', 'b', 10, 5),
          v('STREAK_RESCUE', 'c', 0, 0),
        ],
      );
      expect(
        [for (final s in stats.sortedVersions()) '${s.group}:${s.key}'],
        ['COMEBACK:a', 'STREAK_RESCUE:b', 'STREAK_RESCUE:a', 'STREAK_RESCUE:c'],
      );
    });

    test('read as the reminder and the version, with opens', () {
      expect(
        pushVersionLabel(v('STREAK_RESCUE', 'b', 0, 0)),
        'Keep the streak · b',
      );
      expect(
        pushVersionLabel(v('MEETING_SOON', 'a', 0, 0)),
        'Circle meeting soon · a',
      );
      expect(pushVersionLabel(v('NEW_RULE', '', 0, 0)), 'New rule');
      expect(
        pushVersionNote(v('COMEBACK', 'a', 1200, 372)),
        '372 opened · 31%',
      );
      expect(pushVersionNote(v('COMEBACK', 'a', 0, 0)), isNull);
    });
  });

  group('labels', () {
    test('a kind reads as words', () {
      expect(pushKindLabel(_line()), 'Campaigns');
      expect(pushKindLabel(_line(source: 'engagement')), 'Reminders');
      expect(pushKindLabel(_line(source: 'test')), 'Test pushes');
      expect(
        pushKindLabel(_line(source: 'activity', kind: 'KARMA_AWARDED')),
        'Karma awarded',
      );
      expect(
        pushKindLabel(_line(source: 'activity', kind: 'LC_JOIN_REQUEST')),
        'Circle join request',
      );
    });

    test('a note gives opens, failures and why the rest were not sent', () {
      expect(
        pushLineNote(
          _line(
            sent: 3900,
            opened: 780,
            failed: 70,
            skipped: const {
              'skipped_cap': 20,
              'skipped_quiet': 1500,
              'deferred': 0,
              'skipped_new_reason': 3,
            },
          ),
        ),
        '20% opened · 70 failed · 1,500 in quiet hours · '
        '20 over the daily limit · 3 skipped new reason',
      );
      expect(pushLineNote(_line(sent: 4)), '0% opened');
      expect(
        pushLineNote(_line(skipped: const {'no_device': 1})),
        '1 without a phone',
      );
      expect(pushLineNote(_line()), isNull);
    });

    test('a test push result says what happened', () {
      expect(
        testPushLabel(const PushTestResult(sent: 1)),
        'Test push sent. Check your phone.',
      );
      expect(
        // `sent` counts people, and a test push goes to one: the caller.
        testPushLabel(const PushTestResult(sent: 1, failed: 1)),
        'Test push sent. Check your phone.',
      );
      // The backend reports a push that reached no phone as an error; a
      // success without one still doesn't claim it was sent.
      expect(
        testPushLabel(const PushTestResult()),
        'No push was sent. Try again in a minute.',
      );
    });
  });
}
