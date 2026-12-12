import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';
import 'package:mulearn_app/features/campus/data/campus_repository_provider.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_event.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'campus_events_controller.g.dart';

/// The backend's event types, for the Type filter.
@Riverpod(retry: noRetry)
Future<List<EventTypeOption>> campusEventTypes(Ref ref) =>
    ref.watch(campusRepositoryProvider).getEventTypes();

/// The campus's events for one [CampusEventFilter], page by page, with the
/// total the backend reports.
typedef CampusEventsView = ({PagedState<CampusEvent> paged, int count});

@Riverpod(retry: noRetry)
class CampusEventsController extends _$CampusEventsController {
  int _pageIndex = 1;
  final _inFlight = SingleFlight();

  @override
  Future<CampusEventsView> build(CampusEventFilter filter) async {
    _pageIndex = 1;
    _inFlight.reset();
    final page = await ref
        .watch(campusRepositoryProvider)
        .getEvents(pageIndex: 1, filter: filter);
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
          .getEvents(pageIndex: next, filter: filter);
      if (!ref.mounted) return;
      _pageIndex = next;
      state = AsyncData((
        paged: PagedState(
          items: mergeUniqueBy(current.paged.items, page.items, (e) => e.id),
          hasMore: page.hasNext,
        ),
        count: page.count,
      ));
    } on Object catch (e, st) {
      appLogger.w(
        'Loading more campus events failed',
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
}
