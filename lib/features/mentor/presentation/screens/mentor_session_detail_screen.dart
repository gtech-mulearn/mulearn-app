import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_session.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_enums.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_participant.dart';
import 'package:mulearn_app/features/mentor/domain/session_rules.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_sessions_controller.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/session_detail_providers.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_sessions_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/attendance_sheet.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/meeting_actions.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/session_labels.dart';

/// One session (M3). What the mentor came for is on top: when it is, the
/// meeting link (Join from 15 minutes before, Copy, Open) or the venue with
/// Directions. Edit and More (Delete) sit in the top bar; participants are
/// rows you tap to record attendance.
class MentorSessionDetailScreen extends ConsumerWidget {
  const MentorSessionDetailScreen({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(mentorSessionProvider(sessionId));
    final loaded = session.value;
    return MuWorkspacePage(
      title: 'Session',
      action: loaded == null
          ? null
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (editableStatuses.contains(loaded.status)) ...[
                  MuIconButton(
                    icon: LucideIcons.pencil,
                    tooltip: 'Edit session',
                    onPressed: () => context.push(
                      RoutePaths.mentorSessionEditPath(sessionId),
                    ),
                  ),
                  const SizedBox(width: MuSpacing.space2),
                ],
                MuIconButton(
                  icon: LucideIcons.moreHorizontal,
                  tooltip: 'More',
                  onPressed: () => unawaited(_more(context, ref, loaded)),
                ),
              ],
            ),
      body: session.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () =>
            const Center(child: MuDotsLoader(label: 'Loading the session…')),
        error: (e, _) => ErrorRetryView(
          error: e,
          onRetry: () => ref.invalidate(mentorSessionProvider(sessionId)),
        ),
        data: (s) => MuRefresh(
          onRefresh: () => Future.wait([
            ref.refresh(mentorSessionProvider(sessionId).future),
            ref.refresh(
              sessionParticipantsControllerProvider(sessionId).future,
            ),
          ]),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: muListPadding,
            children: [
              _Header(session: s),
              if (s.status == SessionStatus.scheduled) ...[
                const SizedBox(height: MuSpacing.space4),
                MuButton(
                  label: 'Mark as completed',
                  icon: LucideIcons.checkCircle,
                  variant: MuButtonVariant.outline,
                  block: true,
                  onPressed: () => unawaited(_complete(context, ref, s)),
                ),
              ],
              _Participants(session: s),
            ],
          ),
        ),
      ),
    );
  }

  /// The session's other actions, in a sheet: Delete session.
  Future<void> _more(
    BuildContext context,
    WidgetRef ref,
    MentorSession s,
  ) async {
    final delete = await showMuSheet<bool>(
      context,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(
          MuSpacing.space5,
          0,
          MuSpacing.space5,
          MuSpacing.space5,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(s.title, style: sheetContext.mu.text.title3),
            const SizedBox(height: MuSpacing.space4),
            MuFeedGroup(
              children: [
                MuFeedRow(
                  leading: const MuFeedIcon(
                    LucideIcons.trash2,
                    tone: MuFeedTone.problem,
                  ),
                  subject: 'Delete session',
                  divider: false,
                  onTap: () => Navigator.of(sheetContext).pop(true),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    if ((delete ?? false) && context.mounted) await _delete(context, ref, s);
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    MentorSession s,
  ) async {
    final confirmed = await showMuConfirm(
      context,
      title: 'Delete this session?',
      body: '“${s.title}” will be removed for everyone.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      final message = await ref
          .read(sessionActionsProvider.notifier)
          .delete(s.id);
      if (!context.mounted) return;
      MuToast.show(
        context,
        message: message.isEmpty ? 'Session deleted' : message,
        type: MuToastType.success,
      );
      context.canPop() ? context.pop() : context.go(RoutePaths.mentorSessions);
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

  Future<void> _complete(
    BuildContext context,
    WidgetRef ref,
    MentorSession s,
  ) async {
    final now = ref.read(clockProvider)();
    final early = !hasStarted(s, now);
    final ok = await showMuConfirm(
      context,
      // The dashboard's dialog title.
      title: 'Mark Session as Completed',
      body: early
          ? "This session hasn't started yet (${formatDayTime(s.startsAt.toLocal())}). Mark it completed anyway?"
          : 'Your time is recorded as contributed minutes and you are marked attended.',
      confirmLabel: 'Complete',
    );
    if (!ok || !context.mounted) return;
    try {
      final message = await ref
          .read(sessionCompletionProvider.notifier)
          .complete(sessionId);
      if (context.mounted) {
        MuToast.show(
          context,
          message: message.isEmpty ? 'Session completed' : message,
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
}

class _Header extends ConsumerWidget {
  const _Header({required this.session});

  final MentorSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mu = context.mu;
    final s = session;
    final now = ref.watch(clockProvider)();
    final starts = s.startsAt.toLocal();
    final ends = s.endsAt.toLocal();
    final scheduled = s.status == SessionStatus.scheduled;
    return MuSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MuPill(statusLabel(s.status)),
              const SizedBox(width: MuSpacing.space2),
              Flexible(
                child: Text(
                  sessionModeLabel(s.mode),
                  style: mu.text.caption,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: MuSpacing.space3),
          Text(s.title, style: mu.text.title2),
          if (s.entityName.isNotEmpty)
            Text(s.entityName, style: mu.text.caption),
          const SizedBox(height: MuSpacing.space3),
          // Relative first ("Starts in 10 min", "Live now"), then the exact time.
          if (scheduled)
            Text(
              formatWhen(starts: starts, ends: ends, now: now.toLocal()),
              style: mu.text.bodyStrong,
            ),
          Text(
            formatRange(starts, ends),
            style: scheduled ? mu.text.caption : mu.text.bodyStrong,
          ),
          if (s.meetingLink != null) ...[
            const SizedBox(height: MuSpacing.space4),
            MeetingLinkActions(session: s),
          ],
          if (s.venue != null) ...[
            const SizedBox(height: MuSpacing.space2),
            VenueRow(venue: s.venue!),
          ],
          if (s.description.isNotEmpty) ...[
            const SizedBox(height: MuSpacing.space3),
            Text(
              s.description,
              style: mu.text.body.copyWith(color: mu.colors.ink2),
            ),
          ],
        ],
      ),
    );
  }
}

class _Participants extends ConsumerWidget {
  const _Participants({required this.session});

  final MentorSession session;

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final muid = await showMuSheet<String>(
      context,
      builder: (_) => const _MuidSheet(),
    );
    if (muid == null || muid.isEmpty || !context.mounted) return;
    try {
      final message = await ref
          .read(sessionParticipantsControllerProvider(session.id).notifier)
          .add(muid);
      if (context.mounted) {
        MuToast.show(
          context,
          message: message.isEmpty ? 'Participant added' : message,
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
    final state = ref.watch(sessionParticipantsControllerProvider(session.id));
    final count = state.value?.count;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MuSectionEyebrow(
          count == null ? 'Participants' : 'Participants ($count)',
          // The backend accepts participants on scheduled sessions only.
          action: session.status == SessionStatus.scheduled
              ? 'Add participant'
              : null,
          onAction: () => unawaited(_add(context, ref)),
        ),
        state.when(
          skipError: true,
          skipLoadingOnReload: true,
          loading: () => const Padding(
            padding: EdgeInsets.all(MuSpacing.space6),
            child: Center(child: MuDotsLoader(label: 'Loading participants…')),
          ),
          error: (e, _) => ErrorRetryView(
            error: e,
            onRetry: () => ref.invalidate(
              sessionParticipantsControllerProvider(session.id),
            ),
          ),
          data: (data) {
            // Learners first; the mentor's own row last.
            final rows = [
              ...data.items.where((p) => !_isMentor(p)),
              ...data.items.where(_isMentor),
            ];
            if (rows.isEmpty) {
              return const MuEmptyLine(
                'No participants yet. Learners who join appear here.',
              );
            }
            return MuFeedGroup(
              children: [
                for (var i = 0; i < rows.length; i++)
                  _ParticipantRow(
                    sessionId: session.id,
                    participant: rows[i],
                    last: i == rows.length - 1,
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

bool _isMentor(SessionParticipant p) => p.role.toUpperCase() == 'MENTOR';

/// Asks for a learner's muID. Owns its text controller so it outlives the
/// sheet's closing animation.
class _MuidSheet extends StatefulWidget {
  const _MuidSheet();

  @override
  State<_MuidSheet> createState() => _MuidSheetState();
}

class _MuidSheetState extends State<_MuidSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MuFormSheet(
    title: 'Add participant',
    action: MuButton(
      label: 'Add',
      block: true,
      onPressed: () => Navigator.pop(context, _controller.text.trim()),
    ),
    children: [
      MuTextField(
        label: 'muID',
        controller: _controller,
        hint: 'name@mulearn',
        autofocus: true,
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.done,
        onSubmitted: (v) => Navigator.pop(context, v.trim()),
      ),
    ],
  );
}

/// A participant. The whole row opens the attendance sheet.
class _ParticipantRow extends ConsumerWidget {
  const _ParticipantRow({
    required this.sessionId,
    required this.participant,
    required this.last,
  });

  final String sessionId;
  final SessionParticipant participant;
  final bool last;

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    final result = await showAttendanceSheet(context, participant);
    if (result == null || !context.mounted) return;
    try {
      final message = await ref
          .read(sessionParticipantsControllerProvider(sessionId).notifier)
          .setAttendance(
            participant.linkId,
            attendance: result.attendance,
            contributedMinutes: result.minutes,
            progressNote: result.note,
          );
      if (context.mounted) {
        MuToast.show(
          context,
          message: message.isEmpty ? 'Attendance saved' : message,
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
    final mu = context.mu;
    final p = participant;
    final mentor = _isMentor(p);
    final name = p.fullName.isEmpty ? p.muid : p.fullName;
    final minutes = p.contributedMinutes;
    final note = p.progressNote;
    final feedback = p.feedback;
    // Each note on a line of its own under the pills.
    Widget line(String text) => SizedBox(
      width: double.infinity,
      child: Text(text, style: mu.text.caption),
    );
    return MuFeedRow(
      leading: MuAvatar(name: name, size: MuSizes.avatarMd, ring: false),
      subject: mentor ? 'You' : name,
      time: !mentor && p.muid.isNotEmpty ? p.muid : null,
      trailing: MuIconButton(
        icon: LucideIcons.chevronRight,
        tooltip: 'Edit attendance',
        variant: MuIconButtonVariant.sunk,
        onPressed: () => unawaited(_edit(context, ref)),
      ),
      actions: [
        _attendancePill(p.attendance),
        if (minutes != null) MuPill('${minutes}m', icon: LucideIcons.clock),
        if (note != null) line('Note: $note'),
        if (feedback != null) line('Feedback: $feedback'),
      ],
      divider: !last,
      onTap: () => unawaited(_edit(context, ref)),
    );
  }
}

Widget _attendancePill(AttendanceStatus a) => switch (a) {
  AttendanceStatus.attended => MuPill(
    a.label,
    tone: MuPillTone.success,
    icon: LucideIcons.check,
  ),
  AttendanceStatus.absent => MuPill(
    a.label,
    tone: MuPillTone.danger,
    icon: LucideIcons.x,
  ),
  _ => MuPill(a.label),
};
