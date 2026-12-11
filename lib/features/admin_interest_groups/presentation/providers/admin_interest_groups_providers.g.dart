// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_interest_groups_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminInterestGroupsController)
final adminInterestGroupsControllerProvider =
    AdminInterestGroupsControllerFamily._();

final class AdminInterestGroupsControllerProvider
    extends
        $AsyncNotifierProvider<AdminInterestGroupsController, AdminIgListView> {
  AdminInterestGroupsControllerProvider._({
    required AdminInterestGroupsControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminInterestGroupsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminInterestGroupsControllerHash();

  @override
  String toString() {
    return r'adminInterestGroupsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AdminInterestGroupsController create() => AdminInterestGroupsController();

  @override
  bool operator ==(Object other) {
    return other is AdminInterestGroupsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminInterestGroupsControllerHash() =>
    r'1bf3165a9e404ea1f4f4b595965c58c1db6b2e7b';

final class AdminInterestGroupsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AdminInterestGroupsController,
          AsyncValue<AdminIgListView>,
          AdminIgListView,
          FutureOr<AdminIgListView>,
          String
        > {
  AdminInterestGroupsControllerFamily._()
    : super(
        retry: noRetry,
        name: r'adminInterestGroupsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminInterestGroupsControllerProvider call(String search) =>
      AdminInterestGroupsControllerProvider._(argument: search, from: this);

  @override
  String toString() => r'adminInterestGroupsControllerProvider';
}

abstract class _$AdminInterestGroupsController
    extends $AsyncNotifier<AdminIgListView> {
  late final _$args = ref.$arg as String;
  String get search => _$args;

  FutureOr<AdminIgListView> build(String search);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AdminIgListView>, AdminIgListView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AdminIgListView>, AdminIgListView>,
              AsyncValue<AdminIgListView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// One Interest Group, fresh from the backend.

@ProviderFor(adminInterestGroup)
final adminInterestGroupProvider = AdminInterestGroupFamily._();

/// One Interest Group, fresh from the backend.

final class AdminInterestGroupProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdminInterestGroup>,
          AdminInterestGroup,
          FutureOr<AdminInterestGroup>
        >
    with
        $FutureModifier<AdminInterestGroup>,
        $FutureProvider<AdminInterestGroup> {
  /// One Interest Group, fresh from the backend.
  AdminInterestGroupProvider._({
    required AdminInterestGroupFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminInterestGroupProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminInterestGroupHash();

  @override
  String toString() {
    return r'adminInterestGroupProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdminInterestGroup> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AdminInterestGroup> create(Ref ref) {
    final argument = this.argument as String;
    return adminInterestGroup(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminInterestGroupProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminInterestGroupHash() =>
    r'6bb90c41d1f0e3e79c2db8534dd56b91cf02db4a';

/// One Interest Group, fresh from the backend.

final class AdminInterestGroupFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdminInterestGroup>, String> {
  AdminInterestGroupFamily._()
    : super(
        retry: noRetry,
        name: r'adminInterestGroupProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One Interest Group, fresh from the backend.

  AdminInterestGroupProvider call(String id) =>
      AdminInterestGroupProvider._(argument: id, from: this);

  @override
  String toString() => r'adminInterestGroupProvider';
}

/// Saving, activating and deactivating. Each reloads the group's page and
/// the list afterwards, after a refusal too: the usual cause is that
/// someone else changed it first.

@ProviderFor(AdminInterestGroupActions)
final adminInterestGroupActionsProvider = AdminInterestGroupActionsProvider._();

/// Saving, activating and deactivating. Each reloads the group's page and
/// the list afterwards, after a refusal too: the usual cause is that
/// someone else changed it first.
final class AdminInterestGroupActionsProvider
    extends $NotifierProvider<AdminInterestGroupActions, void> {
  /// Saving, activating and deactivating. Each reloads the group's page and
  /// the list afterwards, after a refusal too: the usual cause is that
  /// someone else changed it first.
  AdminInterestGroupActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminInterestGroupActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminInterestGroupActionsHash();

  @$internal
  @override
  AdminInterestGroupActions create() => AdminInterestGroupActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$adminInterestGroupActionsHash() =>
    r'b4f03bb9e931452908b1376db8d60b788b02d118';

/// Saving, activating and deactivating. Each reloads the group's page and
/// the list afterwards, after a refusal too: the usual cause is that
/// someone else changed it first.

abstract class _$AdminInterestGroupActions extends $Notifier<void> {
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
