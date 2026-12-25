import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/team/domain/entities/activity_entry.dart';
import 'package:mulearn_app/features/team/presentation/activity_labels.dart';
import 'package:mulearn_app/features/team/presentation/providers/activity_log_controller.dart';
import 'package:mulearn_app/features/team/presentation/widgets/activity_detail_sheet.dart';

/// The filter chips: backend action code and its label, in the backend's
/// order (the labels equal `ACTION_LABELS`).
const _actions = <(String, String)>[
  ('NOTIF_BROADCAST_CREATE', 'Created announcement'),
  ('NOTIF_BROADCAST_SEND', 'Sent announcement to everyone'),
  ('NOTIF_BROADCAST_UPDATE', 'Edited announcement'),
  ('NOTIF_BROADCAST_DELETE', 'Deleted announcement'),
  ('NOTIF_BROADCAST_DEL_ALL', 'Deleted all announcements'),
  ('PUSH_CAMPAIGN_CREATE', 'Created push campaign'),
  ('PUSH_CAMPAIGN_SEND', 'Sent push campaign'),
  ('PUSH_CAMPAIGN_CANCEL', 'Cancelled push campaign'),
  ('PUSH_TEST_SEND', 'Sent test push'),
  ('PUSH_CONFIG_UPDATE', 'Changed push settings'),
];

/// Sent history: who sent, edited or deleted which announcement or push,
/// newest first, narrowed by what was done, by who did it (their μID) and
/// by date (UTC days, as the backend counts them). A row opens what it was
/// and what changed; counts update on pull-to-refresh.
class ActivityLogScreen extends ConsumerStatefulWidget {
  const ActivityLogScreen({super.key});

  @override
  ConsumerState<ActivityLogScreen> createState() => _ActivityLogScreenState();
}

class _ActivityLogScreenState extends ConsumerState<ActivityLogScreen> {
  final _actorField = TextEditingController();
  String? _action;

  /// Who did it: a μID, trimmed and lower-cased (the backend matches it
  /// exactly). Applied on the keyboard's search key; clearing the field
  /// applies at once.
  String _actor = '';
  DateTimeRange? _days;

  @override
  void dispose() {
    _actorField.dispose();
    super.dispose();
  }

  void _setActor(String text) {
    final actor = text.trim().toLowerCase();
    if (actor != _actor) setState(() => _actor = actor);
  }

  /// A first day, then a last one, as the dashboard asks for them. (The
  /// full-screen range calendar overflows on a 360 dp wide phone.)
  Future<void> _pickDays() async {
    final today = ref.read(clockProvider)().toUtc();
    final last = DateTime(today.year, today.month, today.day);
    final from = await showDatePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: last,
      initialDate: last,
      helpText: 'From (a UTC day)',
    );
    if (from == null || !mounted) return;
    final to = await showDatePicker(
      context: context,
      firstDate: from,
      lastDate: last,
      initialDate: from,
      helpText: 'To (a UTC day)',
    );
    if (to == null || !mounted) return;
    setState(() => _days = DateTimeRange(start: from, end: to));
  }

  /// "16–17 Nov, UTC", "30 Nov – 2 Dec, UTC" or "16 Nov, UTC", with the
  /// year when it isn't this year.
  String _daysLabel(DateTimeRange days) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final a = days.start;
    final b = days.end;
    final thisYear = ref.read(clockProvider)().toUtc().year;
    final year = b.year == thisYear ? '' : ' ${b.year}';
    final String range;
    if (a == b) {
      range = '${a.day} ${months[a.month - 1]}';
    } else if (a.year == b.year && a.month == b.month) {
      range = '${a.day}–${b.day} ${months[b.month - 1]}';
    } else {
      final aYear = a.year == b.year ? '' : ' ${a.year}';
      range =
          '${a.day} ${months[a.month - 1]}$aYear – '
          '${b.day} ${months[b.month - 1]}';
    }
    return '$range$year, UTC';
  }

  /// "2026-11-18", the day as the backend reads it.
  static String _ymd(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final days = _days;
    final provider = activityLogControllerProvider(
      _action,
      actor: _actor.isEmpty ? null : _actor,
      from: days == null ? null : _ymd(days.start),
      to: days == null ? null : _ymd(days.end),
    );
    final async = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final now = ref.watch(clockProvider)().toLocal();
    return MuWorkspacePage(
      title: 'Sent history',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              0,
            ),
            child: MuSearchField(
              controller: _actorField,
              hint: 'Who did it (μID)',
              onChanged: (text) {
                if (text.trim().isEmpty) _setActor('');
              },
              onSubmitted: _setActor,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: MuSpacing.space5,
              vertical: MuSpacing.space3,
            ),
            child: Row(
              children: [
                // Tapping it picks days; tapping it again shows any date.
                MuFilterChip(
                  label: days == null ? 'Any date' : _daysLabel(days),
                  selected: days != null,
                  onTap: days == null
                      ? () => unawaited(_pickDays())
                      : () => setState(() => _days = null),
                ),
                const SizedBox(width: MuSpacing.space4),
                MuFilterChip(
                  label: 'All',
                  selected: _action == null,
                  onTap: () => setState(() => _action = null),
                ),
                for (final (code, label) in _actions) ...[
                  const SizedBox(width: MuSpacing.space2),
                  MuFilterChip(
                    label: label,
                    selected: _action == code,
                    onTap: () => setState(() => _action = code),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: async.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () => const Center(
                child: MuDotsLoader(label: 'Loading sent history…'),
              ),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (page) => MuPagedListView<ActivityEntry>(
                state: page,
                grouped: true,
                onLoadMore: controller.loadMore,
                onRefresh: controller.refresh,
                empty: _action == null && _actor.isEmpty && days == null
                    ? const MuStateDisplay(
                        variant: MuStateVariant.noResults,
                        title: 'Nothing logged yet',
                      )
                    : const MuStateDisplay(
                        variant: MuStateVariant.noResults,
                        title: 'Nothing found',
                        description:
                            'Try another μID, dates or kind of change. A μID '
                            'has to match in full.',
                      ),
                itemBuilder: (context, e, i) => MuFeedRow(
                  leading: const MuFeedIcon(
                    LucideIcons.history,
                    tone: MuFeedTone.event,
                  ),
                  subject: activityLabel(e),
                  body: activityRowBody(e),
                  time: formatAgo(e.createdAt.toLocal(), now),
                  divider: i < page.items.length - 1,
                  onTap: () => unawaited(_open(context, e, now)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _open(
    BuildContext context,
    ActivityEntry e,
    DateTime now,
  ) {
    final router = GoRouter.of(context);
    return showMuSheet<void>(
      context,
      builder: (sheet) => ActivityDetailSheet(
        entry: e,
        now: now,
        onOpenCampaign: (id) {
          Navigator.of(sheet).pop();
          unawaited(router.push(RoutePaths.adminPushCampaignPath(id)));
        },
      ),
    );
  }
}
