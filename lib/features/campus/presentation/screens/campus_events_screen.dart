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
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_event.dart';
import 'package:mulearn_app/features/campus/presentation/providers/campus_events_controller.dart';

/// The campus's events (the dashboard's Events tab): the campus's own and
/// its IG chapters', filtered by the day they start, their type and their
/// status; each opens its event page. Approving pending ones stays in
/// Approvals.
class CampusEventsScreen extends ConsumerStatefulWidget {
  const CampusEventsScreen({super.key});

  @override
  ConsumerState<CampusEventsScreen> createState() => _CampusEventsScreenState();
}

class _CampusEventsScreenState extends ConsumerState<CampusEventsScreen> {
  CampusEventFilter _filter = (
    status: CampusEventStatus.all,
    day: null,
    type: null,
  );

  void _set({
    CampusEventStatus? status,
    DateTime? day,
    bool clearDay = false,
    String? type,
    bool clearType = false,
  }) => setState(
    () => _filter = (
      status: status ?? _filter.status,
      day: clearDay ? null : day ?? _filter.day,
      type: clearType ? null : type ?? _filter.type,
    ),
  );

  Future<void> _pickType(List<EventTypeOption> types) async {
    final picked = await showMuSheet<String>(
      context,
      builder: (sheet) => MuFormSheet(
        title: 'Event type',
        action: MuButton(
          label: 'Any type',
          variant: MuButtonVariant.outline,
          block: true,
          onPressed: () => Navigator.pop(sheet, ''),
        ),
        children: [
          MuFeedGroup(
            children: [
              for (var i = 0; i < types.length; i++)
                MuFeedRow(
                  leading: Icon(
                    _filter.type == types[i].value
                        ? LucideIcons.checkCircle2
                        : LucideIcons.circle,
                    size: MuSizes.iconSm + 2,
                  ),
                  subject: types[i].label,
                  divider: i < types.length - 1,
                  onTap: () => Navigator.pop(sheet, types[i].value),
                ),
            ],
          ),
        ],
      ),
    );
    if (picked == null || !mounted) return;
    picked.isEmpty ? _set(clearType: true) : _set(type: picked);
  }

  Future<void> _pickDay() async {
    final now = ref.read(clockProvider)().toLocal();
    final picked = await showDatePicker(
      context: context,
      initialDate: _filter.day ?? now,
      firstDate: DateTime(now.year - 3),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null && mounted) _set(day: picked);
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = campusEventsControllerProvider(_filter);
    final state = ref.watch(provider);
    final day = _filter.day;
    final types = ref.watch(campusEventTypesProvider).value ?? const [];
    final typeLabel = types
        .where((t) => t.value == _filter.type)
        .firstOrNull
        ?.label;
    return MuWorkspacePage(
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
            child: Semantics(
              header: true,
              child: Text(
                'Events',
                style: mu.text.display.copyWith(fontSize: 32),
              ),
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
                MuFilterChip(
                  label: day == null ? 'Any day' : formatDay(day),
                  icon: LucideIcons.calendar,
                  selected: day != null,
                  onTap: _pickDay,
                ),
                if (day != null) ...[
                  const SizedBox(width: MuSpacing.space1),
                  MuIconButton(
                    icon: LucideIcons.x,
                    tooltip: 'Clear day',
                    onPressed: () => _set(clearDay: true),
                  ),
                ],
                if (types.isNotEmpty) ...[
                  const SizedBox(width: MuSpacing.space2),
                  MuFilterChip(
                    label: typeLabel ?? 'Any type',
                    icon: LucideIcons.tag,
                    selected: _filter.type != null,
                    onTap: () => _pickType(types),
                  ),
                ],
                for (final s in CampusEventStatus.values) ...[
                  const SizedBox(width: MuSpacing.space2),
                  MuFilterChip(
                    label: s.label,
                    selected: _filter.status == s,
                    onTap: () => _set(status: s),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: state.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () =>
                  const Center(child: MuDotsLoader(label: 'Loading events…')),
              error: (e, _) => ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (view) {
                Future<void> refresh() => ref.refresh(provider.future);
                final items = view.paged.items;
                if (items.isEmpty) {
                  return MuRefresh(
                    onRefresh: refresh,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        MuStateDisplay(
                          variant: MuStateVariant.noResults,
                          size: MuStateSize.sm,
                          title: 'No events here',
                          description:
                              _filter.status == CampusEventStatus.all &&
                                  day == null &&
                                  _filter.type == null
                              ? "Your campus's events and its IG chapters' "
                                    'appear here.'
                              : 'Try another day, type or status.',
                        ),
                      ],
                    ),
                  );
                }
                return MuPagedListView(
                  state: view.paged,
                  onRefresh: refresh,
                  grouped: true,
                  padding: const EdgeInsets.fromLTRB(
                    MuSpacing.space5,
                    0,
                    MuSpacing.space5,
                    MuSpacing.space8,
                  ),
                  header: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: MuSpacing.space2),
                      child: Text(
                        view.count == 1 ? '1 event' : '${view.count} events',
                        style: mu.text.caption,
                      ),
                    ),
                  ],
                  onLoadMore: ref.read(provider.notifier).loadMore,
                  itemBuilder: (_, event, i) =>
                      _EventRow(event: event, last: i == items.length - 1),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({required this.event, required this.last});

  final CampusEvent event;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final e = event;
    final start = e.start?.toLocal();
    return MuFeedRow(
      leading: MuFeedIcon(
        LucideIcons.ticket,
        tone: e.status == 'pending_campus_approval'
            ? MuFeedTone.pending
            : MuFeedTone.event,
      ),
      subject: e.title,
      body: CampusEventStatus.labelFor(e.status),
      time: [
        if (start != null) formatDayTime(start),
        if (e.venueCity != null) e.venueCity!,
        if (e.venueCity == null && e.venueType == 'online') 'Online',
        if (e.interestCount > 0) '${e.interestCount} interested',
      ].join(' · '),
      divider: !last,
      onTap: () => context.push(RoutePaths.eventDetailPath(e.id)),
    );
  }
}
