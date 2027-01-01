/// How a month was for the intern, the best first.
enum MonthRating {
  excellent(5),
  good(4),
  satisfactory(3),
  challenging(2),
  veryChallenging(1);

  const MonthRating(this.wire);

  /// The backend's value, out of 5.
  final int wire;

  /// Null for a value the app doesn't know.
  static MonthRating? fromWire(int? value) =>
      values.where((rating) => rating.wire == value).firstOrNull;
}
