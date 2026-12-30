// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the intern asked for, page by page, the latest request first.

@ProviderFor(InternLeavesController)
final internLeavesControllerProvider = InternLeavesControllerProvider._();

/// What the intern asked for, page by page, the latest request first.
final class InternLeavesControllerProvider
    extends
        $AsyncNotifierProvider<InternLeavesController, PagedRows<InternLeave>> {
  /// What the intern asked for, page by page, the latest request first.
  InternLeavesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'internLeavesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$internLeavesControllerHash();

  @$internal
  @override
  InternLeavesController create() => InternLeavesController();
}

String _$internLeavesControllerHash() =>
    r'9f269993a171ff89fb0f25f374c2c7769b692a86';

/// What the intern asked for, page by page, the latest request first.

abstract class _$InternLeavesController
    extends $AsyncNotifier<PagedRows<InternLeave>> {
  FutureOr<PagedRows<InternLeave>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<PagedRows<InternLeave>>, PagedRows<InternLeave>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedRows<InternLeave>>,
                PagedRows<InternLeave>
              >,
              AsyncValue<PagedRows<InternLeave>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// One request, fresh from the backend.

@ProviderFor(internLeave)
final internLeaveProvider = InternLeaveFamily._();

/// One request, fresh from the backend.

final class InternLeaveProvider
    extends
        $FunctionalProvider<
          AsyncValue<InternLeave>,
          InternLeave,
          FutureOr<InternLeave>
        >
    with $FutureModifier<InternLeave>, $FutureProvider<InternLeave> {
  /// One request, fresh from the backend.
  InternLeaveProvider._({
    required InternLeaveFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'internLeaveProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$internLeaveHash();

  @override
  String toString() {
    return r'internLeaveProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<InternLeave> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InternLeave> create(Ref ref) {
    final argument = this.argument as String;
    return internLeave(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is InternLeaveProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$internLeaveHash() => r'd8271282239e367df452becbf7892fc7bc3b8fd8';

/// One request, fresh from the backend.

final class InternLeaveFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<InternLeave>, String> {
  InternLeaveFamily._()
    : super(
        retry: noRetry,
        name: r'internLeaveProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One request, fresh from the backend.

  InternLeaveProvider call(String id) =>
      InternLeaveProvider._(argument: id, from: this);

  @override
  String toString() => r'internLeaveProvider';
}

/// How many days of each type were approved so far.

@ProviderFor(leaveDaysApproved)
final leaveDaysApprovedProvider = LeaveDaysApprovedProvider._();

/// How many days of each type were approved so far.

final class LeaveDaysApprovedProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<LeaveType, int>>,
          Map<LeaveType, int>,
          FutureOr<Map<LeaveType, int>>
        >
    with
        $FutureModifier<Map<LeaveType, int>>,
        $FutureProvider<Map<LeaveType, int>> {
  /// How many days of each type were approved so far.
  LeaveDaysApprovedProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'leaveDaysApprovedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leaveDaysApprovedHash();

  @$internal
  @override
  $FutureProviderElement<Map<LeaveType, int>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<LeaveType, int>> create(Ref ref) {
    return leaveDaysApproved(ref);
  }
}

String _$leaveDaysApprovedHash() => r'204e3d9bd34b40f098d9fad1ed08df738e4df624';

/// The approved leave: days without a timesheet.

@ProviderFor(approvedLeave)
final approvedLeaveProvider = ApprovedLeaveProvider._();

/// The approved leave: days without a timesheet.

final class ApprovedLeaveProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<InternLeave>>,
          List<InternLeave>,
          FutureOr<List<InternLeave>>
        >
    with
        $FutureModifier<List<InternLeave>>,
        $FutureProvider<List<InternLeave>> {
  /// The approved leave: days without a timesheet.
  ApprovedLeaveProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'approvedLeaveProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$approvedLeaveHash();

  @$internal
  @override
  $FutureProviderElement<List<InternLeave>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<InternLeave>> create(Ref ref) {
    return approvedLeave(ref);
  }
}

String _$approvedLeaveHash() => r'dd83f3dd56d8f535879a5ff03f413f0c87a0ba11';

/// Asks for leave and takes requests back. What shows them loads again
/// afterwards, even if the screen closed meanwhile (keep-alive), and also
/// after a failure: the backend can have done it before its answer got lost.
/// Errors are thrown to the caller, which shows them.

@ProviderFor(LeaveActions)
final leaveActionsProvider = LeaveActionsProvider._();

/// Asks for leave and takes requests back. What shows them loads again
/// afterwards, even if the screen closed meanwhile (keep-alive), and also
/// after a failure: the backend can have done it before its answer got lost.
/// Errors are thrown to the caller, which shows them.
final class LeaveActionsProvider extends $NotifierProvider<LeaveActions, void> {
  /// Asks for leave and takes requests back. What shows them loads again
  /// afterwards, even if the screen closed meanwhile (keep-alive), and also
  /// after a failure: the backend can have done it before its answer got lost.
  /// Errors are thrown to the caller, which shows them.
  LeaveActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leaveActionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leaveActionsHash();

  @$internal
  @override
  LeaveActions create() => LeaveActions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$leaveActionsHash() => r'256d182834f3f3ef70334db49d864fa1277af1d1';

/// Asks for leave and takes requests back. What shows them loads again
/// afterwards, even if the screen closed meanwhile (keep-alive), and also
/// after a failure: the backend can have done it before its answer got lost.
/// Errors are thrown to the caller, which shows them.

abstract class _$LeaveActions extends $Notifier<void> {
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
