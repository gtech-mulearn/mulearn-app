import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/leave_type.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_days.dart';
import 'package:mulearn_app/features/intern/domain/entities/timesheet_prefill.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/timesheet_labels.dart';

void main() {
  final today = DateTime(2026, 12, 30);
  final yesterday = addDays(today, -1);

  test('hours, without zeros nobody needs', () {
    expect(hoursLabel(8), '8 hours');
    expect(hoursLabel(1), '1 hour');
    expect(hoursLabel(0.5), '0.5 hours');
    expect(hoursLabel(5.25), '5.25 hours');
  });

  test('a day, with today and yesterday said', () {
    expect(timesheetDayLabel(today, today), 'Today, Wed 30 Dec');
    expect(timesheetDayLabel(yesterday, today), 'Yesterday, Tue 29 Dec');
    expect(timesheetDayLabel(addDays(today, -2), today), 'Mon 28 Dec');
  });

  group('what can be logged now', () {
    String standing({
      Set<DateTime> logged = const {},
      TimesheetPrefill? prefill = const TimesheetPrefill(),
      List<DateTime> leave = const [],
      String? readOnly,
    }) => timesheetStanding(
      TimesheetDays(
        today: today,
        logged: logged,
        prefill: prefill,
        leave: [
          for (final day in leave)
            InternLeave(
              id: '$day',
              firstDay: day,
              lastDay: day,
              type: LeaveType.sick,
              status: LeaveStatus.approved,
            ),
        ],
      ),
      readOnly: readOnly,
    );

    test('today and yesterday, each once', () {
      expect(standing(), 'You can log today and yesterday.');
      expect(standing(logged: {yesterday}), 'You can log today.');
      expect(
        standing(logged: {today}),
        'Today is logged. You can still log yesterday.',
      );
      expect(
        standing(logged: {today, yesterday}),
        'Today and yesterday are logged.',
      );
    });

    test('the same while it isn’t known what the backend would say', () {
      expect(standing(prefill: null), 'You can log today and yesterday.');
    });

    test('nothing on leave', () {
      expect(
        standing(prefill: const TimesheetPrefill(onLeave: true)),
        'You’re on approved leave, so there’s nothing to log.',
      );
    });

    test('the day that isn’t leave', () {
      // The backend's own word on leave can be older.
      expect(standing(leave: [yesterday]), 'You can log today.');
      expect(standing(leave: [yesterday], logged: {today}), 'Today is logged.');
      expect(
        standing(leave: [today]),
        'You’re on leave today. You can still log yesterday.',
      );
      const nothing = 'You’re on approved leave, so there’s nothing to log.';
      expect(standing(leave: [today], logged: {yesterday}), nothing);
      expect(standing(leave: [today, yesterday]), nothing);
    });

    test('nothing before an internship starts, in the backend’s words', () {
      const text = 'Your internship starts on 01 Feb 2027.';
      expect(
        standing(prefill: const TimesheetPrefill(refusal: text)),
        '$text You can’t log days now.',
      );
    });

    test('the last day, on the day after it', () {
      const text = 'Your internship ended on 29 Dec 2026.';
      final ended = TimesheetPrefill(refusal: text, lastDay: yesterday);
      expect(
        standing(prefill: ended),
        '$text You can still log your last day.',
      );
      const nothing = '$text You can’t log days now.';
      expect(standing(prefill: ended, logged: {yesterday}), nothing);
      expect(
        standing(
          prefill: TimesheetPrefill(
            refusal: text,
            lastDay: addDays(today, -20),
          ),
          readOnly: text,
        ),
        nothing,
      );
    });

    test('nothing for someone who isn’t active any more', () {
      const refused = TimesheetPrefill(refusal: 'Not an active intern.');
      expect(
        standing(prefill: refused, readOnly: 'Your internship isn’t active.'),
        'Your internship isn’t active. You can’t log days now.',
      );
      // Not known here why: then the backend's words are the best there are.
      expect(
        standing(prefill: refused),
        'Not an active intern. You can’t log days now.',
      );
    });
  });

  test('the home asks for today, on a working day, until it is logged', () {
    String? due(
      DateTime today, {
      DateTime? now,
      Set<DateTime> logged = const {},
      TimesheetPrefill? prefill = const TimesheetPrefill(),
    }) => timesheetDueLabel(
      TimesheetDays(today: today, logged: logged, prefill: prefill),
      now ?? today,
    );

    // Yesterday, still open too, isn't what the day is about.
    expect(due(today), 'Log today');
    expect(due(today, logged: {today}), isNull);
    expect(due(today, prefill: const TimesheetPrefill(onLeave: true)), isNull);
    // Then it isn't known whether it can be.
    expect(due(today, prefill: null), isNull);

    final friday = DateTime(2027);
    expect(due(friday), 'Log today');
    expect(due(addDays(friday, 1)), isNull);
    expect(due(addDays(friday, 2)), isNull);
    expect(due(addDays(friday, 3)), 'Log today');
    // What was loaded on another day says nothing about this one.
    expect(due(friday, now: addDays(friday, 1)), isNull);
    expect(due(friday, now: addDays(friday, 3)), isNull);
  });
}
