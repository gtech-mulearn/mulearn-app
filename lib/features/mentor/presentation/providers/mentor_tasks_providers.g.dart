// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mentor_tasks_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MentorTasksController)
final mentorTasksControllerProvider = MentorTasksControllerFamily._();

final class MentorTasksControllerProvider
    extends $AsyncNotifierProvider<MentorTasksController, MentorTasksView> {
  MentorTasksControllerProvider._({
    required MentorTasksControllerFamily super.from,
    required MentorTaskFilter super.argument,
  }) : super(
         retry: noRetry,
         name: r'mentorTasksControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mentorTasksControllerHash();

  @override
  String toString() {
    return r'mentorTasksControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MentorTasksController create() => MentorTasksController();

  @override
  bool operator ==(Object other) {
    return other is MentorTasksControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mentorTasksControllerHash() =>
    r'ad54836f3501b772aca917885ed04f460c1d588a';

final class MentorTasksControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MentorTasksController,
          AsyncValue<MentorTasksView>,
          MentorTasksView,
          FutureOr<MentorTasksView>,
          MentorTaskFilter
        > {
  MentorTasksControllerFamily._()
    : super(
        retry: noRetry,
        name: r'mentorTasksControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MentorTasksControllerProvider call(MentorTaskFilter filter) =>
      MentorTasksControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'mentorTasksControllerProvider';
}

abstract class _$MentorTasksController extends $AsyncNotifier<MentorTasksView> {
  late final _$args = ref.$arg as MentorTaskFilter;
  MentorTaskFilter get filter => _$args;

  FutureOr<MentorTasksView> build(MentorTaskFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MentorTasksView>, MentorTasksView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MentorTasksView>, MentorTasksView>,
              AsyncValue<MentorTasksView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// For the hub. A mentor without tasks costs one request; the backend counts
/// one status at a time, so the others cost three.

@ProviderFor(mentorTaskCounts)
final mentorTaskCountsProvider = MentorTaskCountsProvider._();

/// For the hub. A mentor without tasks costs one request; the backend counts
/// one status at a time, so the others cost three.

final class MentorTaskCountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<MentorTaskCounts>,
          MentorTaskCounts,
          FutureOr<MentorTaskCounts>
        >
    with $FutureModifier<MentorTaskCounts>, $FutureProvider<MentorTaskCounts> {
  /// For the hub. A mentor without tasks costs one request; the backend counts
  /// one status at a time, so the others cost three.
  MentorTaskCountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'mentorTaskCountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mentorTaskCountsHash();

  @$internal
  @override
  $FutureProviderElement<MentorTaskCounts> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MentorTaskCounts> create(Ref ref) {
    return mentorTaskCounts(ref);
  }
}

String _$mentorTaskCountsHash() => r'32d13207522922245053888fa9541e9e6a1e3a72';

/// One of the mentor's tasks, fresh from the backend.

@ProviderFor(mentorTask)
final mentorTaskProvider = MentorTaskFamily._();

/// One of the mentor's tasks, fresh from the backend.

final class MentorTaskProvider
    extends
        $FunctionalProvider<
          AsyncValue<MentorTask>,
          MentorTask,
          FutureOr<MentorTask>
        >
    with $FutureModifier<MentorTask>, $FutureProvider<MentorTask> {
  /// One of the mentor's tasks, fresh from the backend.
  MentorTaskProvider._({
    required MentorTaskFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'mentorTaskProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mentorTaskHash();

  @override
  String toString() {
    return r'mentorTaskProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MentorTask> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<MentorTask> create(Ref ref) {
    final argument = this.argument as String;
    return mentorTask(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MentorTaskProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mentorTaskHash() => r'2cb8b5dea494b9c6978c98a3c8011fd8e99b993d';

/// One of the mentor's tasks, fresh from the backend.

final class MentorTaskFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MentorTask>, String> {
  MentorTaskFamily._()
    : super(
        retry: noRetry,
        name: r'mentorTaskProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One of the mentor's tasks, fresh from the backend.

  MentorTaskProvider call(String id) =>
      MentorTaskProvider._(argument: id, from: this);

  @override
  String toString() => r'mentorTaskProvider';
}

/// What a task's group, type, level and skills are picked from.

@ProviderFor(mentorTaskChoices)
final mentorTaskChoicesProvider = MentorTaskChoicesProvider._();

/// What a task's group, type, level and skills are picked from.

final class MentorTaskChoicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<MentorTaskChoices>,
          MentorTaskChoices,
          FutureOr<MentorTaskChoices>
        >
    with
        $FutureModifier<MentorTaskChoices>,
        $FutureProvider<MentorTaskChoices> {
  /// What a task's group, type, level and skills are picked from.
  MentorTaskChoicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'mentorTaskChoicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mentorTaskChoicesHash();

  @$internal
  @override
  $FutureProviderElement<MentorTaskChoices> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MentorTaskChoices> create(Ref ref) {
    return mentorTaskChoices(ref);
  }
}

String _$mentorTaskChoicesHash() => r'b0cd6601a4d8f3c1f890cb8eb8b48fa0ecb71329';

/// What the form needs to open: the choices, and the task when it edits one.
/// Both as they are now, because the fields are filled in only once.

@ProviderFor(mentorTaskForm)
final mentorTaskFormProvider = MentorTaskFormFamily._();

/// What the form needs to open: the choices, and the task when it edits one.
/// Both as they are now, because the fields are filled in only once.

final class MentorTaskFormProvider
    extends
        $FunctionalProvider<
          AsyncValue<({MentorTaskChoices choices, MentorTask? task})>,
          ({MentorTaskChoices choices, MentorTask? task}),
          FutureOr<({MentorTaskChoices choices, MentorTask? task})>
        >
    with
        $FutureModifier<({MentorTaskChoices choices, MentorTask? task})>,
        $FutureProvider<({MentorTaskChoices choices, MentorTask? task})> {
  /// What the form needs to open: the choices, and the task when it edits one.
  /// Both as they are now, because the fields are filled in only once.
  MentorTaskFormProvider._({
    required MentorTaskFormFamily super.from,
    required String? super.argument,
  }) : super(
         retry: noRetry,
         name: r'mentorTaskFormProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mentorTaskFormHash();

  @override
  String toString() {
    return r'mentorTaskFormProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<({MentorTaskChoices choices, MentorTask? task})>
  $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<({MentorTaskChoices choices, MentorTask? task})> create(Ref ref) {
    final argument = this.argument as String?;
    return mentorTaskForm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MentorTaskFormProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mentorTaskFormHash() => r'65a465ce6bca97a6dd06cd3f4cd0b15800e01055';

/// What the form needs to open: the choices, and the task when it edits one.
/// Both as they are now, because the fields are filled in only once.

final class MentorTaskFormFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<({MentorTaskChoices choices, MentorTask? task})>,
          String?
        > {
  MentorTaskFormFamily._()
    : super(
        retry: noRetry,
        name: r'mentorTaskFormProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// What the form needs to open: the choices, and the task when it edits one.
  /// Both as they are now, because the fields are filled in only once.

  MentorTaskFormProvider call(String? id) =>
      MentorTaskFormProvider._(argument: id, from: this);

  @override
  String toString() => r'mentorTaskFormProvider';
}

/// Proposing, changing and deleting a task. Each reloads the lists and the
/// hub's counts, even if the screen closed meanwhile (keep-alive), and
/// returns the backend's message. Errors are thrown to the caller, which
/// shows them.

@ProviderFor(MentorTaskActions)
final mentorTaskActionsProvider = MentorTaskActionsProvider._();

/// Proposing, changing and deleting a task. Each reloads the lists and the
/// hub's counts, even if the screen closed meanwhile (keep-alive), and
/// returns the backend's message. Errors are thrown to the caller, which
/// shows them.
final class MentorTaskActionsProvider
    extends $NotifierProvider<MentorTaskActions, void> {
  /// Proposing, changing and deleting a task. Each reloads the lists and the
  /// hub's counts, even if the screen closed meanwhile (keep-alive), and
  /// returns the backend's message. Errors are thrown to the caller, which
  /// shows them.
  MentorTaskActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mentorTaskActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mentorTaskActionsHash();

  @$internal
  @override
  MentorTaskActions create() => MentorTaskActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$mentorTaskActionsHash() => r'a3dc87f64a21c7a8e02851e04c078623491bd064';

/// Proposing, changing and deleting a task. Each reloads the lists and the
/// hub's counts, even if the screen closed meanwhile (keep-alive), and
/// returns the backend's message. Errors are thrown to the caller, which
/// shows them.

abstract class _$MentorTaskActions extends $Notifier<void> {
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
