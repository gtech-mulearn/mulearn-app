// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus_events_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CampusEventsController)
final campusEventsControllerProvider = CampusEventsControllerFamily._();

final class CampusEventsControllerProvider
    extends $AsyncNotifierProvider<CampusEventsController, CampusEventsView> {
  CampusEventsControllerProvider._({
    required CampusEventsControllerFamily super.from,
    required CampusEventFilter super.argument,
  }) : super(
         retry: noRetry,
         name: r'campusEventsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$campusEventsControllerHash();

  @override
  String toString() {
    return r'campusEventsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CampusEventsController create() => CampusEventsController();

  @override
  bool operator ==(Object other) {
    return other is CampusEventsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$campusEventsControllerHash() =>
    r'de9fb77df22f9f6dd12422d75147ea0d1d4ca639';

final class CampusEventsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CampusEventsController,
          AsyncValue<CampusEventsView>,
          CampusEventsView,
          FutureOr<CampusEventsView>,
          CampusEventFilter
        > {
  CampusEventsControllerFamily._()
    : super(
        retry: noRetry,
        name: r'campusEventsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CampusEventsControllerProvider call(CampusEventFilter filter) =>
      CampusEventsControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'campusEventsControllerProvider';
}

abstract class _$CampusEventsController
    extends $AsyncNotifier<CampusEventsView> {
  late final _$args = ref.$arg as CampusEventFilter;
  CampusEventFilter get filter => _$args;

  FutureOr<CampusEventsView> build(CampusEventFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CampusEventsView>, CampusEventsView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CampusEventsView>, CampusEventsView>,
              AsyncValue<CampusEventsView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
