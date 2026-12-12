// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_tasks_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminTasksController)
final adminTasksControllerProvider = AdminTasksControllerFamily._();

final class AdminTasksControllerProvider
    extends $AsyncNotifierProvider<AdminTasksController, AdminTasksView> {
  AdminTasksControllerProvider._({
    required AdminTasksControllerFamily super.from,
    required AdminTaskFilter super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminTasksControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminTasksControllerHash();

  @override
  String toString() {
    return r'adminTasksControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AdminTasksController create() => AdminTasksController();

  @override
  bool operator ==(Object other) {
    return other is AdminTasksControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminTasksControllerHash() =>
    r'46947c12edb1804079b675d429b532c2675eb275';

final class AdminTasksControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AdminTasksController,
          AsyncValue<AdminTasksView>,
          AdminTasksView,
          FutureOr<AdminTasksView>,
          AdminTaskFilter
        > {
  AdminTasksControllerFamily._()
    : super(
        retry: noRetry,
        name: r'adminTasksControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminTasksControllerProvider call(AdminTaskFilter filter) =>
      AdminTasksControllerProvider._(argument: filter, from: this);

  @override
  String toString() => r'adminTasksControllerProvider';
}

abstract class _$AdminTasksController extends $AsyncNotifier<AdminTasksView> {
  late final _$args = ref.$arg as AdminTaskFilter;
  AdminTaskFilter get filter => _$args;

  FutureOr<AdminTasksView> build(AdminTaskFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AdminTasksView>, AdminTasksView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AdminTasksView>, AdminTasksView>,
              AsyncValue<AdminTasksView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// One task, fresh from the backend.

@ProviderFor(adminTask)
final adminTaskProvider = AdminTaskFamily._();

/// One task, fresh from the backend.

final class AdminTaskProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdminTask>,
          AdminTask,
          FutureOr<AdminTask>
        >
    with $FutureModifier<AdminTask>, $FutureProvider<AdminTask> {
  /// One task, fresh from the backend.
  AdminTaskProvider._({
    required AdminTaskFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'adminTaskProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminTaskHash();

  @override
  String toString() {
    return r'adminTaskProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdminTask> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AdminTask> create(Ref ref) {
    final argument = this.argument as String;
    return adminTask(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminTaskProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminTaskHash() => r'6a2930b96d497cc6810348bf16512c6d2bd68bff';

/// One task, fresh from the backend.

final class AdminTaskFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdminTask>, String> {
  AdminTaskFamily._()
    : super(
        retry: noRetry,
        name: r'adminTaskProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One task, fresh from the backend.

  AdminTaskProvider call(String id) =>
      AdminTaskProvider._(argument: id, from: this);

  @override
  String toString() => r'adminTaskProvider';
}

/// The interest groups, types and levels a task picks from. Kept for a
/// little while, so going from task to task doesn't fetch them each time.

@ProviderFor(adminTaskChoices)
final adminTaskChoicesProvider = AdminTaskChoicesProvider._();

/// The interest groups, types and levels a task picks from. Kept for a
/// little while, so going from task to task doesn't fetch them each time.

final class AdminTaskChoicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<TaskChoices>,
          TaskChoices,
          FutureOr<TaskChoices>
        >
    with $FutureModifier<TaskChoices>, $FutureProvider<TaskChoices> {
  /// The interest groups, types and levels a task picks from. Kept for a
  /// little while, so going from task to task doesn't fetch them each time.
  AdminTaskChoicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'adminTaskChoicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminTaskChoicesHash();

  @$internal
  @override
  $FutureProviderElement<TaskChoices> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TaskChoices> create(Ref ref) {
    return adminTaskChoices(ref);
  }
}

String _$adminTaskChoicesHash() => r'6ea02116df8b85a07db7fdecc24104de10087f03';

/// Saving and activating. Each reloads the task's page and the list
/// afterwards, after a refusal too: the usual cause is that someone else
/// changed it first.

@ProviderFor(AdminTaskActions)
final adminTaskActionsProvider = AdminTaskActionsProvider._();

/// Saving and activating. Each reloads the task's page and the list
/// afterwards, after a refusal too: the usual cause is that someone else
/// changed it first.
final class AdminTaskActionsProvider
    extends $NotifierProvider<AdminTaskActions, void> {
  /// Saving and activating. Each reloads the task's page and the list
  /// afterwards, after a refusal too: the usual cause is that someone else
  /// changed it first.
  AdminTaskActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminTaskActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminTaskActionsHash();

  @$internal
  @override
  AdminTaskActions create() => AdminTaskActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$adminTaskActionsHash() => r'15e2bc8a52c43cdc1fa7dcd266195de07fe23334';

/// Saving and activating. Each reloads the task's page and the list
/// afterwards, after a refusal too: the usual cause is that someone else
/// changed it first.

abstract class _$AdminTaskActions extends $Notifier<void> {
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
