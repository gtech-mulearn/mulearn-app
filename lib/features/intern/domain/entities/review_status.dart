/// What became of a monthly review (backend `InternSubmissionStatus`).
enum ReviewStatus {
  /// Nobody has decided yet.
  pending('PENDING'),
  approved('APPROVED'),

  /// While its month can still be reviewed, the intern can change it and
  /// send it again.
  rejected('REJECTED');

  const ReviewStatus(this.wire);

  /// The backend's value.
  final String wire;

  /// Null for a value the app doesn't know.
  static ReviewStatus? fromWire(String? value) =>
      values.where((status) => status.wire == value).firstOrNull;
}
