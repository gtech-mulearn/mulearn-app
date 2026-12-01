import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/level_label.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/campus/domain/entities/campus_student.dart';
import 'package:mulearn_app/features/campus/domain/entities/student_activity.dart';
import 'package:mulearn_app/features/campus/presentation/providers/campus_students_controller.dart';

/// One student at the campus: who they are, their numbers and their karma
/// activity, with their public profile one tap away. A Campus Lead or Lead
/// Enabler can mark them alumni (or a current student again) and nominate
/// a current student as Campus Mentor, as on the dashboard.
///
/// The row the lead tapped arrives as [student] (route `extra`) and shows
/// at once; the student is also looked up by muID on the campus
/// leaderboard, which fills a page opened from a link and reflects changes.
/// If the lookup fails or finds no one, the muID and the activity still
/// show.
class CampusStudentScreen extends ConsumerWidget {
  const CampusStudentScreen({required this.muid, this.student, super.key});

  final String muid;
  final CampusStudent? student;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final activity = ref.watch(studentActivityControllerProvider(muid));
    final lookup = ref.watch(campusStudentLookupProvider(muid));
    final shown = lookup.value ?? student;
    final manager =
        ref.watch(workspaceAccessProvider).value?.campusChapters ?? false;
    return MuWorkspacePage(
      action: MuIconButton(
        icon: LucideIcons.user,
        tooltip: 'Public profile',
        onPressed: () => context.push(RoutePaths.publicProfilePath(muid)),
      ),
      body: MuRefresh(
        onRefresh: () => Future.wait([
          ref.refresh(studentActivityControllerProvider(muid).future),
          ref.refresh(campusStudentLookupProvider(muid).future),
        ]),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverPadding(
              padding: muListPadding,
              sliver: SliverMainAxisGroup(
                slivers: [
                  SliverList.list(
                    children: [
                      if (shown case final s?)
                        _Header(student: s)
                      else
                        _MuidHeader(muid: muid),
                      const SizedBox(height: MuSpacing.space4),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: MuButton(
                          label: 'View public profile',
                          icon: LucideIcons.user,
                          variant: MuButtonVariant.outline,
                          size: MuButtonSize.small,
                          onPressed: () =>
                              context.push(RoutePaths.publicProfilePath(muid)),
                        ),
                      ),
                      if (manager && shown != null)
                        _ManageSection(student: shown),
                      const MuSectionEyebrow('Activity'),
                    ],
                  ),
                  // A long-time learner's activity runs long: row by row.
                  activity.when(
                    skipError: true,
                    skipLoadingOnReload: true,
                    loading: () => const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(MuSpacing.space5),
                        child: Center(
                          child: MuDotsLoader(label: 'Loading activity…'),
                        ),
                      ),
                    ),
                    error: (e, _) => SliverToBoxAdapter(
                      child: ErrorRetryView(
                        error: e,
                        onRetry: () => ref.invalidate(
                          studentActivityControllerProvider(muid),
                        ),
                      ),
                    ),
                    data: (paged) => paged.items.isEmpty && !paged.hasMore
                        ? SliverToBoxAdapter(
                            child: Text(
                              'No activity yet.',
                              style: mu.text.body.copyWith(
                                color: mu.colors.ink3,
                              ),
                            ),
                          )
                        : MuPagedSliverList(
                            state: paged,
                            grouped: true,
                            onLoadMore: () => ref
                                .read(
                                  studentActivityControllerProvider(
                                    muid,
                                  ).notifier,
                                )
                                .loadMore(),
                            itemBuilder: (_, a, i) => _ActivityRow(
                              activity: a,
                              last: i == paged.items.length - 1,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What a Campus Lead or Lead Enabler can change about a student, as on
/// the dashboard's Students tab: alumni or current student (needs their
/// user id, which the leaderboard sends), and a Campus Mentor nomination
/// for a current student, which a platform admin then approves.
class _ManageSection extends ConsumerWidget {
  const _ManageSection({required this.student});

  final CampusStudent student;

  Future<void> _report(
    BuildContext context,
    Future<String> Function() action,
    String done,
  ) async {
    try {
      final message = await action();
      if (context.mounted) {
        MuToast.show(
          context,
          message: message.isEmpty ? done : message,
          type: MuToastType.success,
        );
      }
    } on Object catch (e) {
      if (context.mounted) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = student;
    final name = s.fullName.isEmpty ? s.muid : s.fullName;
    // Read when used: the actions provider is disposed between uses.
    CampusStudentActions actions() =>
        ref.read(campusStudentActionsProvider.notifier);

    Future<void> toggleAlumni() async {
      final toAlumni = !s.isAlumni;
      final ok = await showMuConfirm(
        context,
        title: toAlumni ? 'Mark as alumni?' : 'Mark as active student?',
        body: toAlumni
            ? 'This will mark $name as alumni. They will be excluded from '
                  'active student views.'
            : 'This will mark $name as an active student of the campus.',
        confirmLabel: toAlumni ? 'Yes, mark as alumni' : 'Yes, mark as active',
      );
      if (ok && context.mounted) {
        await _report(
          context,
          () => actions().setAlumni(s, alumni: toAlumni),
          toAlumni ? 'Marked as alumni' : 'Marked as active student',
        );
      }
    }

    Future<void> nominate() async {
      final ok = await showMuConfirm(
        context,
        title: 'Nominate $name as Campus Mentor?',
        body:
            'They must be a current (non-alumni) member of your campus. A '
            'platform admin gives the final approval.',
        confirmLabel: 'Nominate',
      );
      if (ok && context.mounted) {
        await _report(
          context,
          () => actions().nominateMentor(s),
          'Nominated as Campus Mentor',
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const MuSectionEyebrow('Manage'),
        MuFeedGroup(
          children: [
            MuFeedRow(
              leading: const MuFeedIcon(LucideIcons.graduationCap),
              subject: s.isAlumni ? 'Alumni' : 'Current student',
              time: s.isAlumni
                  ? 'Left out of active student views'
                  : 'Counted in active student views',
              divider: !s.isAlumni,
              actions: [
                MuButton(
                  label: s.isAlumni
                      ? 'Mark as active student'
                      : 'Mark as alumni',
                  variant: MuButtonVariant.outline,
                  size: MuButtonSize.small,
                  // Only the leaderboard sends the user id the backend needs.
                  onPressed: s.userId == null ? null : toggleAlumni,
                ),
              ],
            ),
            if (!s.isAlumni)
              MuFeedRow(
                leading: const MuFeedIcon(LucideIcons.award),
                subject: 'Campus Mentor',
                time: 'Nominate them; a platform admin approves',
                divider: false,
                actions: [
                  MuButton(
                    label: 'Nominate as Campus Mentor',
                    variant: MuButtonVariant.outline,
                    size: MuButtonSize.small,
                    onPressed: nominate,
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

/// Opened from a link, not a row: the muID, and where the numbers are.
class _MuidHeader extends StatelessWidget {
  const _MuidHeader({required this.muid});

  final String muid;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(muid, style: mu.text.title1)),
        const SizedBox(height: MuSpacing.space1),
        Text(
          'Open them from Students to see their karma, level and rank.',
          style: mu.text.caption,
        ),
      ],
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.student});

  final CampusStudent student;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final s = student;
    final now = ref.watch(clockProvider)().toLocal();
    final name = s.fullName.isEmpty ? s.muid : s.fullName;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            MuAvatar(name: name, size: MuSizes.avatarLg * 0.75),
            const SizedBox(width: MuSpacing.space4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(name, style: mu.text.title1),
                  ),
                  Text(s.muid, style: mu.text.caption),
                  if (s.department != null || s.graduationYear != null)
                    Text(
                      [
                        if (s.department != null) s.department!,
                        if (s.graduationYear != null)
                          'Class of ${s.graduationYear}',
                      ].join(' · '),
                      style: mu.text.caption,
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: MuSpacing.space4),
        Row(
          children: [
            Expanded(
              child: MuStatTile(label: 'Karma', value: muGrouped(s.karma)),
            ),
            const SizedBox(width: MuSpacing.space2),
            Expanded(
              child: MuStatTile(
                label: 'Level',
                value: s.level.isEmpty ? '—' : levelLabel(s.level),
              ),
            ),
            const SizedBox(width: MuSpacing.space2),
            Expanded(
              child: MuStatTile(
                label: 'Rank',
                value: s.rank == null ? '—' : '#${s.rank}',
              ),
            ),
          ],
        ),
        const SizedBox(height: MuSpacing.space3),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            if (s.isAlumni)
              const MuPill('Alumni', icon: LucideIcons.graduationCap),
            MuPill(
              '${s.igCount} ${s.igCount == 1 ? 'group' : 'groups'}',
              icon: LucideIcons.layers,
            ),
            MuPill(
              '${s.lcCount} ${s.lcCount == 1 ? 'circle' : 'circles'}',
              icon: LucideIcons.users,
            ),
            if (s.joinedAt != null)
              MuPill(
                'Joined ${formatDay(s.joinedAt!.toLocal())}',
                icon: LucideIcons.calendar,
              ),
            if (s.lastKarmaAt != null)
              MuPill(
                'Last karma ${formatAgo(s.lastKarmaAt!.toLocal(), now)}',
                icon: LucideIcons.zap,
              ),
          ],
        ),
      ],
    );
  }
}

class _ActivityRow extends ConsumerWidget {
  const _ActivityRow({required this.activity, required this.last});

  final StudentActivity activity;
  final bool last;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = activity;
    final now = ref.watch(clockProvider)().toLocal();
    final status = a.status.toLowerCase();
    return MuFeedRow(
      leading: MuFeedIcon(
        switch (status) {
          'approved' => LucideIcons.checkCircle2,
          'rejected' => LucideIcons.xCircle,
          _ => LucideIcons.clock,
        },
        tone: switch (status) {
          'approved' => MuFeedTone.done,
          'rejected' => MuFeedTone.problem,
          _ => MuFeedTone.pending,
        },
      ),
      subject: a.taskName,
      time: [
        if (a.igName != null) a.igName!,
        formatAgo(a.createdAt.toLocal(), now),
      ].join(' · '),
      trailing: MuFeedAmount('+${a.karma}'),
      divider: !last,
      actions: [
        switch (status) {
          'approved' => MuPill(
            a.status,
            tone: MuPillTone.success,
            icon: LucideIcons.check,
          ),
          'rejected' => MuPill(
            a.status,
            tone: MuPillTone.danger,
            icon: LucideIcons.x,
          ),
          _ => MuPill(
            a.status,
            tone: MuPillTone.warning,
            icon: LucideIcons.clock,
          ),
        },
      ],
    );
  }
}
