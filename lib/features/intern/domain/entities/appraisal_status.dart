/// How far a task's appraisal is (backend `InternTaskAppraisalStatus`).
enum AppraisalStatus {
  pending('PENDING'),
  approved('APPROVED'),

  /// Sent back to the Lead.
  returned('RETURNED');

  const AppraisalStatus(this.wire);

  /// The backend's value.
  final String wire;

  /// Null for a value the app doesn't know.
  static AppraisalStatus? fromWire(String? value) =>
      values.where((status) => status.wire == value).firstOrNull;
}
