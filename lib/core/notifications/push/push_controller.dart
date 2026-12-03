import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:mulearn_app/core/auth/app_auth_controller.dart';
import 'package:mulearn_app/core/config/app_version.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/session_event_bus.dart';
import 'package:mulearn_app/core/notifications/push/push_messaging.dart';
import 'package:mulearn_app/core/notifications/push/push_remote_datasource.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'push_controller.g.dart';

/// The device side: Firebase in builds that have its config, a no-op
/// otherwise (the app works the same, just without pushes).
@Riverpod(keepAlive: true)
PushMessaging pushMessaging(Ref ref) => FirebasePushMessaging.firebaseReady
    ? FirebasePushMessaging()
    : const NoopPushMessaging();

@Riverpod(keepAlive: true)
PushRemoteDataSource pushRemoteDataSource(Ref ref) =>
    PushRemoteDataSource(ref.watch(dioProvider));

/// What the app can do about pushes on this device right now.
enum PushStatus {
  /// No Firebase config in this build.
  unavailable,

  /// The system hasn't been asked yet (Android 13+ / iOS).
  notDetermined,
  granted,

  /// The user said no; only system settings can change it.
  denied,
}

/// Owns this device's push registration.
///
/// - Signed in with permission: registers the FCM token with the backend
///   once per app start, and again whenever FCM rotates it.
/// - Never asks for permission by itself: [requestPermission] runs from a
///   user action (the "Turn on notifications" tile).
/// - [unregisterForSignOut] runs after the session is cleared, with the
///   signed-out user's access token passed in.
/// - Signed out at start: retires any token a cut-short sign-out left.
/// - Session expired (refresh refused): retires the token too, since no
///   sign-out ran to unregister this device.
@Riverpod(keepAlive: true)
class PushController extends _$PushController {
  String? _registered;

  /// Bumped whenever the account changes: a registration that started in
  /// an earlier session never marks this device registered for this one.
  int _session = 0;

  @override
  Future<PushStatus> build() async {
    final messaging = ref.watch(pushMessagingProvider);
    if (!messaging.available) return PushStatus.unavailable;
    // Read now, before any await: a sign-out may start while this builds.
    final signedInAtStart = _signedInAtStart();
    // An expired session isn't a sign-out: nothing unregistered this
    // device, so without this the phone keeps getting the old account's
    // pushes while it shows sign-in. Listening starts before init, so an
    // expiry while it runs is remembered and handled once it is done.
    var ready = false;
    var expiredDuringInit = false;
    final expiry = ref.watch(sessionEventBusProvider).events.listen((event) {
      if (event != SessionEvent.expired) return;
      if (ready) {
        _retiring = _retire(messaging);
      } else {
        expiredDuringInit = true;
      }
    });
    ref.onDispose(expiry.cancel);
    try {
      await messaging.init();
    } on Object catch (e, st) {
      appLogger.w(
        'push: init failed; pushes stay off',
        error: e,
        stackTrace: st,
      );
      return PushStatus.unavailable;
    }
    // Signed out at start: a sign-out cut short (app killed) may have left
    // this device's token registered for the account that left. Retire it,
    // so that account's pushes stop arriving here.
    ready = true;
    if (!await signedInAtStart || expiredDuringInit) {
      _retiring = _retire(messaging);
    }
    final refresh = messaging.tokenRefresh.listen((_) {
      _registered = null;
      unawaited(sync());
    });
    ref
      ..onDispose(refresh.cancel)
      ..listen(appAuthControllerProvider, (previous, next) {
        _session++;
        if (next.value == false) _registered = null;
        if (next.value ?? false) unawaited(sync());
      });
    final status = _fromPermission(await messaging.permission());
    if (status == PushStatus.granted) unawaited(sync());
    return status;
  }

  static PushStatus _fromPermission(PushPermission p) => switch (p) {
    PushPermission.granted => PushStatus.granted,
    PushPermission.denied => PushStatus.denied,
    PushPermission.notDetermined => PushStatus.notDetermined,
  };

  /// Whether a session is stored as this builds; unknown counts as signed
  /// in, so a token is never retired on a guess.
  Future<bool> _signedInAtStart() async {
    try {
      return await ref.read(appAuthControllerProvider.future);
    } on Object {
      return true;
    }
  }

  /// Retiring a leftover token; [sync] waits for it (at most
  /// [retireDeadline]), so it never registers a token about to be deleted.
  Future<void>? _retiring;

  /// How long registration waits on retiring a leftover token.
  @visibleForTesting
  static Duration retireDeadline = const Duration(seconds: 5);

  Future<void> _retire(PushMessaging messaging) async {
    try {
      await messaging.deleteToken().timeout(retireDeadline);
    } on Object catch (e) {
      appLogger.w('push: retiring a leftover FCM token failed', error: e);
    }
  }

  Future<void>? _syncing;

  /// Set when [sync] is called while a pass is running (a sign-in or a new
  /// token meanwhile), so one more pass runs after it.
  bool _again = false;

  /// Registers this device's token for the signed-in user, if allowed.
  /// A call while a pass runs (app start, sign-in, token refresh) queues one
  /// more pass after it: the newest account and token always register.
  Future<void> sync() {
    final running = _syncing;
    if (running != null) {
      _again = true;
      return running;
    }
    return _syncing = _syncPasses().whenComplete(() => _syncing = null);
  }

  Future<void> _syncPasses() async {
    do {
      _again = false;
      await _sync();
    } while (_again);
  }

  Future<void> _sync() async {
    final messaging = ref.read(pushMessagingProvider);
    if (!messaging.available) return;
    final signedIn = ref.read(appAuthControllerProvider).value ?? false;
    if (!signedIn) return;
    final session = _session;
    await _retiring;
    if (await messaging.permission() != PushPermission.granted) return;
    try {
      final token = await messaging.token();
      if (token == null || token.isEmpty || token == _registered) return;
      final version = await ref.read(appVersionProvider.future);
      await ref
          .read(pushRemoteDataSourceProvider)
          .registerDevice(
            token: token,
            platform: Platform.isIOS ? 'ios' : 'android',
            appVersion: version.name,
          );
      if (session == _session) _registered = token;
    } on Object catch (e) {
      // Offline or server busy: the next app start or token refresh retries.
      appLogger.w('push: device registration failed', error: e);
    }
  }

  /// Reads the permission again (e.g. back from the phone's settings),
  /// shows the new answer, and registers this device once it is allowed.
  Future<void> recheckPermission() async {
    final messaging = ref.read(pushMessagingProvider);
    if (!messaging.available || state.value == PushStatus.unavailable) return;
    final status = _fromPermission(await messaging.permission());
    if (!ref.mounted) return;
    if (state.value != status) state = AsyncData(status);
    if (status == PushStatus.granted) await sync();
  }

  /// Shows the system prompt (or reports the current answer).
  Future<PushStatus> requestPermission() async {
    final messaging = ref.read(pushMessagingProvider);
    if (!messaging.available) return PushStatus.unavailable;
    final status = _fromPermission(await messaging.requestPermission());
    state = AsyncData(status);
    if (status == PushStatus.granted) await sync();
    return status;
  }

  /// Tells the server to stop pushing to this device for the user who just
  /// signed out, then drops the FCM token, so a shared phone never gets the
  /// previous account's pushes even if the server call failed.
  /// [accessToken] is that user's (the stored session is already cleared);
  /// without it the server step is skipped. Best effort; the server step
  /// (reading the FCM token included) gives up after 3 s.
  Future<void> unregisterForSignOut({String? accessToken}) async {
    final messaging = ref.read(pushMessagingProvider);
    if (!messaging.available) return;
    final remote = ref.read(pushRemoteDataSourceProvider);
    try {
      await () async {
        // Without the leaving account's token there is no safe way to
        // sign the call; deleting the FCM token below still stops pushes.
        if (accessToken == null || accessToken.isEmpty) return;
        final token = await messaging.token();
        if (token != null && token.isNotEmpty) {
          await remote.unregisterDevice(token, accessToken: accessToken);
        }
      }().timeout(const Duration(seconds: 3));
    } on Object catch (e) {
      appLogger.w('push: unregister on sign-out failed', error: e);
    }
    try {
      // Bounded too: a stuck delete must never hold up the server logout.
      await messaging.deleteToken().timeout(retireDeadline);
    } on Object catch (e) {
      appLogger.w('push: deleting the FCM token failed', error: e);
    }
    _registered = null;
  }
}
