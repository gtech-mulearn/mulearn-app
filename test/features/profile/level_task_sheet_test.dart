import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/features/profile/domain/entities/level_task.dart';
import 'package:mulearn_app/features/profile/domain/entities/task_submission_channel.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/level_task_sheet.dart';

/// A Journey task's own sheet (#249): with a long title and brief, large
/// text and a short window, nothing is cut off. The details scroll and the
/// Discord button stays on screen.
void main() {
  testWidgets('a short window at 2x text: everything is reachable', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360 * 3, 480 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final task = LevelTask(
      taskName: 'Write a long, detailed introduction ' * 4,
      active: true,
      completed: false,
      karma: 100,
      hashtag: '#long-intro',
      taskDescription:
          '${'Post a **screenshot** of your work.\n\n' * 6}'
          'Tag the mentor when done.',
      submissionChannel: const TaskSubmissionChannel(discordId: '42'),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [openExternalProvider.overrideWithValue((_) async => true)],
        child: MaterialApp(
          theme: MuThemeData.light(),
          // Above the navigator, so the sheet's route gets it too.
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => LevelTaskSheet.show(context, task),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      MediaQuery.textScalerOf(
        tester.element(find.byType(LevelTaskSheet)),
      ).scale(10),
      20,
      reason: 'the sheet itself is drawn at 2x text',
    );
    // The button stays on screen.
    final button = tester.getRect(
      find.widgetWithText(MuButton, 'Open Discord'),
    );
    expect(button.bottom, lessThanOrEqualTo(480));
    // The rest scrolls to its end: the hashtag and the brief's last line.
    await tester.scrollUntilVisible(
      find.byTooltip('Copy hashtag'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.byTooltip('Copy hashtag').hitTestable(), findsOneWidget);
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -3000),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      find
          .textContaining('Tag the mentor when done.', findRichText: true)
          .hitTestable(),
      findsOneWidget,
    );
    // Still above the pinned button, not under it.
    final lastLine = tester.getRect(
      find.textContaining('Tag the mentor when done.', findRichText: true),
    );
    expect(
      lastLine.bottom,
      lessThanOrEqualTo(
        tester.getRect(find.widgetWithText(MuButton, 'Open Discord')).top,
      ),
    );
  });
}
