// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interest_groups_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(interestGroupsRemoteDataSource)
final interestGroupsRemoteDataSourceProvider =
    InterestGroupsRemoteDataSourceProvider._();

final class InterestGroupsRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          InterestGroupsRemoteDataSource,
          InterestGroupsRemoteDataSource,
          InterestGroupsRemoteDataSource
        >
    with $Provider<InterestGroupsRemoteDataSource> {
  InterestGroupsRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interestGroupsRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interestGroupsRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<InterestGroupsRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InterestGroupsRemoteDataSource create(Ref ref) {
    return interestGroupsRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterestGroupsRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterestGroupsRemoteDataSource>(
        value,
      ),
    );
  }
}

String _$interestGroupsRemoteDataSourceHash() =>
    r'0eec931ccf5d2dcd03c84afad5abc2ef91721a9c';

/// Presentation depends on the [InterestGroupsRepository] contract
/// (rules.md §2/§5).

@ProviderFor(interestGroupsRepository)
final interestGroupsRepositoryProvider = InterestGroupsRepositoryProvider._();

/// Presentation depends on the [InterestGroupsRepository] contract
/// (rules.md §2/§5).

final class InterestGroupsRepositoryProvider
    extends
        $FunctionalProvider<
          InterestGroupsRepository,
          InterestGroupsRepository,
          InterestGroupsRepository
        >
    with $Provider<InterestGroupsRepository> {
  /// Presentation depends on the [InterestGroupsRepository] contract
  /// (rules.md §2/§5).
  InterestGroupsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interestGroupsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interestGroupsRepositoryHash();

  @$internal
  @override
  $ProviderElement<InterestGroupsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InterestGroupsRepository create(Ref ref) {
    return interestGroupsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterestGroupsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterestGroupsRepository>(value),
    );
  }
}

String _$interestGroupsRepositoryHash() =>
    r'38a50a508b393bfedc8eb5d7d86f5cb86bd3e8b6';

@ProviderFor(interestGroupsCatalog)
final interestGroupsCatalogProvider = InterestGroupsCatalogProvider._();

final class InterestGroupsCatalogProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<InterestGroupSummary>>,
          List<InterestGroupSummary>,
          FutureOr<List<InterestGroupSummary>>
        >
    with
        $FutureModifier<List<InterestGroupSummary>>,
        $FutureProvider<List<InterestGroupSummary>> {
  InterestGroupsCatalogProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interestGroupsCatalogProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interestGroupsCatalogHash();

  @$internal
  @override
  $FutureProviderElement<List<InterestGroupSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<InterestGroupSummary>> create(Ref ref) {
    return interestGroupsCatalog(ref);
  }
}

String _$interestGroupsCatalogHash() =>
    r'e3cabc5ddb53c9be19ebad74717481bb47677815';

@ProviderFor(interestGroupDetail)
final interestGroupDetailProvider = InterestGroupDetailFamily._();

final class InterestGroupDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<InterestGroupSummary>,
          InterestGroupSummary,
          FutureOr<InterestGroupSummary>
        >
    with
        $FutureModifier<InterestGroupSummary>,
        $FutureProvider<InterestGroupSummary> {
  InterestGroupDetailProvider._({
    required InterestGroupDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'interestGroupDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$interestGroupDetailHash();

  @override
  String toString() {
    return r'interestGroupDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<InterestGroupSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InterestGroupSummary> create(Ref ref) {
    final argument = this.argument as String;
    return interestGroupDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is InterestGroupDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$interestGroupDetailHash() =>
    r'a6778a80b8d4e7d944d996a47f012dd5b13e6107';

final class InterestGroupDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<InterestGroupSummary>, String> {
  InterestGroupDetailFamily._()
    : super(
        retry: null,
        name: r'interestGroupDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InterestGroupDetailProvider call(String id) =>
      InterestGroupDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'interestGroupDetailProvider';
}

@ProviderFor(myInterestGroupIds)
final myInterestGroupIdsProvider = MyInterestGroupIdsProvider._();

final class MyInterestGroupIdsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  MyInterestGroupIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'myInterestGroupIdsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myInterestGroupIdsHash();

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    return myInterestGroupIds(ref);
  }
}

String _$myInterestGroupIdsHash() =>
    r'79f4438b4dff64b5cfcfe5a2c6da494c287c3da5';

/// The first circles in a group, and how many it has, for its page.

@ProviderFor(circlesInGroup)
final circlesInGroupProvider = CirclesInGroupFamily._();

/// The first circles in a group, and how many it has, for its page.

final class CirclesInGroupProvider
    extends
        $FunctionalProvider<
          AsyncValue<IgPreview<IgCircleRef>>,
          IgPreview<IgCircleRef>,
          FutureOr<IgPreview<IgCircleRef>>
        >
    with
        $FutureModifier<IgPreview<IgCircleRef>>,
        $FutureProvider<IgPreview<IgCircleRef>> {
  /// The first circles in a group, and how many it has, for its page.
  CirclesInGroupProvider._({
    required CirclesInGroupFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'circlesInGroupProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$circlesInGroupHash();

  @override
  String toString() {
    return r'circlesInGroupProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<IgPreview<IgCircleRef>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<IgPreview<IgCircleRef>> create(Ref ref) {
    final argument = this.argument as String;
    return circlesInGroup(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CirclesInGroupProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$circlesInGroupHash() => r'ddd5e657f107a9f65b8b89fe0fd6a0d23a859334';

/// The first circles in a group, and how many it has, for its page.

final class CirclesInGroupFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<IgPreview<IgCircleRef>>, String> {
  CirclesInGroupFamily._()
    : super(
        retry: noRetry,
        name: r'circlesInGroupProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The first circles in a group, and how many it has, for its page.

  CirclesInGroupProvider call(String igId) =>
      CirclesInGroupProvider._(argument: igId, from: this);

  @override
  String toString() => r'circlesInGroupProvider';
}

/// The first events scoped to a group, and how many, for its page.

@ProviderFor(eventsInGroup)
final eventsInGroupProvider = EventsInGroupFamily._();

/// The first events scoped to a group, and how many, for its page.

final class EventsInGroupProvider
    extends
        $FunctionalProvider<
          AsyncValue<IgPreview<IgEventRef>>,
          IgPreview<IgEventRef>,
          FutureOr<IgPreview<IgEventRef>>
        >
    with
        $FutureModifier<IgPreview<IgEventRef>>,
        $FutureProvider<IgPreview<IgEventRef>> {
  /// The first events scoped to a group, and how many, for its page.
  EventsInGroupProvider._({
    required EventsInGroupFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'eventsInGroupProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$eventsInGroupHash();

  @override
  String toString() {
    return r'eventsInGroupProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<IgPreview<IgEventRef>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<IgPreview<IgEventRef>> create(Ref ref) {
    final argument = this.argument as String;
    return eventsInGroup(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EventsInGroupProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$eventsInGroupHash() => r'7c36224df46bc780c4097f38fd1bd7d59e03a5a9';

/// The first events scoped to a group, and how many, for its page.

final class EventsInGroupFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<IgPreview<IgEventRef>>, String> {
  EventsInGroupFamily._()
    : super(
        retry: noRetry,
        name: r'eventsInGroupProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The first events scoped to a group, and how many, for its page.

  EventsInGroupProvider call(String igId) =>
      EventsInGroupProvider._(argument: igId, from: this);

  @override
  String toString() => r'eventsInGroupProvider';
}

/// Joins or leaves one group through its own endpoints (FEAT-08) — no
/// full-list rewrite, so a group joined elsewhere can't be dropped — then
/// refreshes the shared profile so every card (and Profile) shows it.
///
/// A join the user has no room for fails with the reason ([igCapMessage])
/// without being sent.
///
/// Stays loading until the refreshed profile has landed and the member ids
/// are rebuilt from it. Settling earlier left a window (as long as the slow
/// `user-profile` request) where the old ids still said "not a member" and
/// the button read Join again right after joining.

@ProviderFor(InterestGroupMembershipController)
final interestGroupMembershipControllerProvider =
    InterestGroupMembershipControllerProvider._();

/// Joins or leaves one group through its own endpoints (FEAT-08) — no
/// full-list rewrite, so a group joined elsewhere can't be dropped — then
/// refreshes the shared profile so every card (and Profile) shows it.
///
/// A join the user has no room for fails with the reason ([igCapMessage])
/// without being sent.
///
/// Stays loading until the refreshed profile has landed and the member ids
/// are rebuilt from it. Settling earlier left a window (as long as the slow
/// `user-profile` request) where the old ids still said "not a member" and
/// the button read Join again right after joining.
final class InterestGroupMembershipControllerProvider
    extends $AsyncNotifierProvider<InterestGroupMembershipController, void> {
  /// Joins or leaves one group through its own endpoints (FEAT-08) — no
  /// full-list rewrite, so a group joined elsewhere can't be dropped — then
  /// refreshes the shared profile so every card (and Profile) shows it.
  ///
  /// A join the user has no room for fails with the reason ([igCapMessage])
  /// without being sent.
  ///
  /// Stays loading until the refreshed profile has landed and the member ids
  /// are rebuilt from it. Settling earlier left a window (as long as the slow
  /// `user-profile` request) where the old ids still said "not a member" and
  /// the button read Join again right after joining.
  InterestGroupMembershipControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interestGroupMembershipControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$interestGroupMembershipControllerHash();

  @$internal
  @override
  InterestGroupMembershipController create() =>
      InterestGroupMembershipController();
}

String _$interestGroupMembershipControllerHash() =>
    r'7c42db1b48488e86ee6c38abf1377121760ad42d';

/// Joins or leaves one group through its own endpoints (FEAT-08) — no
/// full-list rewrite, so a group joined elsewhere can't be dropped — then
/// refreshes the shared profile so every card (and Profile) shows it.
///
/// A join the user has no room for fails with the reason ([igCapMessage])
/// without being sent.
///
/// Stays loading until the refreshed profile has landed and the member ids
/// are rebuilt from it. Settling earlier left a window (as long as the slow
/// `user-profile` request) where the old ids still said "not a member" and
/// the button read Join again right after joining.

abstract class _$InterestGroupMembershipController
    extends $AsyncNotifier<void> {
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
