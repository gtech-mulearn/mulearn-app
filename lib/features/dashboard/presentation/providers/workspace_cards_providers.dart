import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/dashboard/presentation/providers/dashboard_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'workspace_cards_providers.g.dart';

/// Upcoming sessions for the Home mentor card; watched only when the mentor
/// workspace is open, so other users make no call.
@Riverpod(retry: noRetry)
Future<int> mentorUpcomingCount(Ref ref) =>
    ref.watch(dashboardRepositoryProvider).getMentorUpcomingCount();

/// The Home campus card's line; watched only when the campus workspace is
/// open.
@Riverpod(retry: noRetry)
Future<({String code, String college, String? statLabel, num? statValue})>
campusHeadline(Ref ref) =>
    ref.watch(dashboardRepositoryProvider).getCampusHeadline();

/// The Home intern card's line; watched only when the intern workspace is
/// open.
@Riverpod(retry: noRetry)
Future<({String team, int karma})> internHeadline(Ref ref) =>
    ref.watch(dashboardRepositoryProvider).getInternHeadline();

/// Loads the cards' lines again, for Home's pull-to-refresh; each keeps its
/// line until the new one is there. A line nobody sees isn't loaded. The
/// Admin card's count takes ten requests, so its own page refreshes it.
void invalidateWorkspaceCards(
  void Function(ProviderOrFamily provider) invalidate,
) {
  invalidate(mentorUpcomingCountProvider);
  invalidate(campusHeadlineProvider);
  invalidate(internHeadlineProvider);
}
