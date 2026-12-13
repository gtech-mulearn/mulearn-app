import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/providers/approval_list_controller.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/widgets/approval_row.dart';

/// How many requests each queue shows under All.
const _previewSize = 3;

extension on ApprovalQueue {
  String get label => switch (this) {
    ApprovalQueue.roles => 'Roles',
    ApprovalQueue.mentors => 'Mentors',
    ApprovalQueue.tasks => 'Tasks',
    ApprovalQueue.organisations => 'Organisations',
    ApprovalQueue.igRequests => 'IG requests',
  };

  /// What turns up in it, for its empty state.
  String get description => switch (this) {
    ApprovalQueue.roles =>
      'Requests for Campus Lead, Enabler and the other roles an Admin grants appear here.',
    ApprovalQueue.mentors =>
      'New mentor applications and affiliation changes appear here.',
    ApprovalQueue.tasks => 'New tasks wait here before they go live.',
    ApprovalQueue.organisations =>
      'Organisations members add that aren’t in the directory appear here.',
    ApprovalQueue.igRequests =>
      'Interest groups companies ask for appear here.',
  };
}

extension on ApprovalList {
  /// The heading over this list in a queue of several.
  String get label => switch (this) {
    ApprovalList.mentorChanges => 'Affiliation changes',
    ApprovalList.mentorApplications => 'New applications',
    _ => role ?? queue.label,
  };
}

/// Admin workspace: Approvals (docs/admin-workspace.md). One inbox for role,
/// mentor, task, organisation and IG requests: a search over all of them, a
/// filter chip per queue with its count (a queue with nothing waiting has
/// none), All showing the first few of each. Every request is a row with
/// its decisions.
class AdminApprovalsScreen extends ConsumerStatefulWidget {
  const AdminApprovalsScreen({super.key});

  @override
  ConsumerState<AdminApprovalsScreen> createState() =>
      _AdminApprovalsScreenState();
}

class _AdminApprovalsScreenState extends ConsumerState<AdminApprovalsScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) ref.read(approvalSearchProvider.notifier).set(q);
  });

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  /// The queue picked; null for All.
  ApprovalQueue? _queue;

  /// Within a queue of several lists (Roles by role, Mentors by kind), the
  /// one picked; null for all of them.
  ApprovalList? _list;

  void _open(ApprovalQueue? queue) => setState(() {
    _queue = queue;
    _list = null;
  });

  @override
  Widget build(BuildContext context) {
    final queue = _queue;
    final list = _list;
    return MuWorkspacePage(
      title: 'Approvals',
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
              controller: _search,
              hint: 'Name, email, muID, task or organisation',
              onChanged: _debouncer.onChanged,
              onSubmitted: _debouncer.submit,
            ),
          ),
          _QueueChips(selected: queue, onSelect: _open),
          if (queue != null && queue.lists.length > 1)
            _ListChips(
              queue: queue,
              selected: list,
              onSelect: (list) => setState(() => _list = list),
            ),
          Expanded(
            child: queue == null
                ? _AllQueues(onOpen: _open)
                : _QueueView(
                    key: ValueKey((queue, list)),
                    queue: queue,
                    only: list,
                  ),
          ),
        ],
      ),
    );
  }
}

/// A row of chips, scrolling sideways in the page's gutter.
class _ChipRow extends StatelessWidget {
  const _ChipRow({required this.chips, this.top = MuSpacing.space2});

  final List<Widget> chips;
  final double top;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: EdgeInsets.fromLTRB(
      MuSpacing.space5,
      top,
      MuSpacing.space5,
      MuSpacing.space2,
    ),
    child: Row(
      children: [
        for (var i = 0; i < chips.length; i++) ...[
          if (i > 0) const SizedBox(width: MuSpacing.space2),
          chips[i],
        ],
      ],
    ),
  );
}

/// In a queue of several lists, "All" then a chip per list with requests
/// waiting (Campus Lead, Enabler… in Roles), to show just that one.
class _ListChips extends ConsumerWidget {
  const _ListChips({
    required this.queue,
    required this.selected,
    required this.onSelect,
  });

  final ApprovalQueue queue;
  final ApprovalList? selected;
  final ValueChanged<ApprovalList?> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chips = <Widget>[
      MuFilterChip(
        label: switch (queue) {
          ApprovalQueue.roles => 'All roles',
          _ => 'All',
        },
        selected: selected == null,
        onTap: () => onSelect(null),
      ),
      for (final list in queue.lists)
        if (_chip(list, ref.watch(approvalListCountProvider(list)))
            case final chip?)
          chip,
    ];
    return _ChipRow(chips: chips, top: 0);
  }

  Widget? _chip(ApprovalList list, AsyncValue<int> count) {
    final n = count.value;
    final failed = count.hasError && n == null;
    if (selected != list && !failed && (n == null || n == 0)) return null;
    return MuFilterChip(
      label: n == null || n == 0 ? list.label : '${list.label} ($n)',
      selected: selected == list,
      onTap: () => onSelect(list),
    );
  }
}

/// "All", then a chip per queue with requests waiting. A queue whose count
/// failed keeps its chip (without a number), so it can still be opened.
class _QueueChips extends ConsumerWidget {
  const _QueueChips({required this.selected, required this.onSelect});

  final ApprovalQueue? selected;
  final ValueChanged<ApprovalQueue?> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(approvalsWaitingProvider).value;
    final chips = <Widget>[
      MuFilterChip(
        label: total == null || total == 0 ? 'All' : 'All ($total)',
        selected: selected == null,
        onTap: () => onSelect(null),
      ),
      for (final queue in ApprovalQueue.values)
        if (_chip(queue, ref.watch(approvalQueueCountProvider(queue)))
            case final chip?)
          chip,
    ];
    return _ChipRow(chips: chips);
  }

  Widget? _chip(ApprovalQueue queue, AsyncValue<int> count) {
    final n = count.value;
    final failed = count.hasError && n == null;
    if (selected != queue && !failed && (n == null || n == 0)) return null;
    return MuFilterChip(
      label: n == null || n == 0 ? queue.label : '${queue.label} ($n)',
      selected: selected == queue,
      onTap: () => onSelect(queue),
    );
  }
}

/// Re-reads every count, and every list on screen.
Future<void> _refreshAll(WidgetRef ref) async {
  ref
    ..invalidate(approvalListControllerProvider)
    ..invalidate(approvalListCountProvider);
  await ref.read(approvalsWaitingProvider.future);
}

/// All: each queue with requests waiting, its first few with their
/// decisions and "See all" opening the queue.
class _AllQueues extends ConsumerWidget {
  const _AllQueues({required this.onOpen});

  final ValueChanged<ApprovalQueue> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counts = {
      for (final queue in ApprovalQueue.values)
        queue: ref.watch(approvalQueueCountProvider(queue)),
    };
    final waiting = [
      for (final MapEntry(key: queue, value: count) in counts.entries)
        if ((count.value ?? 0) > 0 || (count.hasError && !count.hasValue))
          queue,
    ];
    final loading = counts.values.any((c) => !c.hasValue && !c.hasError);
    final failed = counts.values.every((c) => c.hasError && !c.hasValue);
    final search = ref.watch(approvalSearchProvider);
    // Searching, every waiting queue's lists came back with no match.
    final noMatches =
        search.isNotEmpty &&
        waiting.isNotEmpty &&
        [
          for (final queue in waiting)
            for (final list in _listsWaiting(ref, queue))
              ref.watch(approvalListControllerProvider(list, search: search)),
        ].every(_QueueView._done);

    if (failed) {
      return ErrorRetryView(
        error: counts.values.first.error!,
        onRetry: () => ref.invalidate(approvalListCountProvider),
      );
    }
    if (loading && waiting.isEmpty) {
      return const Center(child: MuDotsLoader(label: 'Loading requests…'));
    }
    return MuRefresh(
      onRefresh: () => _refreshAll(ref),
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: muListPadding,
        children: [
          if (noMatches)
            _NoMatches(search: search)
          else if (waiting.isEmpty)
            const MuStateDisplay(
              variant: MuStateVariant.noResults,
              title: 'Nothing waiting',
              description:
                  'Role, mentor, task, organisation and IG requests appear here.',
            ),
          for (var i = 0; i < waiting.length; i++)
            _QueuePreview(
              queue: waiting[i],
              count: counts[waiting[i]]!.value,
              first: i == 0,
              onOpen: onOpen,
            ),
          if (loading)
            const Padding(
              padding: EdgeInsets.only(top: MuSpacing.space6),
              child: Center(child: MuDotsLoader()),
            ),
        ],
      ),
    );
  }
}

/// The lists of [queue] worth showing: all but those known to be empty.
List<ApprovalList> _listsWaiting(WidgetRef ref, ApprovalQueue queue) => [
  for (final list in queue.lists)
    if (ref.watch(approvalListCountProvider(list)).value != 0) list,
];

/// One queue under All: its count, the first few requests across its lists.
/// Once its lists have loaded, their own totals are the count (they are
/// newer, and drop as requests are decided here); a queue whose lists all
/// came back empty is left out.
class _QueuePreview extends ConsumerWidget {
  const _QueuePreview({
    required this.queue,
    required this.count,
    required this.first,
    required this.onOpen,
  });

  final ApprovalQueue queue;

  /// The queue's count, if known.
  final int? count;
  final bool first;
  final ValueChanged<ApprovalQueue> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final search = ref.watch(approvalSearchProvider);
    final lists = _listsWaiting(ref, queue);
    final views = [
      for (final list in lists)
        (list, ref.watch(approvalListControllerProvider(list, search: search))),
    ];
    final rows = <(ApprovalList, ApprovalRequest)>[
      for (final (list, state) in views)
        for (final request
            in state.value?.paged.items ?? const <ApprovalRequest>[])
          (list, request),
    ].take(_previewSize).toList();
    final error = [
      for (final (_, state) in views)
        if (state.hasError && !state.hasValue) state.error!,
    ].firstOrNull;
    final loading = views.any((v) => v.$2.isLoading && !v.$2.hasValue);
    final loaded = [for (final (_, state) in views) ?state.value];
    final allLoaded = loaded.length == views.length;
    if (allLoaded &&
        loaded.every((v) => v.paged.items.isEmpty && !v.paged.hasMore)) {
      return const SizedBox.shrink();
    }
    final total = allLoaded
        ? loaded.fold<int>(0, (sum, v) => sum + v.count)
        : count;
    final more = total == null || total > rows.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuSectionEyebrow(
          total == null ? queue.label : '${queue.label} ($total)',
          action: more ? 'See all' : null,
          onAction: more ? () => onOpen(queue) : null,
          top: first ? MuSpacing.space2 : MuSpacing.space8,
        ),
        if (rows.isNotEmpty)
          MuFeedGroup(
            children: [
              for (var i = 0; i < rows.length; i++)
                ApprovalRow(
                  key: ValueKey('${rows[i].$1.name}/${rows[i].$2.id}'),
                  list: rows[i].$1,
                  request: rows[i].$2,
                  divider: i < rows.length - 1,
                ),
            ],
          ),
        if (loading && rows.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: MuSpacing.space4),
            child: Center(child: MuDotsLoader()),
          ),
        if (error != null)
          _LoadFailed(
            error: error,
            onRetry: () {
              for (final list in queue.lists) {
                ref
                  ..invalidate(approvalListCountProvider(list))
                  ..invalidate(
                    approvalListControllerProvider(list, search: search),
                  );
              }
            },
          ),
      ],
    );
  }
}

/// Searching found nothing here.
class _NoMatches extends StatelessWidget {
  const _NoMatches({required this.search});

  final String search;

  @override
  Widget build(BuildContext context) => MuStateDisplay(
    variant: MuStateVariant.noResults,
    title: 'No matches',
    description: 'No request waiting matches “$search”.',
  );
}

/// A list that didn't load, in a line, with Retry.
class _LoadFailed extends StatelessWidget {
  const _LoadFailed({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Padding(
      padding: const EdgeInsets.only(top: MuSpacing.space2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              ApiException.messageFor(error),
              style: mu.text.caption.copyWith(color: mu.colors.danger),
            ),
          ),
          const SizedBox(width: MuSpacing.space2),
          MuButton(
            label: 'Retry',
            variant: MuButtonVariant.outline,
            size: MuButtonSize.small,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

/// One queue in full: each of its lists paged in turn, under a heading when
/// there are several (Roles by role, Mentors by kind), or just [only].
class _QueueView extends ConsumerWidget {
  const _QueueView({required this.queue, this.only, super.key});

  final ApprovalQueue queue;

  /// The one list to show, picked from the list chips; null for all.
  final ApprovalList? only;

  /// Loaded, and nothing in it or still to come.
  static bool _done(AsyncValue<ApprovalListView> state) {
    final paged = state.value?.paged;
    return paged != null && paged.items.isEmpty && !paged.hasMore;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final only = this.only;
    final search = ref.watch(approvalSearchProvider);
    final waiting = only == null ? _listsWaiting(ref, queue) : [only];
    final shown = [
      for (final list in waiting)
        (list, ref.watch(approvalListControllerProvider(list, search: search))),
    ].where((s) => !_done(s.$2)).toList();
    final headed = queue.lists.length > 1 && only == null;

    Future<void> refresh() async {
      // Every list's count, so a role that just got its first request gets
      // its chip even while another role is picked.
      for (final list in queue.lists) {
        ref.invalidate(approvalListCountProvider(list));
      }
      // An emptied list too: a request that came in after its last one was
      // decided shows only once the list reloads.
      await Future.wait([
        for (final list in waiting)
          ref.refresh(
            approvalListControllerProvider(list, search: search).future,
          ),
      ]);
    }

    return MuRefresh(
      onRefresh: refresh,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: muListPadding,
            sliver: SliverMainAxisGroup(
              slivers: [
                if (shown.isEmpty)
                  SliverToBoxAdapter(
                    child: search.isNotEmpty
                        ? _NoMatches(search: search)
                        : MuStateDisplay(
                            variant: MuStateVariant.noResults,
                            title: 'Nothing waiting',
                            description: queue.description,
                          ),
                  ),
                for (var i = 0; i < shown.length; i++)
                  ..._listSlivers(
                    ref,
                    shown[i].$1,
                    shown[i].$2,
                    heading: headed,
                    top: i == 0 ? MuSpacing.space2 : MuSpacing.space8,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _listSlivers(
    WidgetRef ref,
    ApprovalList list,
    AsyncValue<ApprovalListView> state, {
    required bool heading,
    required double top,
  }) {
    // Watched by build, which calls this.
    final search = ref.read(approvalSearchProvider);
    void retry() => ref
      ..invalidate(approvalListCountProvider(list))
      ..invalidate(approvalListControllerProvider(list, search: search));
    final view = state.value;
    return [
      if (heading)
        SliverToBoxAdapter(
          child: MuSectionEyebrow(
            view == null ? list.label : '${list.label} (${view.count})',
            top: top,
          ),
        ),
      if (view != null)
        MuPagedSliverList<ApprovalRequest>(
          state: view.paged,
          grouped: true,
          onLoadMore: () => ref
              .read(
                approvalListControllerProvider(list, search: search).notifier,
              )
              .loadMore(),
          itemBuilder: (context, request, i) => ApprovalRow(
            key: ValueKey('${list.name}/${request.id}'),
            list: list,
            request: request,
            divider: i < view.paged.items.length - 1,
          ),
        )
      else if (state.error case final error?)
        SliverToBoxAdapter(
          child: ErrorRetryView(error: error, onRetry: retry),
        )
      else
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(top: heading ? 0 : top),
            child: const Center(
              child: MuDotsLoader(label: 'Loading requests…'),
            ),
          ),
        ),
    ];
  }
}
