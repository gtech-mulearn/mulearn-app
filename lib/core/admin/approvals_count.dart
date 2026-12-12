import 'package:dio/dio.dart';
import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'approvals_count.g.dart';

/// How many requests wait in one of the inbox's lists. It asks for a page
/// of one row and reads the backend's `pagination.count` (the total that
/// matches the filter), so counting never downloads a queue.
@Riverpod(retry: noRetry)
Future<int> approvalListCount(Ref ref, ApprovalList list) async {
  final dio = ref.watch(dioProvider);
  try {
    final response = await dio.get<dynamic>(
      list.path,
      queryParameters: {
        ...list.filter,
        ...PageIndexPaging.query(1, perPage: 1),
      },
    );
    final pagination = ApiEnvelope.unwrapObject(response)['pagination'];
    if (pagination is! Map<String, dynamic>) {
      throw const ApiException(
        message: 'Unexpected response shape (no pagination).',
      );
    }
    return PageIndexPaging.parse(pagination).count;
  } on DioException catch (e) {
    throw ApiException.fromDioException(e);
  }
}

/// How many requests wait behind one of the inbox's filter chips: the sum
/// of its lists. Fails if any of them can't be counted.
@Riverpod(retry: noRetry)
Future<int> approvalQueueCount(Ref ref, ApprovalQueue queue) async {
  final counts = await Future.wait([
    for (final list in queue.lists)
      ref.watch(approvalListCountProvider(list).future),
  ]);
  return counts.fold<int>(0, (sum, n) => sum + n);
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
@Riverpod(retry: noRetry)
Future<int?> approvalsWaiting(Ref ref) async {
  if (ref.isRefresh) ref.invalidate(approvalListCountProvider);
  final access = await ref.watch(workspaceAccessProvider.future);
  final granted = access?.adminTools.contains(AdminTool.approvals) ?? false;
  if (!granted || !ref.mounted) return null;
  final counts = await Future.wait([
    for (final queue in ApprovalQueue.values)
      ref.watch(approvalQueueCountProvider(queue).future),
  ]);
  return counts.fold<int>(0, (sum, n) => sum + n);
}
