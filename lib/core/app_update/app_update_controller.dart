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

  /// What Play offered at the latest check (null when it offered nothing).
  PlayUpdate? _play;

  /// The update the bar is about (`play:<code>` or `version:<x.y.z>`), so a
  /// dismissal hides that one and not the next.
  String? _offer;

  /// Counts checks; only the newest one may publish its answer.
  int _checks = 0;

  /// A Play download in progress, or done and waiting for Restart. Kept
  /// apart from the checks, which never undo it.
  bool _downloading = false;
  bool _readyToInstall = false;

  @override
  Future<AppUpdateState> build() async {
    final id = ++_checks;
    final result = await _evaluate();
    if (id == _checks) _keep(result);
    return _withDownload(result.state);
  }

  /// Checks again, e.g. back from the store. A raised minimum applies even
  /// while an update waits to be installed.
  Future<void> recheck() async {
    try {
      await future;
    } on Object {
      // The first check failed; this one may not.
    }
    final id = ++_checks;
    final result = await _evaluate();
    if (!ref.mounted || id != _checks) return;
    _keep(result);
    state = AsyncData(_withDownload(result.state));
  }

  void _keep(_Check result) {
    _play = result.play;
    _offer = result.offer;
    // A download Play already finished stays ready, even if a later check
    // fails.
    if (result.play?.downloaded ?? false) _readyToInstall = true;
  }

  /// [checked] with the Play download's progress laid over it. Being below
  /// the minimum always wins.
  AppUpdateState _withDownload(AppUpdateState checked) {
    if (checked.required) return checked;
    if (_readyToInstall) {
      return checked.copyWith(available: true, readyToInstall: true);
    }
    if (_downloading) return checked.copyWith(downloading: true);
    return checked;
  }

  Future<_Check> _evaluate() async {
    final AppVersion version;
    try {
      version = await ref.read(appVersionProvider.future);
    } on Object catch (e) {
      appLogger.w('update: no installed version', error: e);
      return const _Check(AppUpdateState.none);
    }
    final installed = VersionNumber.tryParse(version.name);
    if (installed == null) return const _Check(AppUpdateState.none);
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

    final store = _storeUrl(policy, platform, version.packageName);
    final min = policy?.minVersion;
    // Blocked only when there is a way out: a store link, or Play's own
    // update. Otherwise Update would do nothing.
    final canUpdate = store != null || (play?.immediateAllowed ?? false);
    if (min != null && installed < min && canUpdate) {
      return _Check(AppUpdateState(required: true, storeUrl: store), play);
    }
    if (play != null && play.downloaded) {
      return _Check(
        AppUpdateState(available: true, readyToInstall: true, storeUrl: store),
        play,
      );
    }
    final latest = policy?.latestVersion;
    // Offered only with a way to install it: without Play or a store link,
    // Update would do nothing.
    final offer = play != null
        ? 'play:${play.versionCode ?? ''}'
        : latest != null && installed < latest && store != null
        ? 'version:$latest'
        : null;
    if (offer == null) return _Check(AppUpdateState(storeUrl: store), play);
    final dismissed = await _readDismissed();
    return _Check(
      AppUpdateState(available: dismissed != offer, storeUrl: store),
      play,
      offer,
    );
  }

  /// The admins' store link; on Android without one, the Play listing.
  static Uri? _storeUrl(
    AppVersionPolicy? policy,
    String platform,
    String packageName,
  ) {
    final set = _openable(policy?.storeUrl);
    if (set != null) return set;
    if (platform == 'android' && packageName.isNotEmpty) {
      return Uri.https('play.google.com', '/store/apps/details', {
        'id': packageName,
      });
    }
    return null;
  }

  /// [link] when it is an absolute web address the store can open, else
  /// null: `apps.apple.com/app/id1` parses, but as a relative path.
  static Uri? _openable(String? link) {
    final uri = Uri.tryParse(link?.trim() ?? '');
    if (uri == null || uri.host.isEmpty) return null;
    return uri.isScheme('https') || uri.isScheme('http') ? uri : null;
  }

  void _publish(AppUpdateState Function(AppUpdateState) change) {
    if (!ref.mounted) return;
    state = AsyncData(change(state.value ?? AppUpdateState.none));
  }

  /// Update pressed. Play updates in place when it can (full screen when
  /// the app is blocked, in the background otherwise); else the store
  /// listing opens. Turning down Play's own prompt opens nothing else.
  Future<void> startUpdate() async {
    final current = state.value ?? AppUpdateState.none;
    final play = _play;
    final updates = ref.read(playUpdatesProvider);
    try {
      // Below the minimum, or resuming a full-screen update cut short.
      if (play != null &&
          play.immediateAllowed &&
          (current.required || play.interrupted)) {
        await updates.immediate();
        return;
      }
      if (!current.required && play != null && play.flexibleAllowed) {
        _downloading = true;
        _publish((s) => s.copyWith(downloading: true));
        final done = await updates.startFlexible();
        _downloading = false;
        _readyToInstall = done;
        // The latest state, not the one from before: a dismissal made
        // during the download stays.
        _publish((s) => s.copyWith(downloading: false, readyToInstall: done));
        return;
      }
    } on Object catch (e) {
      appLogger.w('update: Play update failed', error: e);
      _downloading = false;
      _publish((s) => s.copyWith(downloading: false));
    }
    final url = (state.value ?? current).storeUrl;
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
    _publish((s) => s.copyWith(available: false));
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

/// One check's answer, with what it learned about Play and the offer.
class _Check {
  const _Check(this.state, [this.play, this.offer]);

  final AppUpdateState state;
  final PlayUpdate? play;
  final String? offer;
}
