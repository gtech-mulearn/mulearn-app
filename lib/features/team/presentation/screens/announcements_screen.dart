import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement_filter.dart';
import 'package:mulearn_app/features/team/presentation/announcement_labels.dart';
import 'package:mulearn_app/features/team/presentation/providers/announcements_controller.dart';

/// Every announcement the team manages, newest first, searched by title or
/// message and narrowed to live or expired ones and by where they came
/// from, with a way to send a new one and to delete them all. A row opens
/// the announcement.
class AnnouncementsScreen extends ConsumerStatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  ConsumerState<AnnouncementsScreen> createState() =>
      _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends ConsumerState<AnnouncementsScreen> {
  late final _search = TextEditingController(
    text: ref.read(announcementsFilterProvider).search,
  );
  late final _debouncer = SearchDebouncer(
    (q) =>
        _setFilter((search: q, state: _filter.state, source: _filter.source)),
  );

  AnnouncementFilter get _filter => ref.read(announcementsFilterProvider);

  void _setFilter(AnnouncementFilter filter) {
    if (mounted) ref.read(announcementsFilterProvider.notifier).set(filter);
  }

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _deleteAll(int total) async {
    final confirmed = await showMuConfirm(
      context,
      destructive: true,
      title: 'Delete all ${countOf(total, 'announcement')}?',
      body:
          'This includes ones the system created for learning circles, '
          "projects and events. This can't be undone.",
      confirmLabel: 'Delete all',
    );
    if (!confirmed || !mounted) return;
    try {
      await ref.read(announcementsControllerProvider.notifier).deleteAll();
      if (mounted) {
        MuToast.show(
          context,
          message: 'All announcements deleted',
          type: MuToastType.success,
        );
      }
    } on Object catch (e) {
      if (mounted) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(announcementsControllerProvider);
    final filter = ref.watch(announcementsFilterProvider);
    final controller = ref.read(announcementsControllerProvider.notifier);
    final now = ref.watch(clockProvider)().toLocal();
    return MuWorkspacePage(
      title: 'Announcements',
      action: MuIconButton(
        icon: LucideIcons.plus,
        tooltip: 'New announcement',
        onPressed: () =>
            unawaited(context.push(RoutePaths.adminAnnouncementNew)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              0,
            ),
            child: MuSearchField(
              controller: _search,
              hint: 'Title or message',
              onChanged: _debouncer.onChanged,
              onSubmitted: _debouncer.submit,
            ),
          ),
          _Filters(filter: filter, onChanged: _setFilter),
          Expanded(
            child: async.when(
              skipError: true,
              loading: () => const Center(
                child: MuDotsLoader(label: 'Loading announcements…'),
              ),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => ref.invalidate(announcementsControllerProvider),
              ),
              data: (data) => MuPagedListView<Announcement>(
                state: data.page,
                grouped: true,
                onLoadMore: controller.loadMore,
                onRefresh: controller.refresh,
                header: [
                  // Delete all deletes every announcement, whatever the
                  // filter shows, so it's offered only on the whole list.
                  if (data.total > 0 && filter.isEmpty)
                    Align(
                      alignment: Alignment.centerRight,
                      child: MuButton(
                        label: 'Delete all',
                        variant: MuButtonVariant.ghost,
                        size: MuButtonSize.small,
                        onPressed: () => unawaited(_deleteAll(data.total)),
                      ),
                    ),
                ],
                empty: filter.isEmpty
                    ? const MuStateDisplay(
                        variant: MuStateVariant.noResults,
                        title: 'No announcements',
                        description:
                            'Announcements you send to everyone will show up '
                            'here.',
                      )
                    : const MuStateDisplay(
                        variant: MuStateVariant.noResults,
                        title: 'No announcements found',
                        description: 'Try other words or filters.',
                      ),
                itemBuilder: (context, a, i) => MuFeedRow(
                  leading: MuFeedIcon(_icon(a.source), tone: MuFeedTone.event),
                  subject: a.title,
                  body: [
                    if (!a.expiresAt.toLocal().isAfter(now)) 'Expired',
                    announcementSourceLabel(a.source),
                    a.createdByName ?? 'System',
                    announcementAudienceLabel(a),
                  ].join(' · '),
                  time: formatAgo(a.createdAt.toLocal(), now),
                  divider: i < data.page.items.length - 1,
                  onTap: () => unawaited(
                    context.push(RoutePaths.adminAnnouncementPath(a.id)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static IconData _icon(AnnouncementSource source) => switch (source) {
    AnnouncementSource.team => LucideIcons.megaphone,
    AnnouncementSource.learningCircle => LucideIcons.users,
    AnnouncementSource.event => LucideIcons.calendarDays,
    AnnouncementSource.project => LucideIcons.folder,
    AnnouncementSource.system => LucideIcons.bell,
  };
}

/// Live or expired, then where they came from. Tapping the chosen chip
/// again shows all.
class _Filters extends StatelessWidget {
  const _Filters({required this.filter, required this.onChanged});

  final AnnouncementFilter filter;
  final ValueChanged<AnnouncementFilter> onChanged;

  static const _states = {
    AnnouncementState.live: 'Live',
    AnnouncementState.expired: 'Expired',
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: MuSpacing.space5,
        vertical: MuSpacing.space3,
      ),
      child: Row(
        children: [
          for (final e in _states.entries) ...[
            MuFilterChip(
              label: e.value,
              selected: filter.state == e.key,
              onTap: () => onChanged((
                search: filter.search,
                state: filter.state == e.key ? null : e.key,
                source: filter.source,
              )),
            ),
            const SizedBox(width: MuSpacing.space2),
          ],
          const SizedBox(width: MuSpacing.space2),
          for (final source in AnnouncementSource.values) ...[
            MuFilterChip(
              label: announcementSourceLabel(source),
              selected: filter.source == source,
              onTap: () => onChanged((
                search: filter.search,
                state: filter.state,
                source: filter.source == source ? null : source,
              )),
            ),
            const SizedBox(width: MuSpacing.space2),
          ],
        ],
      ),
    );
  }
}
