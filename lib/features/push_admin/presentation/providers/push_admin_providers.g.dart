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

@ProviderFor(pushCampaigns)
final pushCampaignsProvider = PushCampaignsProvider._();

final class PushCampaignsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PushCampaign>>,
          List<PushCampaign>,
          FutureOr<List<PushCampaign>>
        >
    with
        $FutureModifier<List<PushCampaign>>,
        $FutureProvider<List<PushCampaign>> {
  PushCampaignsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'pushCampaignsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushCampaignsHash();

  @$internal
  @override
  $FutureProviderElement<List<PushCampaign>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PushCampaign>> create(Ref ref) {
    return pushCampaigns(ref);
  }
}

String _$pushCampaignsHash() => r'1cbb009ad9e344055b59053debafd9eeb81ccbf1';

@ProviderFor(pushAdminConfig)
final pushAdminConfigProvider = PushAdminConfigProvider._();

final class PushAdminConfigProvider
    extends
        $FunctionalProvider<
          AsyncValue<PushAdminConfig>,
          PushAdminConfig,
          FutureOr<PushAdminConfig>
        >
    with $FutureModifier<PushAdminConfig>, $FutureProvider<PushAdminConfig> {
  PushAdminConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'pushAdminConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushAdminConfigHash();

  @$internal
  @override
  $FutureProviderElement<PushAdminConfig> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PushAdminConfig> create(Ref ref) {
    return pushAdminConfig(ref);
  }
}

String _$pushAdminConfigHash() => r'902e0c5ebd9da55a760ab8f6b98de616153bdf9d';

@ProviderFor(pushAdminStats)
final pushAdminStatsProvider = PushAdminStatsFamily._();

final class PushAdminStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<PushStats>,
          PushStats,
          FutureOr<PushStats>
        >
    with $FutureModifier<PushStats>, $FutureProvider<PushStats> {
  PushAdminStatsProvider._({
    required PushAdminStatsFamily super.from,
    required int super.argument,
  }) : super(
         retry: noRetry,
         name: r'pushAdminStatsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pushAdminStatsHash();

  @override
  String toString() {
    return r'pushAdminStatsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PushStats> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<PushStats> create(Ref ref) {
    final argument = this.argument as int;
    return pushAdminStats(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PushAdminStatsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pushAdminStatsHash() => r'eb39f3f2d7269ff6bc54d8bace3e174370249fb3';

final class PushAdminStatsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PushStats>, int> {
  PushAdminStatsFamily._()
    : super(
        retry: noRetry,
        name: r'pushAdminStatsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PushAdminStatsProvider call(int days) =>
      PushAdminStatsProvider._(argument: days, from: this);

  @override
  String toString() => r'pushAdminStatsProvider';
}

@ProviderFor(pushAudienceOptions)
final pushAudienceOptionsProvider = PushAudienceOptionsFamily._();

final class PushAudienceOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<PushAudiencePage>,
          PushAudiencePage,
          FutureOr<PushAudiencePage>
        >
    with $FutureModifier<PushAudiencePage>, $FutureProvider<PushAudiencePage> {
  PushAudienceOptionsProvider._({
    required PushAudienceOptionsFamily super.from,
    required (PushAudienceType, {String search, int pageIndex, String? after})
    super.argument,
  }) : super(
         retry: noRetry,
         name: r'pushAudienceOptionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pushAudienceOptionsHash();

  @override
  String toString() {
    return r'pushAudienceOptionsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<PushAudiencePage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PushAudiencePage> create(Ref ref) {
    final argument =
        this.argument
            as (
              PushAudienceType, {
              String search,
              int pageIndex,
              String? after,
            });
    return pushAudienceOptions(
      ref,
      argument.$1,
      search: argument.search,
      pageIndex: argument.pageIndex,
      after: argument.after,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PushAudienceOptionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pushAudienceOptionsHash() =>
    r'aaaec0104af1a83f5cd9050c6ca3cb763cbb39ed';

final class PushAudienceOptionsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<PushAudiencePage>,
          (PushAudienceType, {String search, int pageIndex, String? after})
        > {
  PushAudienceOptionsFamily._()
    : super(
        retry: noRetry,
        name: r'pushAudienceOptionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PushAudienceOptionsProvider call(
    PushAudienceType type, {
    String search = '',
    int pageIndex = 1,
    String? after,
  }) => PushAudienceOptionsProvider._(
    argument: (type, search: search, pageIndex: pageIndex, after: after),
    from: this,
  );

  @override
  String toString() => r'pushAudienceOptionsProvider';
}

/// Admin push mutations: compose, test send, send/cancel campaign, settings.

@ProviderFor(PushAdminActions)
final pushAdminActionsProvider = PushAdminActionsProvider._();

/// Admin push mutations: compose, test send, send/cancel campaign, settings.
final class PushAdminActionsProvider
    extends $AsyncNotifierProvider<PushAdminActions, void> {
  /// Admin push mutations: compose, test send, send/cancel campaign, settings.
  PushAdminActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushAdminActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushAdminActionsHash();

  @$internal
  @override
  PushAdminActions create() => PushAdminActions();
}

String _$pushAdminActionsHash() => r'252194f70145b2dd3620920d8549787973677145';

/// Admin push mutations: compose, test send, send/cancel campaign, settings.

abstract class _$PushAdminActions extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
