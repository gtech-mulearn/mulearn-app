// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_activity_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the intern logged, sent and handed in, newest first: everything, or
/// only one [kind]. It is put together from the lists of each kind, so
/// whatever changes one of those changes it, too, also while one loads again
/// or couldn't.
///
/// To wait for a reload, use [whenLoaded]: its future can end before all lists
/// are there, with the rows they had.

@ProviderFor(InternActivityController)
final internActivityControllerProvider = InternActivityControllerFamily._();

/// What the intern logged, sent and handed in, newest first: everything, or
/// only one [kind]. It is put together from the lists of each kind, so
/// whatever changes one of those changes it, too, also while one loads again
/// or couldn't.
///
/// To wait for a reload, use [whenLoaded]: its future can end before all lists
/// are there, with the rows they had.
final class InternActivityControllerProvider
    extends
        $AsyncNotifierProvider<
          InternActivityController,
          MergedPages<InternActivity>
        > {
  /// What the intern logged, sent and handed in, newest first: everything, or
  /// only one [kind]. It is put together from the lists of each kind, so
  /// whatever changes one of those changes it, too, also while one loads again
  /// or couldn't.
  ///
  /// To wait for a reload, use [whenLoaded]: its future can end before all lists
  /// are there, with the rows they had.
  InternActivityControllerProvider._({
    required InternActivityControllerFamily super.from,
    required ActivityKind? super.argument,
  }) : super(
         retry: noRetry,
         name: r'internActivityControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internActivityControllerHash();

  @override
  String toString() {
    return r'internActivityControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InternActivityController create() => InternActivityController();

  @override
  bool operator ==(Object other) {
    return other is InternActivityControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internActivityControllerHash() =>
    r'0591415836fac06cdb95641ed5fdba8dc3cf0d1b';

/// What the intern logged, sent and handed in, newest first: everything, or
/// only one [kind]. It is put together from the lists of each kind, so
/// whatever changes one of those changes it, too, also while one loads again
/// or couldn't.
///
/// To wait for a reload, use [whenLoaded]: its future can end before all lists
/// are there, with the rows they had.

final class InternActivityControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          InternActivityController,
          AsyncValue<MergedPages<InternActivity>>,
          MergedPages<InternActivity>,
          FutureOr<MergedPages<InternActivity>>,
          ActivityKind?
        > {
  InternActivityControllerFamily._()
    : super(
        retry: noRetry,
        name: r'internActivityControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// What the intern logged, sent and handed in, newest first: everything, or
  /// only one [kind]. It is put together from the lists of each kind, so
  /// whatever changes one of those changes it, too, also while one loads again
  /// or couldn't.
  ///
  /// To wait for a reload, use [whenLoaded]: its future can end before all lists
  /// are there, with the rows they had.

  InternActivityControllerProvider call(ActivityKind? kind) =>
      InternActivityControllerProvider._(argument: kind, from: this);

  @override
  String toString() => r'internActivityControllerProvider';
}

/// What the intern logged, sent and handed in, newest first: everything, or
/// only one [kind]. It is put together from the lists of each kind, so
/// whatever changes one of those changes it, too, also while one loads again
/// or couldn't.
///
/// To wait for a reload, use [whenLoaded]: its future can end before all lists
/// are there, with the rows they had.

abstract class _$InternActivityController
    extends $AsyncNotifier<MergedPages<InternActivity>> {
  late final _$args = ref.$arg as ActivityKind?;
  ActivityKind? get kind => _$args;

  FutureOr<MergedPages<InternActivity>> build(ActivityKind? kind);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<MergedPages<InternActivity>>,
              MergedPages<InternActivity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<MergedPages<InternActivity>>,
                MergedPages<InternActivity>
              >,
              AsyncValue<MergedPages<InternActivity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
