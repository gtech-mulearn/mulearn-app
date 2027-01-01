import 'package:flutter/foundation.dart' show protected;
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_changes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// For a notifier that changes things on the backend. What shows them loads
/// again after each change, even if the screen closed meanwhile (keep-alive),
/// and also after a failure: the backend can have done it before its answer
/// got lost. Errors are thrown to the caller, which shows them.
mixin ReloadingActions on AnyNotifier<void, void> {
  /// Loads what a change can have touched again.
  void reload();

  /// Makes [change], then [reload]s, and does what comes [also].
  ///
  /// The backend refuses to do the same thing twice. So after a refusal
  /// [isDone] finds out whether an earlier attempt has done it, with only its
  /// answer lost. If so, all is well; if not, or if that can't be found out,
  /// the refusal is thrown.
  @protected
  Future<void> thenReload(
    Future<void> Function() change, {
    Future<bool> Function()? isDone,
    void Function()? also,
  }) async {
    final link = ref.keepAlive();
    try {
      await change();
    } on ApiException catch (e) {
      final isRefused = e.statusCode == 400 || e.statusCode == 409;
      if (!isRefused || isDone == null || !await _found(isDone)) rethrow;
    } finally {
      if (ref.mounted) {
        // Another day can have begun, and what is possible goes by the day.
        ref.invalidate(indiaTodayProvider);
        reload();
        also?.call();
        ref.read(internChangesProvider.notifier).add();
      }
      link.close();
    }
  }

  static Future<bool> _found(Future<bool> Function() isDone) async {
    try {
      return await isDone();
    } on Exception {
      return false;
    }
  }
}
