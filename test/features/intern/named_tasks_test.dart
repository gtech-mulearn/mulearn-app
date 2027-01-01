import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_task_status.dart';
import 'package:mulearn_app/features/intern/domain/entities/named_task.dart';
import 'package:mulearn_app/features/intern/presentation/widgets/named_tasks.dart';

/// The rows of the tasks something names. That they open their tasks is in
/// the tests of the pages with them.
void main() {
  testWidgets('each says how far it was, also without its icon', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [MuTheme.light()]),
        home: Scaffold(
          body: NamedTasks([
            const NamedTask(id: 'new', title: 'From tomorrow’s app'),
            for (final status in InternTaskStatus.values)
              NamedTask(
                id: status.name,
                title: status.name,
                status: status,
                remark: 'About ${status.name}',
              ),
          ]),
        ),
      ),
    );

    final rows = tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)).toList();
    expect(
      [
        for (final row in rows)
          (row.subject, (row.leading as MuFeedIcon).icon, row.time),
      ],
      [
        ('From tomorrow’s app', LucideIcons.circle, null),
        ('notStarted', LucideIcons.circle, 'Not started'),
        ('inProgress', LucideIcons.playCircle, 'In progress'),
        ('onHold', LucideIcons.pauseCircle, 'On hold'),
        ('overdue', LucideIcons.circle, 'Overdue'),
        ('waitingForReview', LucideIcons.checkCircle2, 'In review'),
        ('completed', LucideIcons.checkCircle2, 'Completed'),
      ],
    );
    expect(rows.first.body, isNull);
    expect(rows[1].body, 'About notStarted');
    // A line between the rows, none under the last.
    expect(
      [for (final row in rows) row.divider],
      [...List.filled(rows.length - 1, true), false],
    );
  });
}
