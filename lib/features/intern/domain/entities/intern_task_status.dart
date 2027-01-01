/// How far the work on a task is (backend `InternTaskStatus`). Where the task
/// is, its Lead's and the Appraiser's part included, is its
/// `InternTaskState`.
enum InternTaskStatus {
  notStarted('NOT_STARTED'),
  inProgress('IN_PROGRESS'),
  onHold('ON_HOLD'),

  /// Set by the backend each night when a task was not submitted in time.
  overdue('OVERDUE'),

  /// Submitted, like [completed]: the backend treats the two the same, and
  /// verifying a task sets it to [completed].
  waitingForReview('WAITING_FOR_REVIEW'),
  completed('COMPLETED');

  const InternTaskStatus(this.wire);

  /// The backend's value.
  final String wire;

  /// Handed in: only the Lead can send it back for more work.
  bool get isSubmitted => this == waitingForReview || this == completed;

  /// Null for a value the app doesn't know.
  static InternTaskStatus? fromWire(String? value) =>
      values.where((status) => status.wire == value).firstOrNull;
}
