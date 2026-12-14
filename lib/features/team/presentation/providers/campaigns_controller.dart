import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/domain/entities/push_test_result.dart';
import 'package:mulearn_app/features/team/presentation/providers/activity_log_controller.dart';
import 'package:mulearn_app/features/team/presentation/providers/push_stats_provider.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'campaigns_controller.g.dart';

/// Push campaigns, newest first. Loads on open and on pull-to-refresh, and
/// after the user's own create, send or cancel. Nothing polls.
@Riverpod(retry: noRetry)
class CampaignsController extends _$CampaignsController {
  /// Bumped by every refresh and local change: a reply to an older refresh
  /// must not replace a newer list (e.g. drop a just-created campaign).
  int _seq = 0;

  @override
  Future<List<PushCampaign>> build() =>
      ref.watch(teamRepositoryProvider).campaigns();

  /// Refetches. On failure the loaded list stays and the error is rethrown
  /// (pull-to-refresh shows it as a toast).
  Future<void> refresh() async {
    final seq = ++_seq;
    final list = await ref.read(teamRepositoryProvider).campaigns();
    if (!ref.mounted || seq != _seq) return;
    state = AsyncData(list);
  }

  /// Saves a campaign and returns it. Rethrows the backend's error.
  Future<PushCampaign> create(CampaignDraft draft) async {
    final link = ref.keepAlive();
    try {
      final created = await ref
          .read(teamRepositoryProvider)
          .createCampaign(draft);
      if (ref.mounted) {
        // Show it at once, so its detail opens even if the refresh fails.
        final current = state.value ?? const <PushCampaign>[];
        _seq++;
        state = AsyncData([
          created,
          for (final c in current)
            if (c.id != created.id) c,
        ]);
      }
      _refreshOthers(sent: false);
      await _refreshAfterWrite();
      return created;
    } finally {
      link.close();
    }
  }

  /// Sends or cancels one campaign, then refreshes. Rethrows the backend's
  /// error, after refreshing too: a refused Send now or Cancel usually
  /// means the campaign moved on (the scheduler started it, someone else
  /// cancelled it), so no screen keeps offering the old buttons.
  Future<void> act(String id, CampaignAction action) async {
    final link = ref.keepAlive();
    try {
      try {
        await ref.read(teamRepositoryProvider).campaignAction(id, action);
      } on Object {
        _refreshCampaign(id);
        await _refreshAfterWrite(reloadOnFailure: true);
        rethrow;
      }
      _refreshCampaign(id);
      _refreshOthers(sent: action == CampaignAction.send);
      await _refreshAfterWrite(reloadOnFailure: true);
    } finally {
      link.close();
    }
  }

  /// Pushes a draft's [title], [body] and [route] to the user's own phones
  /// and says how it went. Rethrows the backend's error. Sent history logs
  /// every test push, sent or not, and the delivery stats count it, so both
  /// reload even if the composer has closed meanwhile.
  Future<PushTestResult> sendTest({
    required String title,
    required String body,
    String? route,
  }) async {
    final link = ref.keepAlive();
    try {
      return await ref
          .read(teamRepositoryProvider)
          .sendTestPush(title: title, body: body, route: route);
    } finally {
      _refreshOthers(sent: true);
      link.close();
    }
  }

  /// A campaign opened by id (one older than the list's newest 100) shows
  /// what the backend says now.
  void _refreshCampaign(String id) {
    if (ref.mounted) ref.invalidate(campaignByIdProvider(id));
  }

  /// What a write changes elsewhere: Sent history logs it, and a send
  /// counts in the delivery stats. Each reloads when next shown.
  void _refreshOthers({required bool sent}) {
    if (!ref.mounted) return;
    ref.invalidate(activityLogControllerProvider);
    if (sent) ref.invalidate(pushStatsProvider);
  }

  /// A failed refresh after a write that went through is logged, not
  /// reported as a failed write. After a send or cancel
  /// ([reloadOnFailure]) the list then reloads from scratch, so no screen
  /// keeps offering Send now or Cancel for the campaign as it was. After a
  /// create the new campaign is already shown, so the list stays.
  Future<void> _refreshAfterWrite({bool reloadOnFailure = false}) async {
    try {
      await refresh();
    } on Object catch (e, st) {
      appLogger.w(
        'Refreshing campaigns after a change failed',
        error: e,
        stackTrace: st,
      );
      if (reloadOnFailure && ref.mounted) ref.invalidateSelf();
    }
  }
}

/// One campaign by id, null when there is none. The detail uses it for a
/// campaign that isn't in the list, which holds only the newest 100 (Sent
/// history can open older ones).
@Riverpod(retry: noRetry)
Future<PushCampaign?> campaignById(Ref ref, String id) =>
    ref.watch(teamRepositoryProvider).campaign(id);
