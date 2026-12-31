import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_timesheet.dart';
import 'package:mulearn_app/features/intern/domain/entities/monthly_review.dart';

part 'intern_activity.freezed.dart';

/// Something the intern logged, sent or handed in.
@freezed
sealed class InternActivity with _$InternActivity {
  const factory InternActivity.timesheet(InternTimesheet sheet) =
      LoggedTimesheet;

  const factory InternActivity.review(MonthlyReview review) = SentReview;

  const factory InternActivity.task(InternTask task) = SubmittedTask;

  const InternActivity._();

  /// When it got to where it is now: a decision about a review or a task
  /// counts, too.
  DateTime? get at => switch (this) {
    LoggedTimesheet(:final sheet) => sheet.createdAt,
    SentReview(:final review) => review.updatedAt ?? review.createdAt,
    SubmittedTask(:final task) =>
      // Its Lead can still correct its title after that. This doesn't make it
      // new again.
      task.appraisal?.appraisedAt ?? task.updatedAt ?? task.submittedAt,
  };

  /// The day it belongs to, in India. A timesheet belongs to the day it is
  /// about, also when it was logged on the next.
  DateTime? get day => switch ((this, at)) {
    (LoggedTimesheet(:final sheet), _) => sheet.day,
    (_, final at?) => indiaDay(at),
    _ => null,
  };

  /// The latest day first, and within a day the latest moment.
  static int newestFirst(InternActivity a, InternActivity b) {
    final byDay = _latestFirst(a.day, b.day);
    return byDay == 0 ? _latestFirst(a.at, b.at) : byDay;
  }

  /// One that isn't known comes last.
  static int _latestFirst(DateTime? a, DateTime? b) => switch ((a, b)) {
    (final a?, final b?) => b.compareTo(a),
    (null, null) => 0,
    (null, _) => 1,
    (_, null) => -1,
  };
}
