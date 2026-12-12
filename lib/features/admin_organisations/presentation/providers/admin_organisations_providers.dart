import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/network/paged_reload.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/admin_organisations/data/admin_organisations_data.dart';
import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';
import 'package:mulearn_app/features/admin_organisations/domain/repositories/admin_organisations_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_organisations_providers.g.dart';

@riverpod
AdminOrganisationsRepository adminOrganisationsRepository(Ref ref) =>
    AdminOrganisationsRepositoryImpl(
      AdminOrganisationsRemoteDataSource(ref.watch(dioProvider)),
    );

/// The loaded organisations and how many match in all (`count`).
typedef OrganisationsView = ({PagedState<AdminOrgRow> paged, int count});

/// One kind's organisations for one [search], most karma first, page by
/// page. Loads on open, on pull-to-refresh and on scroll-to-end; nothing
/// polls. Each kind and search is kept a while, so switching back shows it
/// at once.
@Riverpod(retry: noRetry)
class AdminOrganisationsController extends _$AdminOrganisationsController {
  int _pageIndex = 1;
  Future<void>? _inFlight;

  /// Bumped by every load from page 1, so a page asked for before it can't
  /// land on the fresh list.
  int _generation = 0;

  @override
  Future<OrganisationsView> build({
    required AdminOrgType type,
    required String search,
  }) async {
    ref.keepRecent();
    _pageIndex = 1;
    _inFlight = null;
    _generation++;
    final page = await ref
        .watch(adminOrganisationsRepositoryProvider)
        .organisations(type, pageIndex: 1, search: search);
    return (
      paged: PagedState(items: page.items, hasMore: page.hasNext),
      count: page.count,
    );
  }

  /// Loads the next page, or retries it after a failure. Calls made while a
  /// page is in flight share it.
  Future<void> loadMore() =>
      _inFlight ??= _loadNextPage().whenComplete(() => _inFlight = null);

  /// A reload dropped the page on its way: see [rowsAfterDroppedPage].
  Future<void> _afterDroppedPage() async {
    final rows = await rowsAfterDroppedPage(
      future,
      () => ref.mounted ? state : null,
    );
    if (rows != null && ref.mounted) state = AsyncData(rows);
  }

  Future<void> _loadNextPage() async {
    final current = state.value;
    // Not while page 1 (re)loads: the rows held are about to be replaced.
    if (state.isLoading || current == null || !current.paged.hasMore) {
      return;
    }
    final generation = _generation;
    state = AsyncData((
      paged: current.paged.copyWith(isLoadingMore: true, loadMoreError: null),
      count: current.count,
    ));
    final next = _pageIndex + 1;
    try {
      final page = await ref
          .read(adminOrganisationsRepositoryProvider)
          .organisations(type, pageIndex: next, search: search);
      if (!ref.mounted) return;
      if (generation != _generation) return await _afterDroppedPage();
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (o) => o.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more organisations failed',
        error: e,
        stackTrace: st,
      );
      if (!ref.mounted) return;
      if (generation != _generation) return _afterDroppedPage();
      state = AsyncData((
        paged: current.paged.copyWith(isLoadingMore: false, loadMoreError: e),
        count: current.count,
      ));
    }
  }
}

/// One organisation by code; null when no organisation has it.
@Riverpod(retry: noRetry)
Future<AdminOrganisation?> adminOrganisation(Ref ref, String code) =>
    ref.watch(adminOrganisationsRepositoryProvider).organisation(code);

/// The organisation's list row, for its type, when its page opened from a
/// link instead of the list: searched by code in each kind's list, within
/// its district. Null when it isn't found.
@Riverpod(retry: noRetry)
Future<AdminOrgRow?> adminOrganisationRow(Ref ref, String code) async {
  final organisation = await ref.watch(adminOrganisationProvider(code).future);
  if (organisation == null) return null;
  return ref
      .watch(adminOrganisationsRepositoryProvider)
      .find(code, districtId: organisation.districtId);
}

/// Every affiliation, by name, for a college's edit. Kept a while.
@Riverpod(retry: noRetry)
Future<List<OrgChoice>> adminAffiliations(Ref ref) {
  ref.keepRecent();
  return ref.watch(adminOrganisationsRepositoryProvider).affiliations();
}

/// Districts matching [query] (two letters or more), to pick a location.
/// Each query is kept a while, so retyping costs no request.
@Riverpod(retry: noRetry)
Future<List<OrgChoice>> adminLocationSearch(Ref ref, String query) async {
  if (query.trim().length < 2) return const [];
  ref.keepRecent();
  return ref
      .watch(adminOrganisationsRepositoryProvider)
      .locations(query.trim());
}

/// Saves an organisation's details, then reloads it and the lists, after a
/// refusal too. Throws `ApiException`.
@riverpod
class AdminOrganisationActions extends _$AdminOrganisationActions {
  @override
  void build() {}

  Future<void> update({
    required String code,
    required AdminOrgType type,
    required String title,
    required String districtId,
    String? affiliationId,
  }) async {
    final link = ref.keepAlive(); // finish the reload even if the sheet closes
    try {
      await ref
          .read(adminOrganisationsRepositoryProvider)
          .update(
            code: code,
            type: type,
            title: title,
            districtId: districtId,
            affiliationId: affiliationId,
          );
    } finally {
      ref
        ..invalidate(adminOrganisationProvider(code))
        ..invalidate(adminOrganisationsControllerProvider);
      link.close();
    }
  }
}
