// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'region_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(regionDetails)
final regionDetailsProvider = RegionDetailsFamily._();

final class RegionDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<RegionDetails>,
          RegionDetails,
          FutureOr<RegionDetails>
        >
    with $FutureModifier<RegionDetails>, $FutureProvider<RegionDetails> {
  RegionDetailsProvider._({
    required RegionDetailsFamily super.from,
    required RegionKind super.argument,
  }) : super(
         retry: noRetry,
         name: r'regionDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$regionDetailsHash();

  @override
  String toString() {
    return r'regionDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RegionDetails> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RegionDetails> create(Ref ref) {
    final argument = this.argument as RegionKind;
    return regionDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RegionDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$regionDetailsHash() => r'f5c653790d279ecead834574cc337365980f5798';

final class RegionDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RegionDetails>, RegionKind> {
  RegionDetailsFamily._()
    : super(
        retry: noRetry,
        name: r'regionDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RegionDetailsProvider call(RegionKind kind) =>
      RegionDetailsProvider._(argument: kind, from: this);

  @override
  String toString() => r'regionDetailsProvider';
}

@ProviderFor(regionTop)
final regionTopProvider = RegionTopFamily._();

final class RegionTopProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RegionTop>>,
          List<RegionTop>,
          FutureOr<List<RegionTop>>
        >
    with $FutureModifier<List<RegionTop>>, $FutureProvider<List<RegionTop>> {
  RegionTopProvider._({
    required RegionTopFamily super.from,
    required RegionKind super.argument,
  }) : super(
         retry: noRetry,
         name: r'regionTopProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$regionTopHash();

  @override
  String toString() {
    return r'regionTopProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<RegionTop>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RegionTop>> create(Ref ref) {
    final argument = this.argument as RegionKind;
    return regionTop(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RegionTopProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$regionTopHash() => r'1c0ad9091d3644dc219a460181ff5e3cb2097d37';

final class RegionTopFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<RegionTop>>, RegionKind> {
  RegionTopFamily._()
    : super(
        retry: noRetry,
        name: r'regionTopProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RegionTopProvider call(RegionKind kind) =>
      RegionTopProvider._(argument: kind, from: this);

  @override
  String toString() => r'regionTopProvider';
}

@ProviderFor(regionLevels)
final regionLevelsProvider = RegionLevelsFamily._();

final class RegionLevelsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RegionLevel>>,
          List<RegionLevel>,
          FutureOr<List<RegionLevel>>
        >
    with
        $FutureModifier<List<RegionLevel>>,
        $FutureProvider<List<RegionLevel>> {
  RegionLevelsProvider._({
    required RegionLevelsFamily super.from,
    required RegionKind super.argument,
  }) : super(
         retry: noRetry,
         name: r'regionLevelsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$regionLevelsHash();

  @override
  String toString() {
    return r'regionLevelsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<RegionLevel>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RegionLevel>> create(Ref ref) {
    final argument = this.argument as RegionKind;
    return regionLevels(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RegionLevelsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$regionLevelsHash() => r'5473ab0dbf7ca8b6c01e94d9b0bc1db5ec5ab7e4';

final class RegionLevelsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<RegionLevel>>, RegionKind> {
  RegionLevelsFamily._()
    : super(
        retry: noRetry,
        name: r'regionLevelsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RegionLevelsProvider call(RegionKind kind) =>
      RegionLevelsProvider._(argument: kind, from: this);

  @override
  String toString() => r'regionLevelsProvider';
}

@ProviderFor(RegionStudents)
final regionStudentsProvider = RegionStudentsFamily._();

final class RegionStudentsProvider
    extends
        $AsyncNotifierProvider<RegionStudents, RegionListView<RegionStudent>> {
  RegionStudentsProvider._({
    required RegionStudentsFamily super.from,
    required RegionStudentQuery super.argument,
  }) : super(
         retry: noRetry,
         name: r'regionStudentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$regionStudentsHash();

  @override
  String toString() {
    return r'regionStudentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RegionStudents create() => RegionStudents();

  @override
  bool operator ==(Object other) {
    return other is RegionStudentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$regionStudentsHash() => r'488c2738f1c1ff444afbb2e9b66b9956c8ef47ac';

final class RegionStudentsFamily extends $Family
    with
        $ClassFamilyOverride<
          RegionStudents,
          AsyncValue<RegionListView<RegionStudent>>,
          RegionListView<RegionStudent>,
          FutureOr<RegionListView<RegionStudent>>,
          RegionStudentQuery
        > {
  RegionStudentsFamily._()
    : super(
        retry: noRetry,
        name: r'regionStudentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RegionStudentsProvider call(RegionStudentQuery query) =>
      RegionStudentsProvider._(argument: query, from: this);

  @override
  String toString() => r'regionStudentsProvider';
}

abstract class _$RegionStudents
    extends $AsyncNotifier<RegionListView<RegionStudent>> {
  late final _$args = ref.$arg as RegionStudentQuery;
  RegionStudentQuery get query => _$args;

  FutureOr<RegionListView<RegionStudent>> build(RegionStudentQuery query);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<RegionListView<RegionStudent>>,
              RegionListView<RegionStudent>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<RegionListView<RegionStudent>>,
                RegionListView<RegionStudent>
              >,
              AsyncValue<RegionListView<RegionStudent>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(RegionColleges)
final regionCollegesProvider = RegionCollegesFamily._();

final class RegionCollegesProvider
    extends
        $AsyncNotifierProvider<RegionColleges, RegionListView<RegionCollege>> {
  RegionCollegesProvider._({
    required RegionCollegesFamily super.from,
    required RegionCollegeQuery super.argument,
  }) : super(
         retry: noRetry,
         name: r'regionCollegesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$regionCollegesHash();

  @override
  String toString() {
    return r'regionCollegesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RegionColleges create() => RegionColleges();

  @override
  bool operator ==(Object other) {
    return other is RegionCollegesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$regionCollegesHash() => r'9eacf5edd8720e36256010dbd6712796e1a610e0';

final class RegionCollegesFamily extends $Family
    with
        $ClassFamilyOverride<
          RegionColleges,
          AsyncValue<RegionListView<RegionCollege>>,
          RegionListView<RegionCollege>,
          FutureOr<RegionListView<RegionCollege>>,
          RegionCollegeQuery
        > {
  RegionCollegesFamily._()
    : super(
        retry: noRetry,
        name: r'regionCollegesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RegionCollegesProvider call(RegionCollegeQuery query) =>
      RegionCollegesProvider._(argument: query, from: this);

  @override
  String toString() => r'regionCollegesProvider';
}

abstract class _$RegionColleges
    extends $AsyncNotifier<RegionListView<RegionCollege>> {
  late final _$args = ref.$arg as RegionCollegeQuery;
  RegionCollegeQuery get query => _$args;

  FutureOr<RegionListView<RegionCollege>> build(RegionCollegeQuery query);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<RegionListView<RegionCollege>>,
              RegionListView<RegionCollege>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<RegionListView<RegionCollege>>,
                RegionListView<RegionCollege>
              >,
              AsyncValue<RegionListView<RegionCollege>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
