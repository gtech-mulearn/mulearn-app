import 'package:mulearn_app/core/notifications/push/push_controller.dart';
import 'package:mulearn_app/core/notifications/push/push_preferences.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'push_preferences_controller.g.dart';

/// The user's push settings (Settings → Notifications).
@Riverpod(retry: noRetry)
class PushPreferencesController extends _$PushPreferencesController {
  @override
  Future<PushPreferences> build() =>
      ref.watch(pushRemoteDataSourceProvider).fetchPreferences();

  /// The newest save; only its reply may replace what is shown.
  int _latest = 0;

  /// Saves run one after another, each sending only its own change.
  Future<void> _queue = Future<void>.value();

  /// Shows the change at once and saves it. Quick successive changes are
  /// queued: each sends only its [patch], and only the newest save's reply
  /// (the server's full settings) replaces what is shown, so an earlier
  /// reply can't undo a later choice. If the newest save fails, the value
  /// from before it comes back; the error is rethrown so the screen can say
  /// what went wrong.
  Future<void> save(PushPreferences next, Map<String, Object?> patch) {
    final id = ++_latest;
    final previous = state.value;
    state = AsyncData(next);
    final run = _queue.then((_) => _send(id, previous, patch));
    _queue = run.then<void>((_) {}, onError: (Object _) {});
    return run;
  }

  Future<void> _send(
    int id,
    PushPreferences? previous,
    Map<String, Object?> patch,
  ) async {
    try {
      final saved = await ref
          .read(pushRemoteDataSourceProvider)
          .updatePreferences(patch);
      if (ref.mounted && id == _latest) state = AsyncData(saved);
    } on Object {
      if (ref.mounted && id == _latest && previous != null) {
        state = AsyncData(previous);
      }
      rethrow;
    }
  }
}
