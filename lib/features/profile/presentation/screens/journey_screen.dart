import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/interest_groups/my_interest_groups.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/profile/domain/entities/level_task.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_level.dart';
import 'package:mulearn_app/features/profile/domain/level_progress.dart';
import 'package:mulearn_app/features/profile/domain/level_status.dart';
import 'package:mulearn_app/features/profile/presentation/providers/profile_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/user_levels_controller.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/level_task_sheet.dart';

/// The page for the task with a hashtag, or null when there is none. It may
/// wait for the task catalogue to load; [stillWanted] says whether the tap
/// still counts (its sheet is still open) before it tries again.
typedef TaskRouteFor =
    Future<String?> Function(
      WidgetRef ref,
      String hashtag, {
      bool Function()? stillWanted,
    });

/// The seven levels as a route (artifact: LevelPath, Screen patterns →
/// Learning journey). The karma card on top shows the current level and how
/// much of it is done; the route below marks cleared, current and ahead
/// levels, and each opens its tasks. Status comes from the user's real level
/// and task completion (`levelStatuses`), never a hardcoded "level 6 of 7".
class JourneyScreen extends ConsumerWidget {
  const JourneyScreen({this.taskRouteFor, super.key});

  /// Where a level's task opens, by its hashtag; supplied by the app, which
  /// knows the task catalogue. Without it, tasks are only listed.
  final TaskRouteFor? taskRouteFor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final levelsState = ref.watch(userLevelsProvider);
    // The user's own level decides where they are (spec §13).
    final profileState = ref.watch(profileControllerProvider);
    final levels = levelsState.value;
    final profile = profileState.value;

    final Widget body;
    if (levelsState.hasError && levels == null) {
      body = ErrorRetryView(
        error: levelsState.error!,
        onRetry: () => ref.invalidate(userLevelsProvider),
      );
    } else if (profileState.hasError && profile == null) {
      body = ErrorRetryView(
        error: profileState.error!,
        onRetry: () => ref.read(profileControllerProvider.notifier).refresh(),
      );
    } else if (levels == null || profile == null) {
      body = const Center(child: MuDotsLoader(label: 'Loading your journey…'));
    } else {
      // Levels 5 and up only list your own groups' tasks.
      final groups = ref.watch(myInterestGroupsProvider).value;
      body = MuRefresh(
        onRefresh: () => Future.wait([
          ref.refresh(userLevelsProvider.future),
          ref.refresh(myProfilePayloadProvider.future),
        ]),
        child: _JourneyBody(
          levels: levels,
          userLevel: profile.level,
          karma: profile.karma,
          hasGroups: groups?.isNotEmpty,
          taskRouteFor: taskRouteFor,
        ),
      );
    }

    return Scaffold(
      backgroundColor: context.mu.colors.chalk,
      body: SafeArea(bottom: false, child: body),
    );
  }
}

class _JourneyBody extends StatelessWidget {
  _JourneyBody({
    required List<UserLevel> levels,
    required this.userLevel,
    required this.karma,
    required this.hasGroups,
    required this.taskRouteFor,
  }) : levels = [...levels]
         ..sort((a, b) => levelNumber(a.name).compareTo(levelNumber(b.name)));

  final List<UserLevel> levels;

  /// The user's level from user-profile, e.g. "lvl1".
  final String? userLevel;

  /// Total karma.
  final int karma;

  final TaskRouteFor? taskRouteFor;

  /// Whether the user is in any interest group; null while unknown.
  final bool? hasGroups;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    if (levels.isEmpty) {
      return Center(child: Text('No levels yet.', style: mu.text.body));
    }

    final statuses = levelStatuses(levels, currentLevel: userLevel);
    var currentIndex = statuses.indexOf(LevelStatus.current);
    // Beyond the last listed level: everything is cleared; show the top one.
    if (currentIndex == -1) currentIndex = levels.length - 1;

    final current = levels[currentIndex];
    final progress = levelProgress(current);
    final next = currentIndex + 1 < levels.length
        ? levels[currentIndex + 1]
        : null;

    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(
        MuSpacing.space5,
        MuSpacing.space4,
        MuSpacing.space5,
        MuSpacing.navClearance,
      ),
      children: [
        Semantics(
          header: true,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Your ',
                  style: mu.text.displayLight.copyWith(fontSize: 34),
                ),
                TextSpan(
                  text: 'journey',
                  style: mu.text.display.copyWith(fontSize: 34),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: MuSpacing.space2),
        Text(
          'Seven levels, all open. Pick any task and start.',
          style: mu.text.body.copyWith(color: mu.colors.ink2),
        ),
        const SizedBox(height: MuSpacing.space5),
        MuKarmaMeter(
          total: karma,
          level: levelLabel(current.name),
          toNext: progress == null || next == null
              ? null
              : _toNext(progress, next),
          progress: progress?.fraction,
        ),
        const SizedBox(height: MuSpacing.space5),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: MuSpacing.space4,
            vertical: MuSpacing.space2,
          ),
          decoration: BoxDecoration(
            color: mu.colors.surface,
            borderRadius: BorderRadius.circular(MuRadii.card),
          ),
          child: MuLevelPath(
            stops: [
              for (var i = 0; i < levels.length; i++)
                MuLevelStop(
                  number: levelNumber(levels[i].name),
                  title: levelLabel(levels[i].name),
                  state: switch (statuses[i]) {
                    LevelStatus.cleared => MuStopState.done,
                    LevelStatus.current => MuStopState.now,
                    LevelStatus.ahead => MuStopState.ahead,
                  },
                  meta: _meta(levels[i]),
                ),
            ],
            onOpen: (stop) => _openLevel(
              context,
              levels.firstWhere((l) => levelNumber(l.name) == stop.number),
            ),
          ),
        ),
      ],
    );
  }

  /// "400 to Level 4". At Level 4 it also says that one group has to get
  /// there on its own, naming the closest one.
  String _toNext(LevelProgress progress, UserLevel next) {
    final text = '${muGrouped(progress.remaining)} to ${levelLabel(next.name)}';
    if (levelNumber(next.name) < 5) return text;
    return '$text in ${progress.group ?? 'one interest group'}';
  }

  /// What a level with no tasks says. From Level 5 the server lists only
  /// the tasks of your own interest groups (`UserLevelSerializer`).
  String _noTasks(UserLevel level) {
    if (levelNumber(level.name) < 5 || hasGroups == null) {
      return 'No tasks in this level yet';
    }
    return hasGroups!
        ? 'No tasks for your groups yet'
        : 'Join an interest group to see tasks';
  }

  String _meta(UserLevel level) {
    final total = level.tasks.length;
    if (total == 0) return _noTasks(level);
    final done = level.tasks.where((t) => t.completed).length;
    final tasks = total == 1 ? '1 task' : '$total tasks';
    return done == 0
        ? '$tasks · ${muGrouped(level.karma.toInt())} karma'
        : '$tasks · $done done';
  }

  void _openLevel(BuildContext pageContext, UserLevel level) {
    showMuSheet<void>(
      pageContext,
      builder: (sheetContext) => _LevelSheet(
        level: level,
        meta: _meta(level),
        noTasks: _noTasks(level),
        taskRouteFor: taskRouteFor,
        onOpen: (route) {
          Navigator.of(sheetContext).pop();
          unawaited(pageContext.push(route));
        },
      ),
    );
  }
}

enum _TaskFilter { all, pending, done }

/// A level's tasks in its sheet. A short level is a plain list, as it always
/// was; a long one (some have 60+ tasks, #250) adds a search over names and
/// hashtags, All / Pending / Done chips and a visible scrollbar, and lists
/// lazily in a bounded height.
class _LevelSheet extends ConsumerStatefulWidget {
  const _LevelSheet({
    required this.level,
    required this.meta,
    required this.noTasks,
    required this.taskRouteFor,
    required this.onOpen,
  });

  final UserLevel level;
  final String meta;
  final String noTasks;
  final TaskRouteFor? taskRouteFor;
  final ValueChanged<String> onOpen;

  /// More tasks than this get search and filters.
  static const shortLevel = 8;

  /// The tallest a long level's sheet grows, as a share of the screen, so
  /// the page still shows above it.
  static const maxHeightFactor = 0.85;

  /// Below this height a long level's controls scroll with its tasks
  /// instead of staying fixed above them: the header, search and chips take
  /// about 180dp, and the list needs room for a few rows.
  static const compactBelow = 320.0;

  @override
  ConsumerState<_LevelSheet> createState() => _LevelSheetState();
}

class _LevelSheetState extends ConsumerState<_LevelSheet> {
  final _scroll = ScrollController();

  /// The task being opened, while its page is looked up. One at a time for
  /// the whole sheet, so a second tap can't open a second page.
  LevelTask? _opening;

  /// Set once a task's page opens (and this sheet closes): later taps and
  /// lookups do nothing.
  bool _left = false;

  Future<void> _open(LevelTask task) async {
    if (_opening != null || _left) return;
    final routeFor = widget.taskRouteFor;
    // This sheet's own route: if it is dismissed while the page is looked
    // up, the lookup's answer opens nothing.
    final sheet = ModalRoute.of(context);
    String? route;
    if (routeFor != null) {
      setState(() => _opening = task);
      try {
        route = await routeFor(
          ref,
          task.hashtag ?? '',
          stillWanted: () => mounted && (sheet?.isCurrent ?? true),
        );
      } finally {
        if (mounted) setState(() => _opening = null);
      }
    }
    if (!mounted || _left || !(sheet?.isCurrent ?? true)) return;
    if (route == null) {
      unawaited(LevelTaskSheet.show(context, task));
    } else {
      _left = true;
      widget.onOpen(route);
    }
  }

  final _searchKey = GlobalKey();
  String _query = '';
  _TaskFilter _filter = _TaskFilter.all;

  List<LevelTask> get _tasks => widget.level.tasks;

  bool get _long => _tasks.length > _LevelSheet.shortLevel;

  /// The tasks matching the filter and the search (name or hashtag, any
  /// case).
  List<LevelTask> get _shown {
    final q = _query.trim().toLowerCase();
    return [
      for (final t in _tasks)
        if (switch (_filter) {
              _TaskFilter.all => true,
              _TaskFilter.pending => !t.completed,
              _TaskFilter.done => t.completed,
            } &&
            (q.isEmpty ||
                t.taskName.toLowerCase().contains(q) ||
                (t.hashtag?.toLowerCase().contains(q) ?? false)))
          t,
    ];
  }

  /// Applies a new search or filter and goes back to the top of the list.
  void _update(VoidCallback change) {
    setState(change);
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Widget _list(List<LevelTask> tasks, {required bool lazy}) {
    final c = context.mu.colors;
    return ListView.separated(
      controller: lazy ? _scroll : null,
      shrinkWrap: !lazy,
      padding: EdgeInsets.zero,
      itemCount: tasks.length,
      separatorBuilder: (_, _) => Divider(color: c.line, height: 1),
      itemBuilder: (_, i) => _TaskLine(
        task: tasks[i],
        opening: identical(_opening, tasks[i]),
        onTap: () => unawaited(_open(tasks[i])),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final header = <Widget>[
      Text(widget.meta.toUpperCase(), style: mu.text.eyebrow),
      const SizedBox(height: 6),
      Text(levelLabel(widget.level.name), style: mu.text.title2),
      const SizedBox(height: MuSpacing.space3),
    ];

    final Widget content;
    if (_tasks.isEmpty) {
      content = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...header,
          Padding(
            padding: const EdgeInsets.only(bottom: MuSpacing.space6),
            child: Text(
              widget.noTasks,
              style: mu.text.body.copyWith(color: c.ink2),
            ),
          ),
        ],
      );
    } else if (!_long) {
      content = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...header,
          Flexible(child: _list(_tasks, lazy: false)),
        ],
      );
    } else {
      final shown = _shown;
      final controls = <Widget>[
        ...header,
        // Keyed so the field keeps its text and focus (and the keyboard
        // stays up) when the layout below switches between its two forms.
        KeyedSubtree(
          key: _searchKey,
          child: MuSearchField(
            hint: 'Search tasks or hashtags',
            onChanged: (q) => _update(() => _query = q),
          ),
        ),
        const SizedBox(height: MuSpacing.space2),
        Wrap(
          spacing: MuSpacing.space2,
          children: [
            for (final f in _TaskFilter.values)
              MuFilterChip(
                label: switch (f) {
                  _TaskFilter.all => 'All',
                  _TaskFilter.pending => 'Pending',
                  _TaskFilter.done => 'Done',
                },
                selected: _filter == f,
                onTap: () => _update(() => _filter = f),
              ),
          ],
        ),
        const SizedBox(height: MuSpacing.space2),
      ];
      final none = Text(
        'No tasks match',
        style: mu.text.body.copyWith(color: c.ink2),
      );
      content = ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight:
              MediaQuery.sizeOf(context).height * _LevelSheet.maxHeightFactor,
        ),
        child: LayoutBuilder(
          builder: (context, box) {
            if (box.maxHeight >= _LevelSheet.compactBelow) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ...controls,
                  // A steady height while filtering, shrinking for the
                  // keyboard.
                  Expanded(
                    child: shown.isEmpty
                        ? none
                        : Scrollbar(
                            controller: _scroll,
                            thumbVisibility: true,
                            child: _list(shown, lazy: true),
                          ),
                  ),
                ],
              );
            }
            // Too short for fixed controls above a list (landscape with the
            // keyboard up): everything scrolls together, so the header and
            // controls stay reachable and the list still gets the room.
            return Scrollbar(
              controller: _scroll,
              thumbVisibility: true,
              child: CustomScrollView(
                controller: _scroll,
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: controls,
                    ),
                  ),
                  if (shown.isEmpty)
                    SliverToBoxAdapter(child: none)
                  else
                    SliverList.separated(
                      itemCount: shown.length,
                      separatorBuilder: (_, _) =>
                          Divider(color: c.line, height: 1),
                      itemBuilder: (_, i) => _TaskLine(
                        task: shown[i],
                        opening: identical(_opening, shown[i]),
                        onTap: () => unawaited(_open(shown[i])),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      );
    }

    return Padding(
      // No bottom padding here: it would cut rows off above a blank strip.
      padding: const EdgeInsets.symmetric(horizontal: MuSpacing.space5),
      child: content,
    );
  }
}

/// A task in a level's sheet. Every row opens: the task's page when the
/// Tasks catalogue lists it, otherwise a read-only sheet built from the
/// level's own data (completed and unlisted tasks too, #249). The sheet
/// decides which once the catalogue has loaded; meanwhile the tapped row
/// shows the loader's dots.
class _TaskLine extends StatelessWidget {
  const _TaskLine({
    required this.task,
    required this.opening,
    required this.onTap,
  });

  final LevelTask task;
  final bool opening;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final t = task;
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: MuSpacing.space3),
      child: Row(
        children: [
          Icon(
            t.completed ? LucideIcons.checkCircle2 : LucideIcons.circle,
            size: MuSizes.iconMd,
            color: t.completed ? c.success : c.ink3,
          ),
          const SizedBox(width: MuSpacing.space3),
          Expanded(
            child: Text(
              t.taskName,
              style: mu.text.body.copyWith(
                color: t.completed ? c.ink3 : c.ink,
                decoration: t.completed ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          const SizedBox(width: MuSpacing.space2),
          // Opening, the karma and chevron give way to the dots but keep
          // their room, so the task's name doesn't reflow.
          Stack(
            alignment: AlignmentDirectional.centerEnd,
            clipBehavior: Clip.none,
            children: [
              Opacity(
                opacity: opening ? 0 : 1,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '+${muGrouped(t.karma.toInt())}',
                      style: mu.text.code.copyWith(
                        color: c.voltText,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: MuSpacing.space2),
                    Icon(
                      LucideIcons.chevronRight,
                      size: MuSizes.iconSm,
                      color: c.ink3,
                    ),
                  ],
                ),
              ),
              if (opening)
                const PositionedDirectional(end: 0, child: MuDotsLoader()),
            ],
          ),
        ],
      ),
    );
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: row,
      ),
    );
  }
}
