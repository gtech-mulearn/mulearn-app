// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approvals_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The first few college links and the campus's total, for Approvals.

@ProviderFor(orgLinkRequests)
final orgLinkRequestsProvider = OrgLinkRequestsProvider._();

/// The first few college links and the campus's total, for Approvals.

final class OrgLinkRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<OrgLinkPage>,
          OrgLinkPage,
          FutureOr<OrgLinkPage>
        >
    with $FutureModifier<OrgLinkPage>, $FutureProvider<OrgLinkPage> {
  /// The first few college links and the campus's total, for Approvals.
  OrgLinkRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'orgLinkRequestsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orgLinkRequestsHash();

  @$internal
  @override
  $FutureProviderElement<OrgLinkPage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<OrgLinkPage> create(Ref ref) {
    return orgLinkRequests(ref);
  }
}

String _$orgLinkRequestsHash() => r'6a629f7b75140997f0e2dac5c9800159d8e0ec5a';

@ProviderFor(OrgLinksController)
final orgLinksControllerProvider = OrgLinksControllerFamily._();

final class OrgLinksControllerProvider
    extends $AsyncNotifierProvider<OrgLinksController, OrgLinksView> {
  OrgLinksControllerProvider._({
    required OrgLinksControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'orgLinksControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$orgLinksControllerHash();

  @override
  String toString() {
    return r'orgLinksControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OrgLinksController create() => OrgLinksController();

  @override
  bool operator ==(Object other) {
    return other is OrgLinksControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$orgLinksControllerHash() =>
    r'4704e4d63ccf21e2b2e57edfcd7fbc9c5d9e0ce0';

final class OrgLinksControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          OrgLinksController,
          AsyncValue<OrgLinksView>,
          OrgLinksView,
          FutureOr<OrgLinksView>,
          String
        > {
  OrgLinksControllerFamily._()
    : super(
        retry: noRetry,
        name: r'orgLinksControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OrgLinksControllerProvider call(String search) =>
      OrgLinksControllerProvider._(argument: search, from: this);

  @override
  String toString() => r'orgLinksControllerProvider';
}

abstract class _$OrgLinksController extends $AsyncNotifier<OrgLinksView> {
  late final _$args = ref.$arg as String;
  String get search => _$args;

  FutureOr<OrgLinksView> build(String search);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<OrgLinksView>, OrgLinksView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OrgLinksView>, OrgLinksView>,
              AsyncValue<OrgLinksView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(pendingCampusEvents)
final pendingCampusEventsProvider = PendingCampusEventsProvider._();

final class PendingCampusEventsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PendingCampusEvent>>,
          List<PendingCampusEvent>,
          FutureOr<List<PendingCampusEvent>>
        >
    with
        $FutureModifier<List<PendingCampusEvent>>,
        $FutureProvider<List<PendingCampusEvent>> {
  PendingCampusEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'pendingCampusEventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingCampusEventsHash();

  @$internal
  @override
  $FutureProviderElement<List<PendingCampusEvent>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PendingCampusEvent>> create(Ref ref) {
    return pendingCampusEvents(ref);
  }
}

String _$pendingCampusEventsHash() =>
    r'58c436626704f29854c14eba642d6dbeaa93f1e5';

@ProviderFor(collabInvites)
final collabInvitesProvider = CollabInvitesProvider._();

final class CollabInvitesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CollabInvite>>,
          List<CollabInvite>,
          FutureOr<List<CollabInvite>>
        >
    with
        $FutureModifier<List<CollabInvite>>,
        $FutureProvider<List<CollabInvite>> {
  CollabInvitesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'collabInvitesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$collabInvitesHash();

  @$internal
  @override
  $FutureProviderElement<List<CollabInvite>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CollabInvite>> create(Ref ref) {
    return collabInvites(ref);
  }
}

String _$collabInvitesHash() => r'994be6a8076b46c700f0cb375da6a7994470a615';

/// Every decision reloads its list afterwards — after a refusal too, since
/// the usual cause is someone else having handled it already.

@ProviderFor(ApprovalActions)
final approvalActionsProvider = ApprovalActionsProvider._();

/// Every decision reloads its list afterwards — after a refusal too, since
/// the usual cause is someone else having handled it already.
final class ApprovalActionsProvider
    extends $NotifierProvider<ApprovalActions, void> {
  /// Every decision reloads its list afterwards — after a refusal too, since
  /// the usual cause is someone else having handled it already.
  ApprovalActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'approvalActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$approvalActionsHash();

  @$internal
  @override
  ApprovalActions create() => ApprovalActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$approvalActionsHash() => r'd7a954c698bb689788bfdc79bbc512c8802b8cb0';

/// Every decision reloads its list afterwards — after a refusal too, since
/// the usual cause is someone else having handled it already.

abstract class _$ApprovalActions extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
