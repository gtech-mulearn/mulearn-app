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
    r'640887d5d41d8151830fbd200da0e89fd724978d';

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
