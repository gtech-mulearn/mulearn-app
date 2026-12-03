import 'package:mulearn_app/core/auth/app_auth_controller.dart';
import 'package:mulearn_app/core/notifications/push/push_controller.dart';
import 'package:mulearn_app/core/notifications/push/push_preferences.dart';
import 'package:mulearn_app/core/notifications/push/push_remote_datasource.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'push_preferences_controller.g.dart';

/// The user's push settings (Settings → Notifications).
@Riverpod(retry: noRetry)
class PushPreferencesController extends _$PushPreferencesController {
  /// The settings as the server last confirmed them (the load, then each
  /// successful save). A failed save restores these, never a value that was
  /// only shown while it was being saved.
  PushPreferences? _confirmed;

  /// Bumped whenever the account changes (sign-out, expiry, sign-in). A
  /// save queued in an earlier session is dropped: by its turn the stored
  /// token may be the next account's.
  int _session = 0;

  @override
  Future<PushPreferences> build() async {
    ref.listen(appAuthControllerProvider, (_, __) {
      _session++;
      _confirmed = null;
      // The new account's saves never wait behind the last one's.
      _queue = Future<void>.value();
    });
    // User-scoped: a new account (or none) reloads, never seeing the last
    // one's settings. Signed out, there is nothing to load.
    if (!await ref.watch(appAuthControllerProvider.future)) {
      return const PushPreferences();
    }
    final session = _session;
    final loaded = await ref
        .watch(pushRemoteDataSourceProvider)
        .fetchPreferences();
    // A load from before an account change is never the fallback.
    if (session == _session) _confirmed = loaded;
    return loaded;
  }

  /// The newest save; only its reply may replace what is shown.
  int _latest = 0;

  /// Saves run one after another, each sending only its own change.
  Future<void> _queue = Future<void>.value();

  /// Shows the change at once and saves it. Quick successive changes are
  /// queued: each sends only its [patch], and only the newest save's reply
  /// (the server's full settings) replaces what is shown, so an earlier
  /// reply can't undo a later choice. If the newest save fails, the last
  /// server-confirmed settings come back; the error is rethrown so the
  /// screen can say what went wrong. Queued saves still go out if the user
  /// leaves Settings meanwhile, but never after the account changes.
  Future<void> save(PushPreferences next, Map<String, Object?> patch) {
    final id = ++_latest;
    final session = _session;
    state = AsyncData(next);
    // Captured now: by its turn the screen may be gone.
    final remote = ref.read(pushRemoteDataSourceProvider);
    final keepAlive = ref.keepAlive();
    final run = _queue
        .then((_) => _send(id, session, remote, patch))
        .whenComplete(keepAlive.close);
    _queue = run.then<void>((_) {}, onError: (Object _) {});
    return run;
  }

  Future<void> _send(
    int id,
    int session,
    PushRemoteDataSource remote,
    Map<String, Object?> patch,
  ) async {
    if (session != _session) return;
    try {
      final saved = await remote.updatePreferences(patch);
      if (session != _session) return;
      _confirmed = saved;
      if (ref.mounted && id == _latest) state = AsyncData(saved);
    } on Object {
      if (session != _session) rethrow;
      final confirmed = _confirmed;
      if (ref.mounted && id == _latest && confirmed != null) {
        state = AsyncData(confirmed);
      }
      rethrow;
    }
  }
}
