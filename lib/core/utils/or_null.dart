/// For something that is good to know but not needed.
extension OrNull<T> on Future<T> {
  /// This, or null when it fails.
  Future<T?> orNull() =>
      then<T?>((value) => value, onError: (Object _) => null);
}
