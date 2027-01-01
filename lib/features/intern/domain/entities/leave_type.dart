/// What leave is for (backend `InternLeaveType`).
enum LeaveType {
  casual('CASUAL'),
  sick('SICK'),
  emergency('EMERGENCY');

  const LeaveType(this.wire);

  /// The backend's value.
  final String wire;

  /// Null for a value the app doesn't know.
  static LeaveType? fromWire(String? value) =>
      values.where((type) => type.wire == value).firstOrNull;
}
