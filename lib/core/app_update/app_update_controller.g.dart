// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_update_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `android` or `ios`: which entry of the version settings applies here.

@ProviderFor(appPlatform)
final appPlatformProvider = AppPlatformProvider._();

/// `android` or `ios`: which entry of the version settings applies here.

final class AppPlatformProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// `android` or `ios`: which entry of the version settings applies here.
  AppPlatformProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appPlatformProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appPlatformHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return appPlatform(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$appPlatformHash() => r'4d7b2f2e6593193df20611b278e5e0e2ed7fa3a9';

/// Decides whether to block the app (below the minimum version), offer an
/// update (Google Play has one, or the app is below the latest version), or
/// say nothing. Checked at start and whenever the app comes back to the
/// foreground; any failure (offline, no settings yet) shows nothing.

@ProviderFor(AppUpdateController)
final appUpdateControllerProvider = AppUpdateControllerProvider._();

/// Decides whether to block the app (below the minimum version), offer an
/// update (Google Play has one, or the app is below the latest version), or
/// say nothing. Checked at start and whenever the app comes back to the
/// foreground; any failure (offline, no settings yet) shows nothing.
final class AppUpdateControllerProvider
    extends $AsyncNotifierProvider<AppUpdateController, AppUpdateState> {
  /// Decides whether to block the app (below the minimum version), offer an
  /// update (Google Play has one, or the app is below the latest version), or
  /// say nothing. Checked at start and whenever the app comes back to the
  /// foreground; any failure (offline, no settings yet) shows nothing.
  AppUpdateControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appUpdateControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appUpdateControllerHash();

  @$internal
  @override
  AppUpdateController create() => AppUpdateController();
}

String _$appUpdateControllerHash() =>
    r'8614b2d0c2cf88ebd9e8735aff97c2c877069390';

/// Decides whether to block the app (below the minimum version), offer an
/// update (Google Play has one, or the app is below the latest version), or
/// say nothing. Checked at start and whenever the app comes back to the
/// foreground; any failure (offline, no settings yet) shows nothing.

abstract class _$AppUpdateController extends $AsyncNotifier<AppUpdateState> {
  FutureOr<AppUpdateState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AppUpdateState>, AppUpdateState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AppUpdateState>, AppUpdateState>,
              AsyncValue<AppUpdateState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
