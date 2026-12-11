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
    r'8852d40a26f5a7d1d07b1aaa3db0ebb689d7f832';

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
