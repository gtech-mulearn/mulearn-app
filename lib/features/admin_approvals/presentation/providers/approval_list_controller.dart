import 'dart:math' as math;

import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/admin_approvals/data/admin_approvals_repository_provider.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'approval_list_controller.g.dart';

/// Rows per page in the inbox's lists.
const approvalPageSize = 20;

/// A list's rows so far, and how many wait in it.
typedef ApprovalListView = ({PagedState<ApprovalRequest> paged, int count});

/// One of the inbox's lists, page by page. A decision takes its row out
/// where it is, so an Admin working down the list keeps their place; a
/// refusal (usually someone else decided first) reloads the list.
@Riverpod(retry: noRetry)
class ApprovalListController extends _$ApprovalListController {
  /// Requests decided here since the list loaded: a page fetched before the
  /// server let go of one must not bring it back.
  final _decided = <String>{};
  int _lastPage = 1;
  bool _stalled = false;
  Future<void>? _inFlight;

  @override
  Future<ApprovalListView> build(ApprovalList list) async {
    _decided.clear();
    _lastPage = 1;
    _stalled = false;
    _inFlight = null;
    final page = await ref
        .watch(adminApprovalsRepositoryProvider)
        .page(list, pageIndex: 1, perPage: approvalPageSize);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  Future<void> loadMore() =>
      _inFlight ??= _loadNextPage().whenComplete(() => _inFlight = null);

  Future<void> _loadNextPage() async {
    final current = state.value;
    if (current == null || !current.paged.hasMore) return;
    state = AsyncData((
      paged: current.paged.copyWith(isLoadingMore: true, loadMoreError: null),
      count: current.count,
    ));
    // The page holding the first row not shown yet, worked out from the
    // rows held rather than the pages loaded: every request decided here
    // has left the server's list, moving the rows after it up a place. If
    // that page brought nothing new last time (requests arriving at the top
    // push rows down), the one after it.
    var next = current.paged.items.length ~/ approvalPageSize + 1;
    if (_stalled) next = math.max(next, _lastPage + 1);
    try {
      final page = await ref
          .read(adminApprovalsRepositoryProvider)
          .page(list, pageIndex: next, perPage: approvalPageSize);
      if (!ref.mounted) return;
      final held = (state.value ?? current).paged.items;
      final items = mergeUniqueBy(held, [
        for (final r in page.items)
          if (!_decided.contains(r.id)) r,
      ], (r) => r.id);
      _stalled = items.length == held.length;
      _lastPage = next;
      state = AsyncData((
        paged: PagedState(items: items, hasMore: page.hasNext),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more approval requests failed',
        error: e,
        stackTrace: st,
      );
      if (!ref.mounted) return;
      final latest = state.value ?? current;
      state = AsyncData((
        paged: latest.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: latest.count,
      ));
    }
  }

  /// Sends [decision] on [request] and takes its row out. The counts on
  /// the chips, the Admin home and Home are brought up to date whatever
  /// happened.
  Future<void> decide(
    ApprovalRequest request,
    ApprovalDecision decision,
  ) async {
    final link = ref.keepAlive();
    try {
      await ref
          .read(adminApprovalsRepositoryProvider)
          .decide(request, decision);
      _decided.add(request.id);
      final current = state.value;
      if (ref.mounted && current != null) {
        final items = [
          for (final r in current.paged.items)
            if (r.id != request.id) r,
        ];
        final removed = current.paged.items.length - items.length;
        state = AsyncData((
          paged: current.paged.copyWith(items: items),
          count: math.max(0, current.count - removed),
        ));
      }
    } on Object {
      if (ref.mounted) ref.invalidateSelf();
      rethrow;
    } finally {
      // Recounts this list, and with it the queue's chip and the total
      // (approvalsWaitingProvider, on the Admin home and Home), which are
      // built on it. Invalidating the total itself would recount all ten.
      if (ref.mounted) ref.invalidate(approvalListCountProvider(list));
      link.close();
    }
  }
}
