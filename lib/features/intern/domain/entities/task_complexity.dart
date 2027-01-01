/// How demanding a task is; it decides the karma it can bring (backend
/// `InternTaskComplexity`).
enum TaskComplexity {
  low('LOW'),
  medium('MEDIUM'),
  high('HIGH'),
  critical('CRITICAL');

  const TaskComplexity(this.wire);

  /// The backend's value.
  final String wire;

  /// Null for a value the app doesn't know.
  static TaskComplexity? fromWire(String? value) =>
      values.where((complexity) => complexity.wire == value).firstOrNull;
}
