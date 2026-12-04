import 'package:flutter/foundation.dart';
import 'package:mulearn_app/core/app_update/app_update_remote_datasource.dart';
import 'package:mulearn_app/core/app_update/app_version_policy.dart';
import 'package:mulearn_app/core/app_update/play_updates.dart';
import 'package:mulearn_app/core/config/app_version.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_update_controller.g.dart';

/// `android` or `ios`: which entry of the version settings applies here.
@Riverpod(keepAlive: true)
String appPlatform(Ref ref) =>
    defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android';

/// What the app tells the user about updating.
@immutable
class AppUpdateState {
  const AppUpdateState({
    this.required = false,
    this.available = false,
    this.downloading = false,
    this.readyToInstall = false,
    this.storeUrl,
  });

  /// Below the minimum version: the app is blocked until it is updated.
  final bool required;

  /// A newer version is out, and its bar wasn't dismissed.
  final bool available;

  /// Play is downloading the update in the background.
  final bool downloading;

  /// Play has downloaded the update; Restart installs it.
  final bool readyToInstall;

  /// The store listing Update opens when Play can't update in place.
  final Uri? storeUrl;

  static const none = AppUpdateState();

  AppUpdateState copyWith({
    bool? available,
    bool? downloading,
    bool? readyToInstall,
  }) => AppUpdateState(
    required: required,
    available: available ?? this.available,
    downloading: downloading ?? this.downloading,
    readyToInstall: readyToInstall ?? this.readyToInstall,
    storeUrl: storeUrl,
  );
}

/// Decides whether to block the app (below the minimum version), offer an
/// update (Google Play has one, or the app is below the latest version), or
/// say nothing. Checked at start and whenever the app comes back to the
/// foreground; any failure (offline, no settings yet) shows nothing.
@Riverpod(keepAlive: true)
class AppUpdateController extends _$AppUpdateController {
  static const _dismissedKey = 'update_dismissed';

  /// What Play offered at the last check (null when it offered nothing).
  PlayUpdate? _play;

  /// The update the bar is about (`play:<code>` or `version:<x.y.z>`), so a
  /// dismissal hides that one and not the next.
  String? _offer;

  @override
  Future<AppUpdateState> build() => _evaluate();

  /// Checks again, e.g. back from the store.
  Future<void> recheck() async {
    final current = state.value;
    // Mid-download or waiting for Restart: keep that, Play still has it.
    if (current != null && (current.downloading || current.readyToInstall)) {
      return;
    }
    final next = await _evaluate();
    if (ref.mounted) state = AsyncData(next);
  }

  Future<AppUpdateState> _evaluate() async {
    final AppVersion version;
    try {
      version = await ref.read(appVersionProvider.future);
    } on Object catch (e) {
      appLogger.w('update: no installed version', error: e);
      return AppUpdateState.none;
    }
    final installed = VersionNumber.tryParse(version.name);
    if (installed == null) return AppUpdateState.none;
    final platform = ref.read(appPlatformProvider);

    AppVersionPolicy? policy;
    try {
      policy = await ref
          .read(appUpdateRemoteDataSourceProvider)
          .fetchPolicy(platform);
    } on Object catch (e) {
      appLogger.w('update: version settings unavailable', error: e);
    }
    PlayUpdate? play;
    try {
      play = await ref.read(playUpdatesProvider).check();
    } on Object catch (e) {
      appLogger.w('update: Play check failed', error: e);
    }
    _play = play;

    final store = _storeUrl(policy, platform, version.packageName);
    final min = policy?.minVersion;
    if (min != null && installed < min) {
      _offer = null;
      return AppUpdateState(required: true, storeUrl: store);
    }
    if (play != null && play.downloaded) {
      return AppUpdateState(
        available: true,
        readyToInstall: true,
        storeUrl: store,
      );
    }
    final latest = policy?.latestVersion;
    final offer = play != null
        ? 'play:${play.versionCode ?? ''}'
        : latest != null && installed < latest
        ? 'version:$latest'
        : null;
    _offer = offer;
    if (offer == null) return AppUpdateState(storeUrl: store);
    final dismissed = await _readDismissed();
    return AppUpdateState(available: dismissed != offer, storeUrl: store);
  }

  /// The admins' store link; on Android without one, the Play listing.
  static Uri? _storeUrl(
    AppVersionPolicy? policy,
    String platform,
    String packageName,
  ) {
    final set = policy?.storeUrl;
    if (set != null) return Uri.tryParse(set);
    if (platform == 'android' && packageName.isNotEmpty) {
      return Uri.https('play.google.com', '/store/apps/details', {
        'id': packageName,
      });
    }
    return null;
  }

  /// Update pressed. Play updates in place when it can (full screen when
  /// the app is blocked, in the background otherwise); else the store
  /// listing opens.
  Future<void> startUpdate() async {
    final current = state.value ?? AppUpdateState.none;
    final play = _play;
    final updates = ref.read(playUpdatesProvider);
    try {
      if (current.required && play != null && play.immediateAllowed) {
        if (await updates.immediate()) return;
      } else if (!current.required && play != null && play.flexibleAllowed) {
        state = AsyncData(current.copyWith(downloading: true));
        final done = await updates.startFlexible();
        if (!ref.mounted) return;
        state = AsyncData(
          current.copyWith(downloading: false, readyToInstall: done),
        );
        if (done) return;
      }
    } on Object catch (e) {
      appLogger.w('update: Play update failed', error: e);
      if (ref.mounted) {
        state = AsyncData(current.copyWith(downloading: false));
      }
    }
    final url = current.storeUrl;
    if (url != null) await ref.read(openExternalProvider)(url);
  }

  /// Restart pressed: Play installs the downloaded update.
  Future<void> install() async {
    try {
      await ref.read(playUpdatesProvider).completeFlexible();
    } on Object catch (e) {
      appLogger.w('update: install failed', error: e);
    }
  }

  /// Hides the bar for this update; the next one shows it again.
  Future<void> dismiss() async {
    final offer = _offer;
    final current = state.value ?? AppUpdateState.none;
    state = AsyncData(current.copyWith(available: false));
    if (offer == null) return;
    try {
      await ref
          .read(secureStorageProvider)
          .write(key: _dismissedKey, value: offer);
    } on Object catch (e) {
      appLogger.w('update: dismissal not saved', error: e);
    }
  }

  Future<String?> _readDismissed() async {
    try {
      return await ref.read(secureStorageProvider).read(key: _dismissedKey);
    } on Object {
      return null;
    }
  }
}
