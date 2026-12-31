import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/utils/showing_retry.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/hides_outdated.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_leave.dart';
import 'package:mulearn_app/features/intern/presentation/providers/leave_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/why_read_only.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/leave_labels.dart';

/// The intern's leave: how much was approved so far, and every request with
/// what became of it. A row opens the request, the button the form for a new
/// one.
class InternLeavesScreen extends ConsumerStatefulWidget {
  const InternLeavesScreen({super.key});

  @override
  ConsumerState<InternLeavesScreen> createState() => _InternLeavesScreenState();
}

class _InternLeavesScreenState extends ConsumerState<InternLeavesScreen>
    with HidesOutdated<InternLeavesScreen>, OpensRows<InternLeavesScreen> {
  LeaveActions get _leave => ref.read(leaveActionsProvider.notifier);

  Future<void> _reload() => reloadInWorkspace(ref, () {
    _leave.reload();
    invalidateWhyReadOnly(ref.invalidate);
    return Future.wait([
      ref.read(internLeavesControllerProvider.future),
      ref.read(leaveDaysApprovedProvider.future),
    ]);
  });

  /// Opens the form, and shows the request that was sent there.
  Future<void> _request() async {
    final before = ref.read(internLeavesControllerProvider);
    final sent = await context.push<bool>(RoutePaths.internLeaveNew) ?? false;
    if (!mounted) return;
    if (sent) {
      hideOutdated(internLeavesControllerProvider);
    } else {
      // Sending it failed, but it can have arrived.
      hideIfReloaded(internLeavesControllerProvider, since: before);
    }
  }

  Future<void> _open(InternLeave leave) => openRow(
    leave,
    path: RoutePaths.internLeavePath(leave.id),
    item: internLeaveProvider(leave.id),
    list: () => internLeavesControllerProvider,
    rows: () => ref.read(internLeavesControllerProvider.notifier),
    reload: () => _leave.reload(),
  );

  @override
  Widget build(BuildContext context) {
    final readOnly = switch (ref.watch(whyReadOnlyProvider)) {
      final reason? => '$reason You can’t request leave now.',
      null => null,
    };
    return MuWorkspacePage(
      title: 'Leave',
      bottom: readOnly == null
          ? MuButton(
              label: 'Request leave',
              icon: LucideIcons.plus,
              block: true,
              onPressed: () => unawaited(_request()),
            )
          : null,
      body: watchUpToDate(internLeavesControllerProvider).when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => const Center(child: MuDotsLoader()),
        error: (error, _) =>
            ErrorRetryView(error: error, onRetry: () => _reload().ignore()),
        data: (view) {
          final leaves = view.paged.items;
          return MuPagedListView<InternLeave>(
            state: view.paged,
            grouped: true,
            onRefresh: _reload,
            onLoadMore: () =>
                ref.read(internLeavesControllerProvider.notifier).loadMore(),
            header: [
              if (leaves.isNotEmpty) ...[
                _DaysApproved(onRetry: () => _reload().ignore()),
                if (readOnly != null) ...[
                  const SizedBox(height: MuSpacing.space2),
                  Text(readOnly, style: context.mu.text.body),
                ],
                const SizedBox(height: MuSpacing.space3),
              ],
            ],
            empty: MuStateDisplay(
              variant: MuStateVariant.noResults,
              size: MuStateSize.sm,
              title: 'No leave yet',
              description:
                  readOnly ??
                  'What you ask for shows up here, with what your Lead '
                      'decides.',
            ),
            itemBuilder: (context, leave, i) => _LeaveRow(
              leave,
              divider: i < leaves.length - 1,
              onTap: () => unawaited(_open(leave)),
            ),
          );
        },
      ),
    );
  }
}

/// How many days were approved so far.
class _DaysApproved extends ConsumerWidget {
  const _DaysApproved({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final style = context.mu.text.body.copyWith(color: context.mu.colors.ink2);
    return ref
        .watch(leaveDaysApprovedProvider)
        .showingRetry
        .when(
          skipError: true,
          skipLoadingOnReload: true,
          // Keeps the line's place.
          loading: () => Text('', style: style),
          error: (error, _) =>
              MuRetryLine(ApiException.messageFor(error), onRetry: onRetry),
          data: (days) => Text(leaveApprovedLabel(days), style: style),
        );
  }
}

class _LeaveRow extends StatelessWidget {
  const _LeaveRow(this.leave, {required this.divider, required this.onTap});

  final InternLeave leave;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final look = leaveStatusLook(leave.status);
    return MuFeedRow(
      leading: MuFeedIcon(look.icon, tone: look.tone),
      subject: leaveTitle(leave.type),
      body: leaveDaysLabel(leave),
      time: [
        if (leave.status case final status?) leaveStatusLabel(status),
        if (leave.reviewNote != null) 'Note from your Lead',
      ].join(' · '),
      divider: divider,
      onTap: onTap,
    );
  }
}
