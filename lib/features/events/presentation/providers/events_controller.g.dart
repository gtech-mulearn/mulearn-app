// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(eventsRemoteDataSource)
final eventsRemoteDataSourceProvider = EventsRemoteDataSourceProvider._();

final class EventsRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          EventsRemoteDataSource,
          EventsRemoteDataSource,
          EventsRemoteDataSource
        >
    with $Provider<EventsRemoteDataSource> {
  EventsRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventsRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventsRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<EventsRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EventsRemoteDataSource create(Ref ref) {
    return eventsRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventsRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventsRemoteDataSource>(value),
    );
  }
}

String _$eventsRemoteDataSourceHash() =>
    r'57b8b8b4b933237957efab8ef01b9592029af71d';

/// Presentation depends on the [EventsRepository] contract (rules.md §2/§5).

@ProviderFor(eventsRepository)
final eventsRepositoryProvider = EventsRepositoryProvider._();

/// Presentation depends on the [EventsRepository] contract (rules.md §2/§5).

final class EventsRepositoryProvider
    extends
        $FunctionalProvider<
          EventsRepository,
          EventsRepository,
          EventsRepository
        >
    with $Provider<EventsRepository> {
  /// Presentation depends on the [EventsRepository] contract (rules.md §2/§5).
  EventsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventsRepositoryHash();

  @$internal
  @override
  $ProviderElement<EventsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EventsRepository create(Ref ref) {
    return eventsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EventsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EventsRepository>(value),
    );
  }
}

String _$eventsRepositoryHash() => r'cf8d4a0f65937e431bab8cf0291df0634b30eb6b';

@ProviderFor(eventDetail)
final eventDetailProvider = EventDetailFamily._();

final class EventDetailProvider
    extends $FunctionalProvider<AsyncValue<Event>, Event, FutureOr<Event>>
    with $FutureModifier<Event>, $FutureProvider<Event> {
  EventDetailProvider._({
    required EventDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'eventDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$eventDetailHash();

  @override
  String toString() {
    return r'eventDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Event> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Event> create(Ref ref) {
    final argument = this.argument as String;
    return eventDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EventDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$eventDetailHash() => r'ddf0a7cb9385aaf18b04e87d7e9817e195aced34';

final class EventDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Event>, String> {
  EventDetailFamily._()
    : super(
        retry: null,
        name: r'eventDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EventDetailProvider call(String id) =>
      EventDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'eventDetailProvider';
}

/// Accumulates event pages across "load more", one list per [EventFilter]
/// (a new filter starts again at page 1). A failed page keeps the events
/// already shown and records the error for an inline retry.

@ProviderFor(EventsListController)
final eventsListControllerProvider = EventsListControllerFamily._();

/// Accumulates event pages across "load more", one list per [EventFilter]
/// (a new filter starts again at page 1). A failed page keeps the events
/// already shown and records the error for an inline retry.
final class EventsListControllerProvider
    extends $AsyncNotifierProvider<EventsListController, PagedState<Event>> {
  /// Accumulates event pages across "load more", one list per [EventFilter]
  /// (a new filter starts again at page 1). A failed page keeps the events
  /// already shown and records the error for an inline retry.
  EventsListControllerProvider._({
    required EventsListControllerFamily super.from,
    required EventFilter super.argument,
  }) : super(
         retry: null,
         name: r'eventsListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$eventsListControllerHash();

  @override
  String toString() {
    return r'eventsListControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EventsListController create() => EventsListController();

  @override
  bool operator ==(Object other) {
    return other is EventsListControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$eventsListControllerHash() =>
    r'b3c6c00211679e4ab6defec7e2ffd1bda3859dcc';

/// Accumulates event pages across "load more", one list per [EventFilter]
/// (a new filter starts again at page 1). A failed page keeps the events
/// already shown and records the error for an inline retry.

final class EventsListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          EventsListController,
          AsyncValue<PagedState<Event>>,
          PagedState<Event>,
          FutureOr<PagedState<Event>>,
          EventFilter
        > {
  EventsListControllerFamily._()
    : super(
        retry: null,
        name: r'eventsListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Accumulates event pages across "load more", one list per [EventFilter]
  /// (a new filter starts again at page 1). A failed page keeps the events
  /// already shown and records the error for an inline retry.

  EventsListControllerProvider call(EventFilter filter) =>
      EventsListControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'eventsListControllerProvider';
}

/// Accumulates event pages across "load more", one list per [EventFilter]
/// (a new filter starts again at page 1). A failed page keeps the events
/// already shown and records the error for an inline retry.

abstract class _$EventsListController
    extends $AsyncNotifier<PagedState<Event>> {
  late final _$args = ref.$arg as EventFilter;
  EventFilter get filter => _$args;

  FutureOr<PagedState<Event>> build(EventFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PagedState<Event>>, PagedState<Event>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PagedState<Event>>, PagedState<Event>>,
              AsyncValue<PagedState<Event>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Toggles interest for a single event, then refreshes what shows it: from a
/// list, that list's row is updated in place; otherwise the lists reload.

@ProviderFor(EventInterestController)
final eventInterestControllerProvider = EventInterestControllerProvider._();

/// Toggles interest for a single event, then refreshes what shows it: from a
/// list, that list's row is updated in place; otherwise the lists reload.
final class EventInterestControllerProvider
    extends $AsyncNotifierProvider<EventInterestController, void> {
  /// Toggles interest for a single event, then refreshes what shows it: from a
  /// list, that list's row is updated in place; otherwise the lists reload.
  EventInterestControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventInterestControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventInterestControllerHash();

  @$internal
  @override
  EventInterestController create() => EventInterestController();
}

String _$eventInterestControllerHash() =>
    r'67bdad6bb8d0ad1bd43dd5761e9cbc57d4a4464a';

/// Toggles interest for a single event, then refreshes what shows it: from a
/// list, that list's row is updated in place; otherwise the lists reload.

abstract class _$EventInterestController extends $AsyncNotifier<void> {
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
