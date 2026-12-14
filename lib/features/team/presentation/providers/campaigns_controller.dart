import 'dart:async';

import 'package:mulearn_app/core/utils/app_logger.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/no_retry.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/domain/entities/push_test_result.dart';
import 'package:mulearn_app/features/team/presentation/providers/activity_log_controller.dart';
import 'package:mulearn_app/features/team/presentation/providers/push_stats_provider.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'campaigns_controller.g.dart';

const _sendingPoll = Duration(seconds: 5);
const _overduePoll = Duration(seconds: 30);
const _longestWait = Duration(hours: 1);

/// How long the campaign list waits before it refreshes by itself, as the
/// dashboard's list does; null when nothing in it changes by itself. A
/// sending campaign's counts grow as its batches go out, so the list asks
/// every 5 seconds. A scheduled one starts when its time comes, so the list
/// wakes a second after the first such time (at least 5 seconds and at
/// most an hour away). Past that time it stays scheduled until the
/// scheduler, which runs every minute, starts it: the list asks every 30
/// seconds.
Duration? campaignRefreshDelay(List<PushCampaign> campaigns, DateTime now) {
  if (campaigns.any((c) => c.status == CampaignStatus.sending)) {
    return _sendingPoll;
  }
  DateTime? first;
  for (final c in campaigns) {
    final at = c.scheduledAt;
    if (c.status != CampaignStatus.scheduled || at == null) continue;
    if (first == null || at.isBefore(first)) first = at;
  }
  if (first == null) return null;
  final wait = first.difference(now);
  if (wait <= Duration.zero) return _overduePoll;
  final delay = wait + const Duration(seconds: 1);
  if (delay < _sendingPoll) return _sendingPoll;
  return delay > _longestWait ? _longestWait : delay;
}

/// Push campaigns, newest first. Loads on open and on pull-to-refresh, and
/// after the user's own create, send or cancel. While a screen shows them
/// it also refreshes by itself when a campaign is sending or its scheduled
/// time comes ([campaignRefreshDelay]).
@Riverpod(retry: noRetry)
class CampaignsController extends _$CampaignsController {
  /// Bumped by every refresh and local change: a reply to an older refresh
  /// must not replace a newer list (e.g. drop a just-created campaign).
  int _seq = 0;

  /// The next refresh by itself; cancelled when the list changes or no
  /// screen shows it any more.
  Timer? _poll;

  @override
  Future<List<PushCampaign>> build() {
    ref.onDispose(() => _poll?.cancel());
    listenSelf((_, next) {
      if (next case AsyncData(:final value)) _schedule(value);
    });
    return ref.watch(teamRepositoryProvider).campaigns();
  }

  void _schedule(List<PushCampaign> campaigns) {
    _poll?.cancel();
    final delay = campaignRefreshDelay(campaigns, ref.read(clockProvider)());
    if (delay != null) _poll = Timer(delay, _pollNow);
  }

  /// A refresh that sets the list schedules the next one. One that fails
  /// (logged; the list stays) or is overtaken by a newer refresh keeps the
  /// schedule of the list as it is.
  Future<void> _pollNow() async {
    try {
      await refresh();
    } on Object catch (e, st) {
      appLogger.w('Refreshing campaigns failed', error: e, stackTrace: st);
    }
    if (!ref.mounted || (_poll?.isActive ?? false)) return;
    final list = state.value;
    if (list != null) _schedule(list);
  }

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
/// history can open older ones). Like the list, it refreshes by itself
/// while it is sending or its scheduled time comes.
@Riverpod(retry: noRetry)
Future<PushCampaign?> campaignById(Ref ref, String id) async {
  Timer? poll;
  ref.onDispose(() => poll?.cancel());
  final campaign = await ref.watch(teamRepositoryProvider).campaign(id);
  if (campaign != null && ref.mounted) {
    final delay = campaignRefreshDelay([campaign], ref.read(clockProvider)());
    if (delay != null) poll = Timer(delay, ref.invalidateSelf);
  }
  return campaign;
}
