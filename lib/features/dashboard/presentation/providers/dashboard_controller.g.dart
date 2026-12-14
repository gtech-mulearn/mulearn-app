// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dashboardRemoteDataSource)
final dashboardRemoteDataSourceProvider = DashboardRemoteDataSourceProvider._();

final class DashboardRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          DashboardRemoteDataSource,
          DashboardRemoteDataSource,
          DashboardRemoteDataSource
        >
    with $Provider<DashboardRemoteDataSource> {
  DashboardRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<DashboardRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DashboardRemoteDataSource create(Ref ref) {
    return dashboardRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardRemoteDataSource>(value),
    );
  }
}

String _$dashboardRemoteDataSourceHash() =>
    r'0fe8dc540cdbf6ec63852b5682cae016cc1bd745';

/// Presentation depends on the [DashboardRepository] contract (rules.md
/// §2/§5).

@ProviderFor(dashboardRepository)
final dashboardRepositoryProvider = DashboardRepositoryProvider._();

/// Presentation depends on the [DashboardRepository] contract (rules.md
/// §2/§5).

final class DashboardRepositoryProvider
    extends
        $FunctionalProvider<
          DashboardRepository,
          DashboardRepository,
          DashboardRepository
        >
    with $Provider<DashboardRepository> {
  /// Presentation depends on the [DashboardRepository] contract (rules.md
  /// §2/§5).
  DashboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<DashboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DashboardRepository create(Ref ref) {
    return dashboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DashboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DashboardRepository>(value),
    );
  }
}

String _$dashboardRepositoryHash() =>
    r'7b8de6e77090b445fd69facc27796ecb670a7ec1';

/// The learner's week for Home (weekly karma, streak, next meetup). Fetched
/// when Home is shown and on pull-to-refresh; a failure shows its own retry.

@ProviderFor(learnerSummary)
final learnerSummaryProvider = LearnerSummaryProvider._();

/// The learner's week for Home (weekly karma, streak, next meetup). Fetched
/// when Home is shown and on pull-to-refresh; a failure shows its own retry.

final class LearnerSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<LearnerSummary>,
          LearnerSummary,
          FutureOr<LearnerSummary>
        >
    with $FutureModifier<LearnerSummary>, $FutureProvider<LearnerSummary> {
  /// The learner's week for Home (weekly karma, streak, next meetup). Fetched
  /// when Home is shown and on pull-to-refresh; a failure shows its own retry.
  LearnerSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'learnerSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$learnerSummaryHash();

  @$internal
  @override
  $FutureProviderElement<LearnerSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LearnerSummary> create(Ref ref) {
    return learnerSummary(ref);
  }
}

String _$learnerSummaryHash() => r'd06bf252a93faa62a77a14570221ac77d5e8da34';

/// What's on at the learner's campus, then what's coming up for their
/// groups ([pickHomeHappenings]). Three requests: the first page of events,
/// upcoming Office Hours, and the group catalog (cached by the server for
/// ten minutes) for each group's cluster. A failed one leaves its part out.

@ProviderFor(homeHappenings)
final homeHappeningsProvider = HomeHappeningsProvider._();

/// What's on at the learner's campus, then what's coming up for their
/// groups ([pickHomeHappenings]). Three requests: the first page of events,
/// upcoming Office Hours, and the group catalog (cached by the server for
/// ten minutes) for each group's cluster. A failed one leaves its part out.

final class HomeHappeningsProvider
    extends
        $FunctionalProvider<
          AsyncValue<HomeHappenings>,
          HomeHappenings,
          FutureOr<HomeHappenings>
        >
    with $FutureModifier<HomeHappenings>, $FutureProvider<HomeHappenings> {
  /// What's on at the learner's campus, then what's coming up for their
  /// groups ([pickHomeHappenings]). Three requests: the first page of events,
  /// upcoming Office Hours, and the group catalog (cached by the server for
  /// ten minutes) for each group's cluster. A failed one leaves its part out.
  HomeHappeningsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'homeHappeningsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeHappeningsHash();

  @$internal
  @override
  $FutureProviderElement<HomeHappenings> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HomeHappenings> create(Ref ref) {
    return homeHappenings(ref);
  }
}

String _$homeHappeningsHash() => r'e3bd0f82350b711773fb9bb870dd28e537e463ad';

@ProviderFor(FeaturedEventsController)
final featuredEventsControllerProvider = FeaturedEventsControllerProvider._();

final class FeaturedEventsControllerProvider
    extends
        $AsyncNotifierProvider<FeaturedEventsController, List<FeaturedEvent>> {
  FeaturedEventsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featuredEventsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featuredEventsControllerHash();

  @$internal
  @override
  FeaturedEventsController create() => FeaturedEventsController();
}

String _$featuredEventsControllerHash() =>
    r'0cb74784882d43da34f2d3050c7b94989ca64131';

abstract class _$FeaturedEventsController
    extends $AsyncNotifier<List<FeaturedEvent>> {
  FutureOr<List<FeaturedEvent>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<FeaturedEvent>>, List<FeaturedEvent>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<FeaturedEvent>>, List<FeaturedEvent>>,
              AsyncValue<List<FeaturedEvent>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(MyProgressSummaryController)
final myProgressSummaryControllerProvider =
    MyProgressSummaryControllerProvider._();

final class MyProgressSummaryControllerProvider
    extends
        $AsyncNotifierProvider<MyProgressSummaryController, MyProgressSummary> {
  MyProgressSummaryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'myProgressSummaryControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myProgressSummaryControllerHash();

  @$internal
  @override
  MyProgressSummaryController create() => MyProgressSummaryController();
}

String _$myProgressSummaryControllerHash() =>
    r'26cab38835ff8a435fa5739f1b8ea8cdcf62260c';

abstract class _$MyProgressSummaryController
    extends $AsyncNotifier<MyProgressSummary> {
  FutureOr<MyProgressSummary> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<MyProgressSummary>, MyProgressSummary>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MyProgressSummary>, MyProgressSummary>,
              AsyncValue<MyProgressSummary>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
