import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/mentor/domain/entities/student_request.dart';
import 'package:mulearn_app/features/mentor/domain/request_review.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/student_requests_controller.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/approve_request_sheet.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/session_labels.dart';

/// Learners' session requests (M4): who asked, what and when, with Approve
/// (proposal pre-filled, changeable) and Reject on each row.
class StudentRequestsScreen extends ConsumerWidget {
  const StudentRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(studentRequestsControllerProvider);
    Future<void> refresh() =>
        ref.refresh(studentRequestsControllerProvider.future);
    return MuWorkspacePage(
      title: 'Session requests',
      body: state.when(
        skipError: true,
        loading: () =>
            const Center(child: MuDotsLoader(label: 'Loading requests…')),
        error: (e, _) => ErrorRetryView(
          error: e,
          onRetry: () => ref.invalidate(studentRequestsControllerProvider),
        ),
        data: (paged) => MuRefresh(
          onRefresh: refresh,
          child: paged.items.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    // The dashboard's incoming-requests copy, with the illustration.
                    MuStateDisplay(
                      variant: MuStateVariant.noResults,
                      title: 'No incoming session requests found.',
                      description:
                          'Requests from learners in your interest groups appear here.',
                    ),
                  ],
                )
              : MuPagedListView<StudentSessionRequest>(
                  state: paged,
                  onLoadMore: () => ref
                      .read(studentRequestsControllerProvider.notifier)
                      .loadMore(),
                  itemBuilder: (_, r, _) => _RequestCard(request: r),
                ),
        ),
      ),
    );
  }
}

class _RequestCard extends ConsumerWidget {
  const _RequestCard({required this.request});

  final StudentSessionRequest request;

  Future<void> _approve(BuildContext context, WidgetRef ref) async {
    final choice = await showApproveRequestSheet(context, request);
    if (choice == null || !context.mounted) return;
    await _send(
      context,
      ref,
      verifyBody(
        request,
        approve: true,
        startsLocal: choice.startsLocal,
        endsLocal: choice.endsLocal,
        mode: choice.mode,
        meetingLink: choice.meetingLink,
        venue: choice.venue,
      ),
      success: 'Scheduled for ${formatDayTime(choice.startsLocal)}',
    );
  }

  Future<void> _reject(BuildContext context, WidgetRef ref) async {
    final ok = await showMuConfirm(
      context,
      title: 'Reject this request?',
      body:
          '“${request.title}” from ${request.requesterName.isEmpty ? request.requesterMuid : request.requesterName}.',
      confirmLabel: 'Reject',
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    await _send(
      context,
      ref,
      verifyBody(request, approve: false),
      success: 'Request rejected',
    );
  }

  Future<void> _send(
    BuildContext context,
    WidgetRef ref,
    Map<String, Object?> body, {
    required String success,
  }) async {
    try {
      final message = await ref
          .read(studentRequestsControllerProvider.notifier)
          .answer(request, body);
      if (!context.mounted) return;
      // Approval: say when it's scheduled; rejection: the backend's words.
      final approved = body['status'] == 'APPROVED';
      MuToast.show(
        context,
        message: approved || message.isEmpty ? success : message,
        type: MuToastType.success,
      );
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
    final c = mu.colors;
    final r = request;
    final now = ref.watch(clockProvider)().toLocal();
    final who = r.requesterName.isEmpty ? r.requesterMuid : r.requesterName;
    final when = formatWhen(
      starts: r.startsAt.toLocal(),
      ends: r.endsAt.toLocal(),
      now: now,
    );
    final where = [
      sessionModeLabel(r.mode),
      if (r.scopeName.isNotEmpty) r.scopeName,
    ].join(' · ');
    void approve() => unawaited(_approve(context, ref));
    return MuSurfaceCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The request itself opens Approve, as the buttons' row does.
          Semantics(
            button: true,
            label: [
              who,
              if (r.requesterName.isNotEmpty) r.requesterMuid,
              r.title,
              when,
              where,
              if (r.description.isNotEmpty) r.description,
            ].join(', '),
            excludeSemantics: true,
            onTap: approve,
            child: MuPressable(
              onTap: approve,
              pressedScale: 0.98,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  MuSpacing.space4,
                  MuSpacing.space4,
                  MuSpacing.space4,
                  MuSpacing.space3,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        MuAvatar(
                          name: who,
                          size: MuSizes.avatarMd,
                          ring: false,
                        ),
                        const SizedBox(width: MuSpacing.space3),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                who,
                                style: mu.text.bodyStrong,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (r.requesterName.isNotEmpty)
                                Text(
                                  r.requesterMuid,
                                  style: mu.text.caption,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: MuSpacing.space3),
                    Text(
                      r.title,
                      style: mu.text.title3,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: MuSpacing.space1),
                    Text(
                      when,
                      style: mu.text.bodyStrong.copyWith(color: c.cobaltText),
                    ),
                    Text(where, style: mu.text.caption),
                    if (r.description.isNotEmpty) ...[
                      const SizedBox(height: MuSpacing.space2),
                      Text(
                        r.description,
                        style: mu.text.body.copyWith(color: c.ink2),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space4,
              0,
              MuSpacing.space4,
              MuSpacing.space4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MuButton(
                  label: 'Reject',
                  variant: MuButtonVariant.outline,
                  size: MuButtonSize.small,
                  onPressed: () => unawaited(_reject(context, ref)),
                ),
                const SizedBox(width: MuSpacing.space2),
                MuButton(
                  label: 'Approve',
                  size: MuButtonSize.small,
                  onPressed: approve,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
