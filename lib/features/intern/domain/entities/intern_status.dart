/// How someone's internship stands (backend `InternStatus`).
enum InternStatus {
  active('ACTIVE'),

  /// Set by the team's Lead or an Admin.
  atRisk('AT_RISK'),

  /// Follows approved leave.
  onLeave('ON_LEAVE'),

  /// The internship ended, or a Lead or Admin stopped it. The person can
  /// still read their own records, but add nothing.
  inactive('INACTIVE');

  const InternStatus(this.wire);

  /// The backend's value.
  final String wire;

  /// Null for a value the app doesn't know.
  static InternStatus? fromWire(String? value) =>
      values.where((status) => status.wire == value).firstOrNull;
}
