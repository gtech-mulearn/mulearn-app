/// Where a task a mentor proposed is in its review (the backend's
/// `approval_status`).
enum TaskRequestStatus {
  /// Waiting for a reviewer, usually an Admin.
  pending('pending'),

  /// The reviewer asked for changes. An edit sends it back to [pending].
  changesRequested('changes_requested'),

  rejected('rejected'),

  approved('approved'),

  /// One this app doesn't know yet.
  unknown('');

  const TaskRequestStatus(this.wire);

  /// The backend's value.
  final String wire;

  static TaskRequestStatus fromWire(String? raw) {
    final value = raw?.trim().toLowerCase();
    return values.firstWhere(
      (s) => s != unknown && s.wire == value,
      orElse: () => unknown,
    );
  }

  /// The backend takes an edit in any status, and every edit takes the task
  /// offline until it is approved again. So, like the dashboard, the app
  /// offers none for an approved task.
  bool get canEdit =>
      this == pending || this == changesRequested || this == rejected;

  /// The backend deletes only a task that still waits.
  bool get canDelete => this == pending;
}
