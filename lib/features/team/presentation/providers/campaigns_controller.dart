import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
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
      await _refreshAfterWrite();
      return created;
    } finally {
      link.close();
    }
  }

  /// Sends or cancels one campaign, then refreshes. Rethrows the backend's
  /// error.
  Future<void> act(String id, CampaignAction action) async {
    final link = ref.keepAlive();
    try {
      await ref.read(teamRepositoryProvider).campaignAction(id, action);
      await _refreshAfterWrite(reloadOnFailure: true);
    } finally {
      link.close();
    }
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
