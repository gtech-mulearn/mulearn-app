// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'intern_tasks_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The intern's tasks a filter lets through, page by page.

@ProviderFor(InternTasksController)
final internTasksControllerProvider = InternTasksControllerFamily._();

/// The intern's tasks a filter lets through, page by page.
final class InternTasksControllerProvider
    extends
        $AsyncNotifierProvider<InternTasksController, PagedRows<InternTask>> {
  /// The intern's tasks a filter lets through, page by page.
  InternTasksControllerProvider._({
    required InternTasksControllerFamily super.from,
    required InternTaskFilter super.argument,
  }) : super(
         retry: noRetry,
         name: r'internTasksControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internTasksControllerHash();

  @override
  String toString() {
    return r'internTasksControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InternTasksController create() => InternTasksController();

  @override
  bool operator ==(Object other) {
    return other is InternTasksControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internTasksControllerHash() =>
    r'c1e15687d7b711171c3c28ec91fbad021c1e14bf';

/// The intern's tasks a filter lets through, page by page.

final class InternTasksControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          InternTasksController,
          AsyncValue<PagedRows<InternTask>>,
          PagedRows<InternTask>,
          FutureOr<PagedRows<InternTask>>,
          InternTaskFilter
        > {
  InternTasksControllerFamily._()
    : super(
        retry: noRetry,
        name: r'internTasksControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The intern's tasks a filter lets through, page by page.

  InternTasksControllerProvider call(InternTaskFilter filter) =>
      InternTasksControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'internTasksControllerProvider';
}

/// The intern's tasks a filter lets through, page by page.

abstract class _$InternTasksController
    extends $AsyncNotifier<PagedRows<InternTask>> {
  late final _$args = ref.$arg as InternTaskFilter;
  InternTaskFilter get filter => _$args;

  FutureOr<PagedRows<InternTask>> build(InternTaskFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<PagedRows<InternTask>>, PagedRows<InternTask>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedRows<InternTask>>,
                PagedRows<InternTask>
              >,
              AsyncValue<PagedRows<InternTask>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// One of the intern's tasks, fresh from the backend, and what the intern
/// does with it. Each change reloads the lists, even if the screen closed
/// meanwhile (keep-alive). Errors are thrown to the caller, which shows
/// them.

@ProviderFor(InternTaskController)
final internTaskControllerProvider = InternTaskControllerFamily._();

/// One of the intern's tasks, fresh from the backend, and what the intern
/// does with it. Each change reloads the lists, even if the screen closed
/// meanwhile (keep-alive). Errors are thrown to the caller, which shows
/// them.
final class InternTaskControllerProvider
    extends $AsyncNotifierProvider<InternTaskController, InternTask> {
  /// One of the intern's tasks, fresh from the backend, and what the intern
  /// does with it. Each change reloads the lists, even if the screen closed
  /// meanwhile (keep-alive). Errors are thrown to the caller, which shows
  /// them.
  InternTaskControllerProvider._({
    required InternTaskControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'internTaskControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internTaskControllerHash();

  @override
  String toString() {
    return r'internTaskControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InternTaskController create() => InternTaskController();

  @override
  bool operator ==(Object other) {
    return other is InternTaskControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internTaskControllerHash() =>
    r'7b87c65395fc3753ef81ae26e5c7ade6d1ea9199';

/// One of the intern's tasks, fresh from the backend, and what the intern
/// does with it. Each change reloads the lists, even if the screen closed
/// meanwhile (keep-alive). Errors are thrown to the caller, which shows
/// them.

final class InternTaskControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          InternTaskController,
          AsyncValue<InternTask>,
          InternTask,
          FutureOr<InternTask>,
          String
        > {
  InternTaskControllerFamily._()
    : super(
        retry: noRetry,
        name: r'internTaskControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One of the intern's tasks, fresh from the backend, and what the intern
  /// does with it. Each change reloads the lists, even if the screen closed
  /// meanwhile (keep-alive). Errors are thrown to the caller, which shows
  /// them.

  InternTaskControllerProvider call(String id) =>
      InternTaskControllerProvider._(argument: id, from: this);

  @override
  String toString() => r'internTaskControllerProvider';
}

/// One of the intern's tasks, fresh from the backend, and what the intern
/// does with it. Each change reloads the lists, even if the screen closed
/// meanwhile (keep-alive). Errors are thrown to the caller, which shows
/// them.

abstract class _$InternTaskController extends $AsyncNotifier<InternTask> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  FutureOr<InternTask> build(String id);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<InternTask>, InternTask>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<InternTask>, InternTask>,
              AsyncValue<InternTask>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// The task for its submit form: as it is now, not as the page below last
/// saw it, because the fields are filled in only once.

@ProviderFor(internTaskForm)
final internTaskFormProvider = InternTaskFormFamily._();

/// The task for its submit form: as it is now, not as the page below last
/// saw it, because the fields are filled in only once.

final class InternTaskFormProvider
    extends
        $FunctionalProvider<
          AsyncValue<InternTask>,
          InternTask,
          FutureOr<InternTask>
        >
    with $FutureModifier<InternTask>, $FutureProvider<InternTask> {
  /// The task for its submit form: as it is now, not as the page below last
  /// saw it, because the fields are filled in only once.
  InternTaskFormProvider._({
    required InternTaskFormFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'internTaskFormProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internTaskFormHash();

  @override
  String toString() {
    return r'internTaskFormProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<InternTask> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<InternTask> create(Ref ref) {
    final argument = this.argument as String;
    return internTaskForm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is InternTaskFormProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internTaskFormHash() => r'7db206f085b72a9b644704f4598686055eb6e431';

/// The task for its submit form: as it is now, not as the page below last
/// saw it, because the fields are filled in only once.

final class InternTaskFormFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<InternTask>, String> {
  InternTaskFormFamily._()
    : super(
        retry: noRetry,
        name: r'internTaskFormProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The task for its submit form: as it is now, not as the page below last
  /// saw it, because the fields are filled in only once.

  InternTaskFormProvider call(String id) =>
      InternTaskFormProvider._(argument: id, from: this);

  @override
  String toString() => r'internTaskFormProvider';
}
