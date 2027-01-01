/// What an intern gets karma for (backend `InternKarmaSource`).
enum KarmaSource {
  task,
  timesheet,
  monthlyReview;

  /// Null for a value the app doesn't know.
  static KarmaSource? fromWire(String? value) => switch (value) {
    // Before there were Appraisers, the Lead's part brought the karma.
    'TASK_APPRAISED' || 'TASK_VERIFIED' => task,
    'DAILY_LOG' => timesheet,
    'MONTHLY_REVIEW' => monthlyReview,
    _ => null,
  };
}
