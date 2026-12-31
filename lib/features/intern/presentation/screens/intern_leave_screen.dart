import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/india_today.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_plain_text.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/presentation/providers/leave_providers.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/hides_changed.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_item_page.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/lead_remark_card.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/leave_labels.dart';

/// One request for leave: its days, what became of it and what the Lead
/// wrote. While it waits for a decision, the intern can cancel it.
class InternLeaveScreen extends ConsumerStatefulWidget {
  const InternLeaveScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<InternLeaveScreen> createState() => _InternLeaveScreenState();
}

class _InternLeaveScreenState extends ConsumerState<InternLeaveScreen>
    with HidesOutdated<InternLeaveScreen>, HidesChanged<InternLeaveScreen> {
  bool _cancelling = false;

  @override
  List<Shown> get changing => [internLeaveProvider(widget.id)];

  Future<void> _cancel() async {
    final sure = await showMuConfirm(
      context,
      title: 'Cancel this request?',
      body: 'You can ask for the same days again later.',
      confirmLabel: 'Cancel it',
      cancelLabel: 'Keep it',
      destructive: true,
    );
    if (!sure || !mounted) return;
    setState(() => _cancelling = true);
    Object? failure;
    try {
      await ref.read(leaveActionsProvider.notifier).cancel(widget.id);
    } on Object catch (error) {
      failure = error;
    }
    if (!mounted) return;
    setState(() => _cancelling = false);
    // Whatever the answer was, or if there was none: it can be cancelled now,
    // decided on, or gone. The page says which once it has loaded again.
    hideChanged();
    final isRefused = failure is ApiException && failure.statusCode == 400;
    MuToast.show(
      context,
      message: switch (failure) {
        null => 'Request cancelled.',
        _ when isRefused => 'This request can’t be cancelled any more.',
        _ => ApiException.messageFor(failure),
      },
      type: failure == null ? MuToastType.success : MuToastType.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = internLeaveProvider(widget.id);
    final today = ref.watch(indiaTodayProvider);
    final page = InternItemPage<InternLeave>(
      title: 'Leave request',
      item: watchUpToDate(provider),
      reload: () => ref.refresh(provider.future),
      missingTitle: 'Leave request not found',
      missingText: 'It may belong to another account.',
      orGoTo: RoutePaths.internLeaves,
      bottom: (leave) => leave.isPending
          ? MuButton(
              label: 'Cancel request',
              loadingLabel: 'Cancelling…',
              variant: MuButtonVariant.outline,
              block: true,
              loading: _cancelling,
              onPressed: _cancelling ? null : () => unawaited(_cancel()),
            )
          : null,
      builder: (leave) => [
        Semantics(
          header: true,
          child: Text(leaveTitle(leave.type), style: mu.text.title2),
        ),
        const SizedBox(height: MuSpacing.space1),
        Text(leaveDaysLabel(leave), style: mu.text.bodyStrong),
        if (leave.status case final status?) ...[
          const SizedBox(height: MuSpacing.space3),
          Align(
            alignment: Alignment.centerLeft,
            child: MuPill(
              leaveStatusLabel(status),
              tone: leaveStatusLook(status).pill,
              icon: leaveStatusLook(status).icon,
            ),
          ),
        ],
        if (leaveNextStep(leave, today) case final next?) ...[
          const SizedBox(height: MuSpacing.space3),
          Text(next, style: mu.text.body.copyWith(color: mu.colors.ink2)),
        ],
        if (leave.reviewNote case final note?) ...[
          const SizedBox(height: MuSpacing.space4),
          LeadRemarkCard(note, by: leave.reviewedByName),
        ],
        if (leave.reason.isNotEmpty) ...[
          const MuSectionEyebrow('Reason'),
          MuPlainText(leave.reason),
        ],
        if (_details(leave) case final details when details.isNotEmpty) ...[
          const MuSectionEyebrow('Details'),
          MuSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: details,
            ),
          ),
        ],
      ],
    );
    // Going back waits for the answer, so that a failure is told.
    return MuDiscardGuard(saving: _cancelling, child: page);
  }

  List<Widget> _details(InternLeave leave) => [
    if (leave.team case final team?) MuFact('Team', team.name),
    if (leave.createdAt case final created?)
      MuFact('Requested', formatDate(indiaDay(created))),
    if (leave.reviewedAt case final decided?)
      MuFact(
        'Decided',
        [
          formatDate(indiaDay(decided)),
          if (leave.reviewedByName case final name?) 'by $name',
        ].join(' '),
      ),
  ];
}
