// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approvals_count.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How many requests wait in one of the inbox's lists. It asks for a page
/// of one row and reads the backend's `pagination.count` (the total that
/// matches the filter), so counting never downloads a queue.

@ProviderFor(approvalListCount)
final approvalListCountProvider = ApprovalListCountFamily._();

/// How many requests wait in one of the inbox's lists. It asks for a page
/// of one row and reads the backend's `pagination.count` (the total that
/// matches the filter), so counting never downloads a queue.

final class ApprovalListCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// How many requests wait in one of the inbox's lists. It asks for a page
  /// of one row and reads the backend's `pagination.count` (the total that
  /// matches the filter), so counting never downloads a queue.
  ApprovalListCountProvider._({
    required ApprovalListCountFamily super.from,
    required ApprovalList super.argument,
  }) : super(
         retry: noRetry,
         name: r'approvalListCountProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$approvalListCountHash();

  @override
  String toString() {
    return r'approvalListCountProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as ApprovalList;
    return approvalListCount(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ApprovalListCountProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$approvalListCountHash() => r'53e4da46b9bf3bf8111a8bdaaf24b46abdd3774a';

/// How many requests wait in one of the inbox's lists. It asks for a page
/// of one row and reads the backend's `pagination.count` (the total that
/// matches the filter), so counting never downloads a queue.

final class ApprovalListCountFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, ApprovalList> {
  ApprovalListCountFamily._()
    : super(
        retry: noRetry,
        name: r'approvalListCountProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// How many requests wait in one of the inbox's lists. It asks for a page
  /// of one row and reads the backend's `pagination.count` (the total that
  /// matches the filter), so counting never downloads a queue.

  ApprovalListCountProvider call(ApprovalList list) =>
      ApprovalListCountProvider._(argument: list, from: this);

  @override
  String toString() => r'approvalListCountProvider';
}

/// How many requests wait behind one of the inbox's filter chips: the sum
/// of its lists. Fails if any of them can't be counted.

@ProviderFor(approvalQueueCount)
final approvalQueueCountProvider = ApprovalQueueCountFamily._();

/// How many requests wait behind one of the inbox's filter chips: the sum
/// of its lists. Fails if any of them can't be counted.

final class ApprovalQueueCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// How many requests wait behind one of the inbox's filter chips: the sum
  /// of its lists. Fails if any of them can't be counted.
  ApprovalQueueCountProvider._({
    required ApprovalQueueCountFamily super.from,
    required ApprovalQueue super.argument,
  }) : super(
         retry: noRetry,
         name: r'approvalQueueCountProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$approvalQueueCountHash();

  @override
  String toString() {
    return r'approvalQueueCountProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as ApprovalQueue;
    return approvalQueueCount(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ApprovalQueueCountProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$approvalQueueCountHash() =>
    r'f3627efa2b9f645aae42ada0a03d21d889d647ba';

/// How many requests wait behind one of the inbox's filter chips: the sum
/// of its lists. Fails if any of them can't be counted.

final class ApprovalQueueCountFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, ApprovalQueue> {
  ApprovalQueueCountFamily._()
    : super(
        retry: noRetry,
        name: r'approvalQueueCountProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// How many requests wait behind one of the inbox's filter chips: the sum
  /// of its lists. Fails if any of them can't be counted.

  ApprovalQueueCountProvider call(ApprovalQueue queue) =>
      ApprovalQueueCountProvider._(argument: queue, from: this);

  @override
  String toString() => r'approvalQueueCountProvider';
}

/// How many requests wait in the Admin workspace's Approvals inbox, for the
/// count on the Admin home's Approvals row and Home's Admin card: the five
/// queues' counts added up (ten one-row requests: one per role, two for
/// mentors, one each for the rest). Null for a user who can't use
/// Approvals; an error if any queue can't be counted, rather than a total
/// that leaves one out. Shared in core because the Admin home and the
/// Approvals inbox are separate features.
///
/// It is built on [approvalListCountProvider], so it follows every list's
/// count: after a decision the inbox invalidates that list's count, and
/// this total is recomputed from it with one request. Refreshed or
/// invalidated itself (the Admin home's pull-to-refresh), it counts every
/// list again rather than adding up the counts it holds.

@ProviderFor(approvalsWaiting)
final approvalsWaitingProvider = ApprovalsWaitingProvider._();

/// How many requests wait in the Admin workspace's Approvals inbox, for the
/// count on the Admin home's Approvals row and Home's Admin card: the five
/// queues' counts added up (ten one-row requests: one per role, two for
/// mentors, one each for the rest). Null for a user who can't use
/// Approvals; an error if any queue can't be counted, rather than a total
/// that leaves one out. Shared in core because the Admin home and the
/// Approvals inbox are separate features.
///
/// It is built on [approvalListCountProvider], so it follows every list's
/// count: after a decision the inbox invalidates that list's count, and
/// this total is recomputed from it with one request. Refreshed or
/// invalidated itself (the Admin home's pull-to-refresh), it counts every
/// list again rather than adding up the counts it holds.

final class ApprovalsWaitingProvider
    extends $FunctionalProvider<AsyncValue<int?>, int?, FutureOr<int?>>
    with $FutureModifier<int?>, $FutureProvider<int?> {
  /// How many requests wait in the Admin workspace's Approvals inbox, for the
  /// count on the Admin home's Approvals row and Home's Admin card: the five
  /// queues' counts added up (ten one-row requests: one per role, two for
  /// mentors, one each for the rest). Null for a user who can't use
  /// Approvals; an error if any queue can't be counted, rather than a total
  /// that leaves one out. Shared in core because the Admin home and the
  /// Approvals inbox are separate features.
  ///
  /// It is built on [approvalListCountProvider], so it follows every list's
  /// count: after a decision the inbox invalidates that list's count, and
  /// this total is recomputed from it with one request. Refreshed or
  /// invalidated itself (the Admin home's pull-to-refresh), it counts every
  /// list again rather than adding up the counts it holds.
  ApprovalsWaitingProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'approvalsWaitingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$approvalsWaitingHash();

  @$internal
  @override
  $FutureProviderElement<int?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int?> create(Ref ref) {
    return approvalsWaiting(ref);
  }
}

String _$approvalsWaitingHash() => r'1a5aa963d44399fb04f164233e7ae612fa378b80';
