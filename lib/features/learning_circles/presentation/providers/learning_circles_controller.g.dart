// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_circles_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(learningCirclesRemoteDataSource)
final learningCirclesRemoteDataSourceProvider =
    LearningCirclesRemoteDataSourceProvider._();

final class LearningCirclesRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          LearningCirclesRemoteDataSource,
          LearningCirclesRemoteDataSource,
          LearningCirclesRemoteDataSource
        >
    with $Provider<LearningCirclesRemoteDataSource> {
  LearningCirclesRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'learningCirclesRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$learningCirclesRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<LearningCirclesRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LearningCirclesRemoteDataSource create(Ref ref) {
    return learningCirclesRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LearningCirclesRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LearningCirclesRemoteDataSource>(
        value,
      ),
    );
  }
}

String _$learningCirclesRemoteDataSourceHash() =>
    r'cfc5d781a7a261a7911caf4beac01091abd73717';

/// Presentation depends on the [LearningCirclesRepository] contract
/// (rules.md §2/§5).

@ProviderFor(learningCirclesRepository)
final learningCirclesRepositoryProvider = LearningCirclesRepositoryProvider._();

/// Presentation depends on the [LearningCirclesRepository] contract
/// (rules.md §2/§5).

final class LearningCirclesRepositoryProvider
    extends
        $FunctionalProvider<
          LearningCirclesRepository,
          LearningCirclesRepository,
          LearningCirclesRepository
        >
    with $Provider<LearningCirclesRepository> {
  /// Presentation depends on the [LearningCirclesRepository] contract
  /// (rules.md §2/§5).
  LearningCirclesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'learningCirclesRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$learningCirclesRepositoryHash();

  @$internal
  @override
  $ProviderElement<LearningCirclesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LearningCirclesRepository create(Ref ref) {
    return learningCirclesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LearningCirclesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LearningCirclesRepository>(value),
    );
  }
}

String _$learningCirclesRepositoryHash() =>
    r'edd8d64217e58b023a75bdf17ae4ff242fed470f';

@ProviderFor(myCircles)
final myCirclesProvider = MyCirclesProvider._();

final class MyCirclesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<LearningCircle>>,
          List<LearningCircle>,
          FutureOr<List<LearningCircle>>
        >
    with
        $FutureModifier<List<LearningCircle>>,
        $FutureProvider<List<LearningCircle>> {
  MyCirclesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myCirclesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myCirclesHash();

  @$internal
  @override
  $FutureProviderElement<List<LearningCircle>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<LearningCircle>> create(Ref ref) {
    return myCircles(ref);
  }
}

String _$myCirclesHash() => r'1fe2564b81aa0ce7d0502f2fa31fff8b9912b373';

@ProviderFor(circleDetail)
final circleDetailProvider = CircleDetailFamily._();

final class CircleDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<LearningCircleDetail>,
          LearningCircleDetail,
          FutureOr<LearningCircleDetail>
        >
    with
        $FutureModifier<LearningCircleDetail>,
        $FutureProvider<LearningCircleDetail> {
  CircleDetailProvider._({
    required CircleDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'circleDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$circleDetailHash();

  @override
  String toString() {
    return r'circleDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<LearningCircleDetail> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LearningCircleDetail> create(Ref ref) {
    final argument = this.argument as String;
    return circleDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CircleDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$circleDetailHash() => r'6a94a629c7d0b5fbacac51c7a7c9f2f5b0a2f4ec';

final class CircleDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<LearningCircleDetail>, String> {
  CircleDetailFamily._()
    : super(
        retry: null,
        name: r'circleDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CircleDetailProvider call(String id) =>
      CircleDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'circleDetailProvider';
}

@ProviderFor(circleMembers)
final circleMembersProvider = CircleMembersFamily._();

final class CircleMembersProvider
    extends
        $FunctionalProvider<
          AsyncValue<CircleMembers>,
          CircleMembers,
          FutureOr<CircleMembers>
        >
    with $FutureModifier<CircleMembers>, $FutureProvider<CircleMembers> {
  CircleMembersProvider._({
    required CircleMembersFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'circleMembersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$circleMembersHash();

  @override
  String toString() {
    return r'circleMembersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CircleMembers> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CircleMembers> create(Ref ref) {
    final argument = this.argument as String;
    return circleMembers(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CircleMembersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$circleMembersHash() => r'61f1da6b05c32912b2c83f9cac9d4f49a0a36ffd';

final class CircleMembersFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CircleMembers>, String> {
  CircleMembersFamily._()
    : super(
        retry: null,
        name: r'circleMembersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CircleMembersProvider call(String id) =>
      CircleMembersProvider._(argument: id, from: this);

  @override
  String toString() => r'circleMembersProvider';
}

@ProviderFor(circleJoinRequests)
final circleJoinRequestsProvider = CircleJoinRequestsFamily._();

final class CircleJoinRequestsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<JoinRequest>>,
          List<JoinRequest>,
          FutureOr<List<JoinRequest>>
        >
    with
        $FutureModifier<List<JoinRequest>>,
        $FutureProvider<List<JoinRequest>> {
  CircleJoinRequestsProvider._({
    required CircleJoinRequestsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'circleJoinRequestsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$circleJoinRequestsHash();

  @override
  String toString() {
    return r'circleJoinRequestsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<JoinRequest>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<JoinRequest>> create(Ref ref) {
    final argument = this.argument as String;
    return circleJoinRequests(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CircleJoinRequestsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$circleJoinRequestsHash() =>
    r'04700bdef56bb8eb0cef6eca0f439cbf1fa35e68';

final class CircleJoinRequestsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<JoinRequest>>, String> {
  CircleJoinRequestsFamily._()
    : super(
        retry: null,
        name: r'circleJoinRequestsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CircleJoinRequestsProvider call(String id) =>
      CircleJoinRequestsProvider._(argument: id, from: this);

  @override
  String toString() => r'circleJoinRequestsProvider';
}

@ProviderFor(circleSentInvites)
final circleSentInvitesProvider = CircleSentInvitesFamily._();

final class CircleSentInvitesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CircleInvite>>,
          List<CircleInvite>,
          FutureOr<List<CircleInvite>>
        >
    with
        $FutureModifier<List<CircleInvite>>,
        $FutureProvider<List<CircleInvite>> {
  CircleSentInvitesProvider._({
    required CircleSentInvitesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'circleSentInvitesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$circleSentInvitesHash();

  @override
  String toString() {
    return r'circleSentInvitesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CircleInvite>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CircleInvite>> create(Ref ref) {
    final argument = this.argument as String;
    return circleSentInvites(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CircleSentInvitesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$circleSentInvitesHash() => r'38134681215caab627bb3de8217bfd403a2d3f62';

final class CircleSentInvitesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CircleInvite>>, String> {
  CircleSentInvitesFamily._()
    : super(
        retry: null,
        name: r'circleSentInvitesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CircleSentInvitesProvider call(String id) =>
      CircleSentInvitesProvider._(argument: id, from: this);

  @override
  String toString() => r'circleSentInvitesProvider';
}

@ProviderFor(myPendingCircleInvites)
final myPendingCircleInvitesProvider = MyPendingCircleInvitesProvider._();

final class MyPendingCircleInvitesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ReceivedCircleInvite>>,
          List<ReceivedCircleInvite>,
          FutureOr<List<ReceivedCircleInvite>>
        >
    with
        $FutureModifier<List<ReceivedCircleInvite>>,
        $FutureProvider<List<ReceivedCircleInvite>> {
  MyPendingCircleInvitesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myPendingCircleInvitesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myPendingCircleInvitesHash();

  @$internal
  @override
  $FutureProviderElement<List<ReceivedCircleInvite>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ReceivedCircleInvite>> create(Ref ref) {
    return myPendingCircleInvites(ref);
  }
}

String _$myPendingCircleInvitesHash() =>
    r'39f134bc9cd21e1614cf523a7edc6d40b7edddd6';

/// IG options for the create-circle picker — `{id, name}` only (rules.md
/// §2: fetched independently rather than importing the `interest_groups`
/// feature's richer catalog).

@ProviderFor(circleIgOptions)
final circleIgOptionsProvider = CircleIgOptionsProvider._();

/// IG options for the create-circle picker — `{id, name}` only (rules.md
/// §2: fetched independently rather than importing the `interest_groups`
/// feature's richer catalog).

final class CircleIgOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SelectOption>>,
          List<SelectOption>,
          FutureOr<List<SelectOption>>
        >
    with
        $FutureModifier<List<SelectOption>>,
        $FutureProvider<List<SelectOption>> {
  /// IG options for the create-circle picker — `{id, name}` only (rules.md
  /// §2: fetched independently rather than importing the `interest_groups`
  /// feature's richer catalog).
  CircleIgOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'circleIgOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$circleIgOptionsHash();

  @$internal
  @override
  $FutureProviderElement<List<SelectOption>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SelectOption>> create(Ref ref) {
    return circleIgOptions(ref);
  }
}

String _$circleIgOptionsHash() => r'b0089f447a4e2bc35866de0b8d41304bb9a5b09a';

/// Accumulates circle catalog pages across "load more", one list per
/// [CircleFilter] (a new filter starts again at page 1). A failed page keeps
/// the circles already shown and records the error for an inline retry.

@ProviderFor(CirclesListController)
final circlesListControllerProvider = CirclesListControllerFamily._();

/// Accumulates circle catalog pages across "load more", one list per
/// [CircleFilter] (a new filter starts again at page 1). A failed page keeps
/// the circles already shown and records the error for an inline retry.
final class CirclesListControllerProvider
    extends
        $AsyncNotifierProvider<
          CirclesListController,
          PagedState<LearningCircle>
        > {
  /// Accumulates circle catalog pages across "load more", one list per
  /// [CircleFilter] (a new filter starts again at page 1). A failed page keeps
  /// the circles already shown and records the error for an inline retry.
  CirclesListControllerProvider._({
    required CirclesListControllerFamily super.from,
    required CircleFilter super.argument,
  }) : super(
         retry: null,
         name: r'circlesListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$circlesListControllerHash();

  @override
  String toString() {
    return r'circlesListControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CirclesListController create() => CirclesListController();

  @override
  bool operator ==(Object other) {
    return other is CirclesListControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$circlesListControllerHash() =>
    r'b90ea736f412a5e7c1f5fd1cd3b2a756be5b6d36';

/// Accumulates circle catalog pages across "load more", one list per
/// [CircleFilter] (a new filter starts again at page 1). A failed page keeps
/// the circles already shown and records the error for an inline retry.

final class CirclesListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CirclesListController,
          AsyncValue<PagedState<LearningCircle>>,
          PagedState<LearningCircle>,
          FutureOr<PagedState<LearningCircle>>,
          CircleFilter
        > {
  CirclesListControllerFamily._()
    : super(
        retry: null,
        name: r'circlesListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Accumulates circle catalog pages across "load more", one list per
  /// [CircleFilter] (a new filter starts again at page 1). A failed page keeps
  /// the circles already shown and records the error for an inline retry.

  CirclesListControllerProvider call(CircleFilter filter) =>
      CirclesListControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'circlesListControllerProvider';
}

/// Accumulates circle catalog pages across "load more", one list per
/// [CircleFilter] (a new filter starts again at page 1). A failed page keeps
/// the circles already shown and records the error for an inline retry.

abstract class _$CirclesListController
    extends $AsyncNotifier<PagedState<LearningCircle>> {
  late final _$args = ref.$arg as CircleFilter;
  CircleFilter get filter => _$args;

  FutureOr<PagedState<LearningCircle>> build(CircleFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedState<LearningCircle>>,
              PagedState<LearningCircle>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<LearningCircle>>,
                PagedState<LearningCircle>
              >,
              AsyncValue<PagedState<LearningCircle>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Circles deleted in this session. The lists refetch after a delete, but
/// if that fails they keep their old rows; these are hidden from them
/// either way, so a deleted circle can't be opened again.

@ProviderFor(DeletedCircles)
final deletedCirclesProvider = DeletedCirclesProvider._();

/// Circles deleted in this session. The lists refetch after a delete, but
/// if that fails they keep their old rows; these are hidden from them
/// either way, so a deleted circle can't be opened again.
final class DeletedCirclesProvider
    extends $NotifierProvider<DeletedCircles, Set<String>> {
  /// Circles deleted in this session. The lists refetch after a delete, but
  /// if that fails they keep their old rows; these are hidden from them
  /// either way, so a deleted circle can't be opened again.
  DeletedCirclesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deletedCirclesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deletedCirclesHash();

  @$internal
  @override
  DeletedCircles create() => DeletedCircles();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$deletedCirclesHash() => r'ca72f013152219b1cab8f1c3e107fb38ce3fd72e';

/// Circles deleted in this session. The lists refetch after a delete, but
/// if that fails they keep their old rows; these are hidden from them
/// either way, so a deleted circle can't be opened again.

abstract class _$DeletedCircles extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Every mutating circle action (create/edit/delete/join/membership/
/// invites) — a single notifier so screens show one consistent busy/error
/// state, mirroring [InterestGroupMembershipController]'s pattern.

@ProviderFor(CircleActionsController)
final circleActionsControllerProvider = CircleActionsControllerProvider._();

/// Every mutating circle action (create/edit/delete/join/membership/
/// invites) — a single notifier so screens show one consistent busy/error
/// state, mirroring [InterestGroupMembershipController]'s pattern.
final class CircleActionsControllerProvider
    extends $AsyncNotifierProvider<CircleActionsController, void> {
  /// Every mutating circle action (create/edit/delete/join/membership/
  /// invites) — a single notifier so screens show one consistent busy/error
  /// state, mirroring [InterestGroupMembershipController]'s pattern.
  CircleActionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'circleActionsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$circleActionsControllerHash();

  @$internal
  @override
  CircleActionsController create() => CircleActionsController();
}

String _$circleActionsControllerHash() =>
    r'356e333e2e055f4f9553bb106dbe2d6afca5fdb9';

/// Every mutating circle action (create/edit/delete/join/membership/
/// invites) — a single notifier so screens show one consistent busy/error
/// state, mirroring [InterestGroupMembershipController]'s pattern.

abstract class _$CircleActionsController extends $AsyncNotifier<void> {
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
