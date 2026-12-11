import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'approvals_count.g.dart';

/// How many requests wait in the Admin workspace's Approvals inbox, for the
/// count on the Admin home's Approvals row. Null when unknown: not loaded,
/// failed, or the user can't use Approvals. Shared in core because the Admin
/// home and the Approvals inbox are separate features; the inbox invalidates
/// it after every decision.
@Riverpod(retry: noRetry)
Future<int?> approvalsWaiting(Ref ref) async => null;
