import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';
import 'package:mulearn_app/features/intern/domain/entities/task_appraisal.dart';

InternActivity _sheet(DateTime day, {DateTime? loggedAt}) =>
    InternActivity.timesheet(
      InternTimesheet(
        id: 'sheet',
        day: day,
        hours: 8,
        description: 'Work',
        createdAt: loggedAt,
      ),
    );

InternActivity _review({DateTime? sentAt, DateTime? changedAt}) =>
    InternActivity.review(
      MonthlyReview(
        id: 'review',
        month: DateTime(2026, 11),
        createdAt: sentAt,
        updatedAt: changedAt,
      ),
    );

InternActivity _task({
  DateTime? submittedAt,
  DateTime? changedAt,
  TaskAppraisal? appraisal,
}) => InternActivity.task(
  InternTask(
    id: 'task',
    title: 'Task',
    submittedAt: submittedAt,
    updatedAt: changedAt,
    appraisal: appraisal,
  ),
);

void main() {
  // 00:30 on the 12th in India, still the 11th in Europe and America.
  final night = DateTime.utc(2026, 12, 11, 19);
  final before = DateTime.utc(2026, 12, 9, 6);

  group('its day', () {
    test('of a timesheet is the one it is about, not when it was logged', () {
      final sheet = _sheet(DateTime(2026, 12, 11), loggedAt: night);
      expect(sheet.day, DateTime(2026, 12, 11));
      expect(sheet.at, night);
    });

    test('of a review or a task is when it changed last, in India', () {
      for (final activity in [
        _review(sentAt: before, changedAt: night),
        _task(submittedAt: before, changedAt: night),
      ]) {
        expect(activity.at, night);
        expect(activity.day, DateTime(2026, 12, 12));
      }
    });

    test('of an appraised task is that, also after a later correction', () {
      final task = _task(
        submittedAt: DateTime.utc(2026, 12, 5),
        changedAt: night,
        appraisal: TaskAppraisal(karma: 108, appraisedAt: before),
      );
      expect(task.at, before);
      expect(task.day, DateTime(2026, 12, 9));
      expect(
        _task(changedAt: night, appraisal: const TaskAppraisal(karma: 108)).at,
        night,
      );
    });

    test('is that of the start when no change is known', () {
      for (final activity in [
        _review(sentAt: before),
        _task(submittedAt: before),
      ]) {
        expect(activity.at, before);
        expect(activity.day, DateTime(2026, 12, 9));
      }
    });

    test('can be unknown', () {
      expect(_review().day, isNull);
      expect(_task().day, isNull);
    });
  });

  test('the latest day comes first, then the latest moment', () {
    final inOrder = [
      // Logged after midnight, and still before what happened on the 11th.
      _review(changedAt: night),
      _sheet(DateTime(2026, 12, 11), loggedAt: night),
      _task(changedAt: DateTime.utc(2026, 12, 11, 9)),
      _review(changedAt: DateTime.utc(2026, 12, 11, 5)),
      // It isn't known when on that day.
      _sheet(DateTime(2026, 12, 11)),
      _task(changedAt: before),
      _review(),
    ];
    expect([...inOrder]..sort(InternActivity.newestFirst), inOrder);
    expect([...inOrder.reversed]..sort(InternActivity.newestFirst), inOrder);
    expect(InternActivity.newestFirst(_review(), _task()), 0);
  });
}
