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
      expect(
        testPushLabel(const PushTestResult(deferred: 1, retryAfter: 30)),
        'Pushes are busy. Try again in 30 s.',
      );
      expect(
        testPushLabel(const PushTestResult(deferred: 1)),
        'The test push is held back for now.',
      );
      expect(
        testPushLabel(const PushTestResult(failed: 2)),
        "The test push couldn't reach your phone.",
      );
      expect(
        testPushLabel(const PushTestResult()),
        'No push was sent: sign in on a phone first.',
      );
    });
  });
}
