import 'package:flutter/foundation.dart' show protected;
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// For a notifier that changes things on the backend. What shows them loads
/// again after each change, even if the screen closed meanwhile (keep-alive),
/// and also after a failure: the backend can have done it before its answer
/// got lost. Errors are thrown to the caller, which shows them.
mixin ReloadingActions on AnyNotifier<void, void> {
  /// Loads what a change can have touched again.
  void reload();

  /// Makes [change], then [reload]s, and does what comes [also].
  @protected
  Future<void> thenReload(
    Future<void> Function() change, {
    void Function()? also,
  }) async {
    final link = ref.keepAlive();
    try {
      await change();
    } finally {
      if (ref.mounted) {
        reload();
        also?.call();
      }
      link.close();
    }
  }
}
