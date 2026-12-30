import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/network/paged_rows.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';

/// For a page showing a value that a form on top of it changes.
///
/// While a provider loads again it keeps its last value, and also when that
/// fails. That suits a refresh. But once the form has saved, that value is
/// out of date, and the page would show the old state, perhaps for good. So
/// the page calls [hideOutdated] when the form reports that it saved, and
/// reads its value through [upToDate]: a loader or the error, until the new
/// value is there.
mixin HidesOutdated<W extends StatefulWidget> on State<W> {
  /// The value that is out of date, if there is one. It can be null itself:
  /// nothing was there yet.
  (Object?,)? _outdated;

  /// What [now] holds is out of date. Not if it is neither loading nor
  /// failed: then it is the new value already, because the form had to wait
  /// for a page on top of it to close.
  void hideOutdated(AsyncValue<Object?> now) {
    if (!now.isLoading && !now.hasError) return;
    setState(() => _outdated = (_identity(now.value),));
  }

  /// [loaded], without a value that is out of date. A Retry shows that it
  /// loads ([ShowingRetry]).
  AsyncValue<T> upToDate<T>(AsyncValue<T> loaded) => switch (_outdated) {
    (final old,) when identical(_identity(loaded.value), old) =>
      loaded.unwrapPrevious(),
    _ => loaded.showingRetry,
  };

  /// A paged list is a record, which has no identity; its rows have one.
  static Object? _identity(Object? value) =>
      value is PagedRows<Object?> ? value.paged : value;
}
