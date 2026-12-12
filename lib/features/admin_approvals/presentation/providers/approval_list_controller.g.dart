// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.

@ProviderFor(ApprovalListController)
final approvalListControllerProvider = ApprovalListControllerFamily._();

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.
final class ApprovalListControllerProvider
    extends $AsyncNotifierProvider<ApprovalListController, ApprovalListView> {
  /// One of the inbox's lists, page by page. A decision takes its row out
  /// where it is, so an Admin working down the list keeps their place; a
  /// refusal (usually someone else decided first) reloads the list.
  ApprovalListControllerProvider._({
    required ApprovalListControllerFamily super.from,
    required ApprovalList super.argument,
  }) : super(
         retry: noRetry,
         name: r'approvalListControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$approvalListControllerHash();

  @override
  String toString() {
    return r'approvalListControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ApprovalListController create() => ApprovalListController();

  @override
  bool operator ==(Object other) {
    return other is ApprovalListControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$approvalListControllerHash() =>
    r'51323c5133e5279de3d96f29b296c4a8286b5605';

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.

final class ApprovalListControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ApprovalListController,
          AsyncValue<ApprovalListView>,
          ApprovalListView,
          FutureOr<ApprovalListView>,
          ApprovalList
        > {
  ApprovalListControllerFamily._()
    : super(
        retry: noRetry,
        name: r'approvalListControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One of the inbox's lists, page by page. A decision takes its row out
  /// where it is, so an Admin working down the list keeps their place; a
  /// refusal (usually someone else decided first) reloads the list.

  ApprovalListControllerProvider call(ApprovalList list) =>
      ApprovalListControllerProvider._(argument: list, from: this);

  @override
  String toString() => r'approvalListControllerProvider';
}

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.

abstract class _$ApprovalListController
    extends $AsyncNotifier<ApprovalListView> {
  late final _$args = ref.$arg as ApprovalList;
  ApprovalList get list => _$args;

  FutureOr<ApprovalListView> build(ApprovalList list);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ApprovalListView>, ApprovalListView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ApprovalListView>, ApprovalListView>,
              AsyncValue<ApprovalListView>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
