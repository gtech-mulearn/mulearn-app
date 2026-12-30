import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:mulearn_app/core/utils/showing_retry.dart';

/// For a page showing values that a form on top of it changes.
///
/// While a provider loads again it keeps its last value, and also when that
/// fails. That suits a refresh. But once the form has saved, that value is
/// out of date, and the page would show the old state, perhaps for good. So
/// the page calls [hideOutdated] when the form reports that it saved, once
/// for each provider this changes, and reads them with [watchUpToDate]: a
/// loader or the error, until the new value is there.
mixin HidesOutdated<W extends ConsumerStatefulWidget> on ConsumerState<W> {
  /// The providers whose value is out of date.
  final _outdated = <ProviderListenable<Object?>>{};

  /// What [provider] holds is out of date, until it has loaded again. It has
  /// already if it is neither loading nor failed: the form had to wait for a
  /// page on top of it to close.
  void hideOutdated(ProviderListenable<AsyncValue<Object?>> provider) {
    if (_hasLoaded(ref.read(provider)) || _outdated.contains(provider)) return;
    setState(() => _outdated.add(provider));
    late final ProviderSubscription<AsyncValue<Object?>> waiting;
    waiting = ref.listenManual(provider, (_, now) {
      if (!_hasLoaded(now)) return;
      waiting.close();
      _outdated.remove(provider);
    });
  }

  /// [hideOutdated] for a page that can't know whether something was changed:
  /// only if [provider] is being loaded again, or that failed [since] it was
  /// read. An error from before then is a refresh that failed. That says
  /// nothing about a change, so its value stays.
  void hideIfReloaded(
    ProviderListenable<AsyncValue<Object?>> provider, {
    AsyncValue<Object?>? since,
  }) {
    final now = ref.read(provider);
    if (now.isLoading ||
        (since != null && !identical(now.error, since.error))) {
      hideOutdated(provider);
    }
  }

  /// Watches [provider], without a value that is out of date. A Retry shows
  /// that it loads ([ShowingRetry]).
  AsyncValue<T> watchUpToDate<T>(ProviderListenable<AsyncValue<T>> provider) {
    final now = ref.watch(provider);
    return _outdated.contains(provider)
        ? now.unwrapPrevious()
        : now.showingRetry;
  }

  static bool _hasLoaded(AsyncValue<Object?> now) =>
      !now.isLoading && !now.hasError;
}
