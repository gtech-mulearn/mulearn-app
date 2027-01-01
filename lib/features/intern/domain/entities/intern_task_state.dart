/// Where a task is, out of its status, verification and appraisal. The
/// dashboard's `getTaskState`, and [sentBack], which it shows as in progress.
enum InternTaskState {
  notStarted,
  inProgress,
  onHold,
  overdue,

  /// The Lead looked at what was submitted and wants more work on it.
  sentBack,

  waitingForLead,

  /// The Appraiser sent it back to the Lead, who verifies it again or sends
  /// it back to the intern.
  returned,

  waitingForAppraisal,

  /// Its karma was decided.
  appraised,

  /// Verified before there was an appraisal; it never gets one.
  verified,
}
