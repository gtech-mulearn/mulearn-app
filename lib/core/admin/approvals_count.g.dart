// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approvals_count.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How many requests wait in the Admin workspace's Approvals inbox, for the
/// count on the Admin home's Approvals row. Null when unknown: not loaded,
/// failed, or the user can't use Approvals. Shared in core because the Admin
/// home and the Approvals inbox are separate features; the inbox invalidates
/// it after every decision.

@ProviderFor(approvalsWaiting)
final approvalsWaitingProvider = ApprovalsWaitingProvider._();

/// How many requests wait in the Admin workspace's Approvals inbox, for the
/// count on the Admin home's Approvals row. Null when unknown: not loaded,
/// failed, or the user can't use Approvals. Shared in core because the Admin
/// home and the Approvals inbox are separate features; the inbox invalidates
/// it after every decision.

final class ApprovalsWaitingProvider
    extends $FunctionalProvider<AsyncValue<int?>, int?, FutureOr<int?>>
    with $FutureModifier<int?>, $FutureProvider<int?> {
  /// How many requests wait in the Admin workspace's Approvals inbox, for the
  /// count on the Admin home's Approvals row. Null when unknown: not loaded,
  /// failed, or the user can't use Approvals. Shared in core because the Admin
  /// home and the Approvals inbox are separate features; the inbox invalidates
  /// it after every decision.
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

String _$approvalsWaitingHash() => r'8b0c1eab4abd3f2ed9183e19df7f5427932ceeb0';
