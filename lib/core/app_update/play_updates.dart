import 'package:flutter/foundation.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'play_updates.g.dart';

/// What Google Play says about an update for this install.
class PlayUpdate {
  const PlayUpdate({
    required this.versionCode,
    required this.flexibleAllowed,
    required this.immediateAllowed,
    this.downloaded = false,
    this.interrupted = false,
  });

  /// The build number Play offers; identifies the update.
  final int? versionCode;
  final bool flexibleAllowed;
  final bool immediateAllowed;

  /// Already downloaded in the background: a restart installs it.
  final bool downloaded;

  /// A full-screen update that was cut short (the app was recreated);
  /// Update resumes it.
  final bool interrupted;
}

/// Google Play's in-app updates. Only installs from the Play Store get
/// answers; everywhere else [check] returns null.
abstract class PlayUpdates {
  /// The update Play offers, or null (none, not a Play install, iOS).
  Future<PlayUpdate?> check();

  /// Downloads the update in the background (the app stays usable); true
  /// once it is downloaded and [completeFlexible] can install it.
  Future<bool> startFlexible();

  /// Installs a downloaded update; the app restarts.
  Future<void> completeFlexible();

  /// Play's full-screen update; true when it went through.
  Future<bool> immediate();
}

class GooglePlayUpdates implements PlayUpdates {
  const GooglePlayUpdates();

  @override
  Future<PlayUpdate?> check() async {
    final info = await InAppUpdate.checkForUpdate();
    final downloaded = info.installStatus == InstallStatus.downloaded;
    // A full-screen update cut short (the app was recreated): offered
    // again, so Update resumes it.
    if (info.updateAvailability ==
            UpdateAvailability.developerTriggeredUpdateInProgress &&
        !downloaded) {
      return PlayUpdate(
        versionCode: info.availableVersionCode,
        flexibleAllowed: false,
        immediateAllowed: true,
        interrupted: true,
      );
    }
    if (info.updateAvailability != UpdateAvailability.updateAvailable &&
        !downloaded) {
      return null;
    }
    return PlayUpdate(
      versionCode: info.availableVersionCode,
      flexibleAllowed: info.flexibleUpdateAllowed,
      immediateAllowed: info.immediateUpdateAllowed,
      downloaded: downloaded,
    );
  }

  @override
  Future<bool> startFlexible() async =>
      await InAppUpdate.startFlexibleUpdate() == AppUpdateResult.success;

  @override
  Future<void> completeFlexible() => InAppUpdate.completeFlexibleUpdate();

  @override
  Future<bool> immediate() async =>
      await InAppUpdate.performImmediateUpdate() == AppUpdateResult.success;
}

/// Where Play isn't there (iOS, tests): never offers anything.
class NoPlayUpdates implements PlayUpdates {
  const NoPlayUpdates();

  @override
  Future<PlayUpdate?> check() async => null;

  @override
  Future<bool> startFlexible() async => false;

  @override
  Future<void> completeFlexible() async {}

  @override
  Future<bool> immediate() async => false;
}

@Riverpod(keepAlive: true)
PlayUpdates playUpdates(Ref ref) =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android
    ? const GooglePlayUpdates()
    : const NoPlayUpdates();
