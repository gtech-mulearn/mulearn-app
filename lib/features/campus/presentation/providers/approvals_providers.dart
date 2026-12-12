import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/campus/data/campus_repository_provider.dart';
import 'package:mulearn_app/features/campus/domain/entities/approvals.dart';
import 'package:mulearn_app/features/campus/domain/repositories/campus_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'approvals_providers.g.dart';

/// How many college links the Approvals screen previews before "See all".
const orgLinkPreviewSize = 3;

/// The first few college links and the campus's total, for Approvals.
@Riverpod(retry: noRetry)
Future<OrgLinkPage> orgLinkRequests(Ref ref) => ref
    .watch(campusRepositoryProvider)
    .getOrgLinks(pageIndex: 1, perPage: orgLinkPreviewSize);

/// Every unverified college link matching [search], page by page, with the
/// total the backend reports.
typedef OrgLinksView = ({PagedState<OrgLinkRequest> paged, int count});

@Riverpod(retry: noRetry)
class OrgLinksController extends _$OrgLinksController {
  int _pageIndex = 1;
  final _inFlight = SingleFlight();

  @override
  Future<OrgLinksView> build(String search) async {
    _pageIndex = 1;
    _inFlight.reset();
    final page = await ref
        .watch(campusRepositoryProvider)
        .getOrgLinks(pageIndex: 1, search: search);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  Future<void> loadMore() => _inFlight.run(_loadNextPage);

  Future<void> _loadNextPage() async {
    final current = state.value;
    if (current == null || !current.paged.hasMore) return;
    state = AsyncData((
      paged: current.paged.copyWith(isLoadingMore: true, loadMoreError: null),
      count: current.count,
    ));
    final next = _pageIndex + 1;
    try {
      final page = await ref
          .read(campusRepositoryProvider)
          .getOrgLinks(pageIndex: next, search: search);
      if (!ref.mounted) return;
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (l) => l.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more college links failed',
        error: e,
        stackTrace: st,
      );
      if (!ref.mounted) return;
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }

  /// Verifies [id]. On success the row leaves the list where it is, so a
  /// lead working down the list keeps their place; on a refusal (usually
  /// someone else got there first) the list reloads. Approvals' preview
  /// reloads either way.
  Future<String> verify(String id) async {
    final repository = ref.read(campusRepositoryProvider);
    try {
      final message = await repository.verifyOrgLink(id);
      final current = state.value;
      if (ref.mounted && current != null) {
        final items = current.paged.items.where((l) => l.id != id).toList();
        final removed = current.paged.items.length - items.length;
        state = AsyncData((
          paged: current.paged.copyWith(items: items),
          count: (current.count - removed).clamp(0, current.count),
        ));
      }
      return message;
    } on Object {
      if (ref.mounted) ref.invalidateSelf();
      rethrow;
    } finally {
      ref.invalidate(orgLinkRequestsProvider);
    }
  }
}

@Riverpod(retry: noRetry)
Future<List<PendingCampusEvent>> pendingCampusEvents(Ref ref) =>
    ref.watch(campusRepositoryProvider).getPendingEvents();

@Riverpod(retry: noRetry)
Future<List<CollabInvite>> collabInvites(Ref ref) =>
    ref.watch(campusRepositoryProvider).getInvites();

/// Every decision reloads its list afterwards — after a refusal too, since
/// the usual cause is someone else having handled it already.
@riverpod
class ApprovalActions extends _$ApprovalActions {
  @override
  void build() {}

  /// Reloads the full college-link list too, so it never shows a link
  /// that was verified from Approvals.
  Future<String> verifyLink(String id) => _run((r) => r.verifyOrgLink(id), [
    orgLinkRequestsProvider,
    orgLinksControllerProvider,
  ]);

  Future<String> approveEvent(String id) =>
      _run((r) => r.approveEvent(id), [pendingCampusEventsProvider]);

  Future<String> rejectEvent(String id, String reason) =>
      _run((r) => r.rejectEvent(id, reason), [pendingCampusEventsProvider]);

  Future<String> acceptInvite(CollabInvite i) =>
      _run((r) => r.acceptInvite(i.eventId, i.id), [collabInvitesProvider]);

  Future<String> rejectInvite(CollabInvite i, String reason) => _run(
    (r) => r.rejectInvite(i.eventId, i.id, reason),
    [collabInvitesProvider],
  );

  Future<String> _run(
    Future<String> Function(CampusRepository r) action,
    List<ProviderOrFamily> lists,
  ) async {
    final link = ref.keepAlive();
    final repository = ref.read(campusRepositoryProvider);
    try {
      return await action(repository);
    } finally {
      lists.forEach(ref.invalidate);
      link.close();
    }
  }
}
