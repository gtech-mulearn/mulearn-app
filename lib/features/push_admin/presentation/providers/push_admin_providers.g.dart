// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_admin_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pushAdminRepository)
final pushAdminRepositoryProvider = PushAdminRepositoryProvider._();

final class PushAdminRepositoryProvider
    extends
        $FunctionalProvider<
          PushAdminRepository,
          PushAdminRepository,
          PushAdminRepository
        >
    with $Provider<PushAdminRepository> {
  PushAdminRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushAdminRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushAdminRepositoryHash();

  @$internal
  @override
  $ProviderElement<PushAdminRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PushAdminRepository create(Ref ref) {
    return pushAdminRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PushAdminRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PushAdminRepository>(value),
    );
  }
}

String _$pushAdminRepositoryHash() =>
    r'8e84295b4cdbfc97655b538d47388b18f94b04b5';

/// How many push settings saves are on their way. The settings switches
/// wait while any is, on a screen left and opened again meanwhile too.

@ProviderFor(PushSettingsSaves)
final pushSettingsSavesProvider = PushSettingsSavesProvider._();

/// How many push settings saves are on their way. The settings switches
/// wait while any is, on a screen left and opened again meanwhile too.
final class PushSettingsSavesProvider
    extends $NotifierProvider<PushSettingsSaves, int> {
  /// How many push settings saves are on their way. The settings switches
  /// wait while any is, on a screen left and opened again meanwhile too.
  PushSettingsSavesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushSettingsSavesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushSettingsSavesHash();

  @$internal
  @override
  PushSettingsSaves create() => PushSettingsSaves();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$pushSettingsSavesHash() => r'487537317811ff9d4432e8654415d77b12fadec4';

/// How many push settings saves are on their way. The settings switches
/// wait while any is, on a screen left and opened again meanwhile too.

abstract class _$PushSettingsSaves extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The push engine's settings. Loads on open and on pull-to-refresh; a save
/// shows the settings the backend returns. Nothing polls.

@ProviderFor(PushSettingsController)
final pushSettingsControllerProvider = PushSettingsControllerProvider._();

/// The push engine's settings. Loads on open and on pull-to-refresh; a save
/// shows the settings the backend returns. Nothing polls.
final class PushSettingsControllerProvider
    extends $AsyncNotifierProvider<PushSettingsController, PushAdminConfig> {
  /// The push engine's settings. Loads on open and on pull-to-refresh; a save
  /// shows the settings the backend returns. Nothing polls.
  PushSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'pushSettingsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushSettingsControllerHash();

  @$internal
  @override
  PushSettingsController create() => PushSettingsController();
}

String _$pushSettingsControllerHash() =>
    r'c89ec42f0da2d67b236eb63fd10108f90aeae403';

/// The push engine's settings. Loads on open and on pull-to-refresh; a save
/// shows the settings the backend returns. Nothing polls.

abstract class _$PushSettingsController
    extends $AsyncNotifier<PushAdminConfig> {
  FutureOr<PushAdminConfig> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<PushAdminConfig>, PushAdminConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PushAdminConfig>, PushAdminConfig>,
              AsyncValue<PushAdminConfig>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
