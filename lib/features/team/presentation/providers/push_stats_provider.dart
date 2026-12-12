import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'push_stats_provider.g.dart';

/// Pushes logged over the last [days], for Push campaigns' Delivery view.
/// Each period is kept a while, so switching back shows it at once. Loads
/// again on pull-to-refresh and after the user's own send or test push;
/// nothing polls.
@Riverpod(retry: noRetry)
Future<PushStats> pushStats(Ref ref, int days) {
  ref.keepRecent();
  return ref.watch(teamRepositoryProvider).pushStats(days);
}
