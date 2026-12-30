/// How well a task was done, as the Appraiser sees it (backend
/// `InternTaskRating`).
enum TaskRating {
  needsImprovement('NEEDS_IMPROVEMENT'),
  good('GOOD'),
  excellent('EXCELLENT');

  const TaskRating(this.wire);

  /// The backend's value.
  final String wire;

  /// Null for a value the app doesn't know.
  static TaskRating? fromWire(String? value) =>
      values.where((rating) => rating.wire == value).firstOrNull;
}
