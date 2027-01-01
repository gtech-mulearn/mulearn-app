/// What became of a request for leave (backend `InternLeaveStatus`).
enum LeaveStatus {
  /// Nobody has decided yet.
  pending('PENDING'),
  approved('APPROVED'),
  rejected('REJECTED'),

  /// Taken back by the intern.
  cancelled('CANCELLED');

  const LeaveStatus(this.wire);

  /// The backend's value.
  final String wire;

  /// Null for a value the app doesn't know.
  static LeaveStatus? fromWire(String? value) =>
      values.where((status) => status.wire == value).firstOrNull;
}
