// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaigns_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Push campaigns, newest first. Loads on open and on pull-to-refresh, and
/// after the user's own create, send or cancel. Nothing polls.

@ProviderFor(CampaignsController)
final campaignsControllerProvider = CampaignsControllerProvider._();

/// Push campaigns, newest first. Loads on open and on pull-to-refresh, and
/// after the user's own create, send or cancel. Nothing polls.
final class CampaignsControllerProvider
    extends $AsyncNotifierProvider<CampaignsController, List<PushCampaign>> {
  /// Push campaigns, newest first. Loads on open and on pull-to-refresh, and
  /// after the user's own create, send or cancel. Nothing polls.
  CampaignsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'campaignsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campaignsControllerHash();

  @$internal
  @override
  CampaignsController create() => CampaignsController();
}

String _$campaignsControllerHash() =>
    r'c549452d1eb848bf2b30b534b37454b53fa5a2b7';

/// Push campaigns, newest first. Loads on open and on pull-to-refresh, and
/// after the user's own create, send or cancel. Nothing polls.

abstract class _$CampaignsController
    extends $AsyncNotifier<List<PushCampaign>> {
  FutureOr<List<PushCampaign>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<PushCampaign>>, List<PushCampaign>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PushCampaign>>, List<PushCampaign>>,
              AsyncValue<List<PushCampaign>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// One campaign by id, null when there is none. The detail uses it for a
/// campaign that isn't in the list, which holds only the newest 100 (Sent
/// history can open older ones).

@ProviderFor(campaignById)
final campaignByIdProvider = CampaignByIdFamily._();

/// One campaign by id, null when there is none. The detail uses it for a
/// campaign that isn't in the list, which holds only the newest 100 (Sent
/// history can open older ones).

final class CampaignByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<PushCampaign?>,
          PushCampaign?,
          FutureOr<PushCampaign?>
        >
    with $FutureModifier<PushCampaign?>, $FutureProvider<PushCampaign?> {
  /// One campaign by id, null when there is none. The detail uses it for a
  /// campaign that isn't in the list, which holds only the newest 100 (Sent
  /// history can open older ones).
  CampaignByIdProvider._({
    required CampaignByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'campaignByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$campaignByIdHash();

  @override
  String toString() {
    return r'campaignByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PushCampaign?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PushCampaign?> create(Ref ref) {
    final argument = this.argument as String;
    return campaignById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CampaignByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$campaignByIdHash() => r'df101b64b4464056c1e572ec135536d2f4db2a68';

/// One campaign by id, null when there is none. The detail uses it for a
/// campaign that isn't in the list, which holds only the newest 100 (Sent
/// history can open older ones).

final class CampaignByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PushCampaign?>, String> {
  CampaignByIdFamily._()
    : super(
        retry: noRetry,
        name: r'campaignByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One campaign by id, null when there is none. The detail uses it for a
  /// campaign that isn't in the list, which holds only the newest 100 (Sent
  /// history can open older ones).

  CampaignByIdProvider call(String id) =>
      CampaignByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'campaignByIdProvider';
}
