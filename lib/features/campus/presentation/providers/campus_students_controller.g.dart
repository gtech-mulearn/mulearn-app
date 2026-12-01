// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus_students_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CampusStudentsController)
final campusStudentsControllerProvider = CampusStudentsControllerFamily._();

final class CampusStudentsControllerProvider
    extends $AsyncNotifierProvider<CampusStudentsController, StudentsView> {
  CampusStudentsControllerProvider._({
    required CampusStudentsControllerFamily super.from,
    required StudentFilter super.argument,
  }) : super(
         retry: noRetry,
         name: r'campusStudentsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$campusStudentsControllerHash();

  @override
  String toString() {
    return r'campusStudentsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CampusStudentsController create() => CampusStudentsController();

  @override
  bool operator ==(Object other) {
    return other is CampusStudentsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$campusStudentsControllerHash() =>
    r'0d7bd879a6212eb6d1c755ee52c4fbf548cd7e23';

final class CampusStudentsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CampusStudentsController,
          AsyncValue<StudentsView>,
          StudentsView,
          FutureOr<StudentsView>,
          StudentFilter
        > {
  CampusStudentsControllerFamily._()
    : super(
        retry: noRetry,
        name: r'campusStudentsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CampusStudentsControllerProvider call(StudentFilter filter) =>
      CampusStudentsControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'campusStudentsControllerProvider';
}

abstract class _$CampusStudentsController extends $AsyncNotifier<StudentsView> {
  late final _$args = ref.$arg as StudentFilter;
  StudentFilter get filter => _$args;

  FutureOr<StudentsView> build(StudentFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<StudentsView>, StudentsView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<StudentsView>, StudentsView>,
              AsyncValue<StudentsView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// One student by muID, fresh from the campus leaderboard (its search
/// matches muIDs): fills a student page opened from a link, and reloads
/// after a change. Null when no student at the campus has that muID.

@ProviderFor(campusStudentLookup)
final campusStudentLookupProvider = CampusStudentLookupFamily._();

/// One student by muID, fresh from the campus leaderboard (its search
/// matches muIDs): fills a student page opened from a link, and reloads
/// after a change. Null when no student at the campus has that muID.

final class CampusStudentLookupProvider
    extends
        $FunctionalProvider<
          AsyncValue<CampusStudent?>,
          CampusStudent?,
          FutureOr<CampusStudent?>
        >
    with $FutureModifier<CampusStudent?>, $FutureProvider<CampusStudent?> {
  /// One student by muID, fresh from the campus leaderboard (its search
  /// matches muIDs): fills a student page opened from a link, and reloads
  /// after a change. Null when no student at the campus has that muID.
  CampusStudentLookupProvider._({
    required CampusStudentLookupFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'campusStudentLookupProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$campusStudentLookupHash();

  @override
  String toString() {
    return r'campusStudentLookupProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CampusStudent?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CampusStudent?> create(Ref ref) {
    final argument = this.argument as String;
    return campusStudentLookup(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CampusStudentLookupProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$campusStudentLookupHash() =>
    r'287923b3f59052f5641e5eace961ce8f1e25b92a';

/// One student by muID, fresh from the campus leaderboard (its search
/// matches muIDs): fills a student page opened from a link, and reloads
/// after a change. Null when no student at the campus has that muID.

final class CampusStudentLookupFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CampusStudent?>, String> {
  CampusStudentLookupFamily._()
    : super(
        retry: noRetry,
        name: r'campusStudentLookupProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One student by muID, fresh from the campus leaderboard (its search
  /// matches muIDs): fills a student page opened from a link, and reloads
  /// after a change. Null when no student at the campus has that muID.

  CampusStudentLookupProvider call(String muid) =>
      CampusStudentLookupProvider._(argument: muid, from: this);

  @override
  String toString() => r'campusStudentLookupProvider';
}

/// The Campus Lead's and Lead Enabler's changes to a student. Each reloads
/// the student and the lists they appear in, after a refusal too.

@ProviderFor(CampusStudentActions)
final campusStudentActionsProvider = CampusStudentActionsProvider._();

/// The Campus Lead's and Lead Enabler's changes to a student. Each reloads
/// the student and the lists they appear in, after a refusal too.
final class CampusStudentActionsProvider
    extends $NotifierProvider<CampusStudentActions, void> {
  /// The Campus Lead's and Lead Enabler's changes to a student. Each reloads
  /// the student and the lists they appear in, after a refusal too.
  CampusStudentActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'campusStudentActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$campusStudentActionsHash();

  @$internal
  @override
  CampusStudentActions create() => CampusStudentActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$campusStudentActionsHash() =>
    r'b39856733f92a2ecc33a040e0eb9baff2d912006';

/// The Campus Lead's and Lead Enabler's changes to a student. Each reloads
/// the student and the lists they appear in, after a refusal too.

abstract class _$CampusStudentActions extends $Notifier<void> {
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

/// A student's karma entries, page by page.

@ProviderFor(StudentActivityController)
final studentActivityControllerProvider = StudentActivityControllerFamily._();

/// A student's karma entries, page by page.
final class StudentActivityControllerProvider
    extends
        $AsyncNotifierProvider<
          StudentActivityController,
          PagedState<StudentActivity>
        > {
  /// A student's karma entries, page by page.
  StudentActivityControllerProvider._({
    required StudentActivityControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'studentActivityControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$studentActivityControllerHash();

  @override
  String toString() {
    return r'studentActivityControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  StudentActivityController create() => StudentActivityController();

  @override
  bool operator ==(Object other) {
    return other is StudentActivityControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$studentActivityControllerHash() =>
    r'f2b2c8d6e4cf11180f97bbd3b10a75a000aa3a39';

/// A student's karma entries, page by page.

final class StudentActivityControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          StudentActivityController,
          AsyncValue<PagedState<StudentActivity>>,
          PagedState<StudentActivity>,
          FutureOr<PagedState<StudentActivity>>,
          String
        > {
  StudentActivityControllerFamily._()
    : super(
        retry: noRetry,
        name: r'studentActivityControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A student's karma entries, page by page.

  StudentActivityControllerProvider call(String muid) =>
      StudentActivityControllerProvider._(argument: muid, from: this);

  @override
  String toString() => r'studentActivityControllerProvider';
}

/// A student's karma entries, page by page.

abstract class _$StudentActivityController
    extends $AsyncNotifier<PagedState<StudentActivity>> {
  late final _$args = ref.$arg as String;
  String get muid => _$args;

  FutureOr<PagedState<StudentActivity>> build(String muid);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedState<StudentActivity>>,
              PagedState<StudentActivity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<StudentActivity>>,
                PagedState<StudentActivity>
              >,
              AsyncValue<PagedState<StudentActivity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
