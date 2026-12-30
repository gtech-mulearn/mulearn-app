import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/intern_task_labels.dart';

/// The tasks that a timesheet or a monthly review names, each as far as it
/// was then. A row opens the task as it is now.
class NamedTasks extends StatelessWidget {
  const NamedTasks(this.tasks, {this.onBack, super.key});

  final List<NamedTask> tasks;

  /// Called after coming back from a task: it can be further by then.
  final VoidCallback? onBack;

  Future<void> _open(BuildContext context, NamedTask task) async {
    await context.push<void>(RoutePaths.internTaskPath(task.id));
    onBack?.call();
  }

  @override
  Widget build(BuildContext context) => MuFeedGroup(
    children: [
      for (final (i, task) in tasks.indexed)
        MuFeedRow(
          leading: MuFeedIcon(switch (task.status) {
            InternTaskStatus.inProgress => LucideIcons.playCircle,
            InternTaskStatus.onHold => LucideIcons.pauseCircle,
            InternTaskStatus.waitingForReview ||
            InternTaskStatus.completed => LucideIcons.checkCircle2,
            _ => LucideIcons.circle,
          }),
          subject: task.title,
          body: task.remark,
          time: task.status == null ? null : taskStatusLabel(task.status!),
          divider: i < tasks.length - 1,
          onTap: () => unawaited(_open(context, task)),
        ),
    ],
  );
}
