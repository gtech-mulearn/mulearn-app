import 'package:mulearn_app/core/interest_groups/my_interest_groups.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:mulearn_app/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/featured_event.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/home_happening.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/learner_summary.dart';
import 'package:mulearn_app/features/dashboard/domain/entities/my_progress_summary.dart';
import 'package:mulearn_app/features/dashboard/domain/home_happenings.dart';
import 'package:mulearn_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dashboard_controller.g.dart';

@riverpod
DashboardRemoteDataSource dashboardRemoteDataSource(Ref ref) =>
    DashboardRemoteDataSource(ref.watch(dioProvider));

/// Presentation depends on the [DashboardRepository] contract (rules.md
/// §2/§5).
@riverpod
DashboardRepository dashboardRepository(Ref ref) =>
    DashboardRepositoryImpl(ref.watch(dashboardRemoteDataSourceProvider));

/// The learner's week for Home (weekly karma, streak, next meetup). Fetched
/// when Home is shown and on pull-to-refresh; a failure shows its own retry.
@Riverpod(retry: noRetry)
Future<LearnerSummary> learnerSummary(Ref ref) =>
    ref.watch(dashboardRepositoryProvider).getLearnerSummary();

/// What's on at the learner's campus, then what's coming up for their
/// groups ([pickHomeHappenings]). Three requests: the first page of events,
/// upcoming Office Hours, and the group catalog (cached by the server for
/// ten minutes) for each group's cluster. A failed one leaves its part out.
@Riverpod(retry: noRetry)
Future<HomeHappenings> homeHappenings(Ref ref) async {
  final repository = ref.watch(dashboardRepositoryProvider);
  final profile = await ref.watch(myProfilePayloadProvider.future);
  final mine = await ref.watch(myInterestGroupsProvider.future);
  final [events, episodes, clusters] = await Future.wait<Object>([
    repository.getUpcomingEvents(),
    repository.getUpcomingOfficeHours().catchError(
      (Object _) => const <UpcomingEpisode>[],
    ),
    repository.getIgClusters().catchError(
      (Object _) => const <String, String>{},
    ),
  ]);
  final clusterOf = clusters as Map<String, String>;
  final collegeId = profile['college_id'];
  return pickHomeHappenings(
    events: events as List<UpcomingEvent>,
    episodes: episodes as List<UpcomingEpisode>,
    collegeId: collegeId is String && collegeId.isNotEmpty ? collegeId : null,
    myIgIds: {for (final g in mine) g.id},
    myIgNames: {for (final g in mine) g.name},
    myClusters: {
      for (final g in mine)
        if (clusterOf[g.id] case final c?) c,
    },
  );
}

@riverpod
class FeaturedEventsController extends _$FeaturedEventsController {
  @override
  Future<List<FeaturedEvent>> build() =>
      ref.watch(dashboardRepositoryProvider).getFeaturedEvents();

  /// Refetches; on failure the events already shown stay and the error is
  /// rethrown for the pull-to-refresh toast.
  Future<void> refresh() async {
    final repository = ref.read(dashboardRepositoryProvider);
    final events = await repository.getFeaturedEvents();
    if (ref.mounted) state = AsyncData(events);
  }
}

@Riverpod(retry: noRetry)
class MyProgressSummaryController extends _$MyProgressSummaryController {
  @override
  Future<MyProgressSummary> build() async {
    final repository = ref.watch(dashboardRepositoryProvider);
    return repository.summaryFromPayload(
      await ref.watch(myProfilePayloadProvider.future),
    );
  }

  /// Refetches the shared profile and waits for it; every reader refreshes.
  Future<void> refresh() async => ref.refresh(myProfilePayloadProvider.future);
}
