import 'package:flutter_riverpod/flutter_riverpod.dart';

/// For a page, or a part of one, that offers a Retry.
extension ShowingRetry<T> on AsyncValue<T> {
  /// This, but a loader while a Retry runs. A provider that loads again keeps
  /// the error it had, and showing that makes a tap on Retry look like it did
  /// nothing. A value that is there stays on screen.
  AsyncValue<T> get showingRetry => hasValue ? this : unwrapPrevious();
}
