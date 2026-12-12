import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/profile/domain/entities/badges_data.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_log_entry.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';
import 'package:mulearn_app/features/profile/presentation/providers/badges_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/user_log_controller.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_karma_tab.dart';

/// The karma history comes in one response (the endpoint isn't paged) and
/// runs to thousands for a long-time learner. It shows ten to a page, newest
/// first, and Newer and Older step through the pages (#237).
void main() {
  /// [n] entries, one a day; Task 0 is the oldest.
  List<UserLogEntry> history(int n) => [
    for (var i = 0; i < n; i++)
      UserLogEntry(
        taskName: 'Task $i',
        karma: 10,
        createdDate: DateTime.utc(
          2026,
        ).add(Duration(days: i)).toIso8601String(),
      ),
  ];

  /// Shows the Karma tab, its history coming from [log].
  Future<void> show(WidgetTester tester, Future<List<UserLogEntry>> log) =>
      tester.pumpWidget(
        ProviderScope(
          overrides: [
            userLogProvider.overrideWith((ref) => log),
            badgesProvider.overrideWith(
              (ref, muid) async => const BadgesData(fullName: 'Asha'),
            ),
          ],
          child: MaterialApp(
            theme: MuThemeData.light(),
            home: const Scaffold(
              body: SingleChildScrollView(
                child: ProfileKarmaTab(
                  profile: UserProfile(
                    id: 'u1',
                    fullName: 'Asha',
                    muid: 'asha@mulearn',
                    karma: 1000,
                    isPublic: true,
                    joined: '2025-01-01',
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  Future<void> pump(
    WidgetTester tester,
    List<UserLogEntry> log, {
    Size size = const Size(420, 20000),
  }) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await show(tester, Future.value(log));
    await tester.pumpAndSettle();
  }

  /// How many ledger rows are built.
  int rows() => find.textContaining(RegExp(r'^Task \d+$')).evaluate().length;

  bool enabled(WidgetTester tester, String label) =>
      tester.widget<MuButton>(find.widgetWithText(MuButton, label)).onPressed !=
      null;

  Future<void> tap(WidgetTester tester, String label) async {
    await tester.tap(find.widgetWithText(MuButton, label));
    await tester.pumpAndSettle();
  }

  testWidgets('ten to a page, newest first; Newer and Older step through', (
    tester,
  ) async {
    await pump(tester, history(25));

    expect(rows(), 10);
    expect(find.text('Task 24'), findsOneWidget);
    expect(find.text('Task 15'), findsOneWidget);
    expect(find.text('Task 14'), findsNothing);
    expect(find.text('1–10 of 25'), findsOneWidget);
    expect(enabled(tester, 'Newer'), isFalse);
    expect(enabled(tester, 'Older'), isTrue);

    await tap(tester, 'Older');
    expect(rows(), 10);
    expect(find.text('Task 15'), findsNothing);
    expect(find.text('Task 14'), findsOneWidget);
    expect(find.text('Task 5'), findsOneWidget);
    expect(find.text('11–20 of 25'), findsOneWidget);
    expect(enabled(tester, 'Newer'), isTrue);

    // The last page holds what's left.
    await tap(tester, 'Older');
    expect(rows(), 5);
    expect(find.text('Task 4'), findsOneWidget);
    expect(find.text('Task 0'), findsOneWidget);
    expect(find.text('21–25 of 25'), findsOneWidget);
    expect(enabled(tester, 'Older'), isFalse);

    await tap(tester, 'Newer');
    expect(find.text('11–20 of 25'), findsOneWidget);
    expect(find.text('Task 14'), findsOneWidget);
  });

  testWidgets('the pager stays put, above the rows, on a short last page', (
    tester,
  ) async {
    await pump(tester, history(25));
    Offset pager() => tester.getTopLeft(find.widgetWithText(MuButton, 'Older'));
    final first = pager();
    expect(first.dy, lessThan(tester.getTopLeft(find.text('Task 24')).dy));

    await tap(tester, 'Older');
    expect(pager(), first);

    await tap(tester, 'Older'); // five rows
    expect(rows(), 5);
    expect(pager(), first);
  });

  testWidgets('on a phone scrolled to the end, a short last page keeps the '
      'pager put', (tester) async {
    // The history is the last thing on the profile's one scroll. A shorter
    // page there would pull the scroll position back and move the pager.
    await pump(tester, history(25), size: const Size(390, 844));
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -20000),
    );
    await tester.pumpAndSettle();
    Offset pager() => tester.getTopLeft(find.widgetWithText(MuButton, 'Older'));
    final first = pager();
    expect(first.dy, inInclusiveRange(0, 844 - 48), reason: 'on screen');

    await tap(tester, 'Older');
    expect(pager(), first);

    await tap(tester, 'Older'); // five rows
    expect(rows(), 5);
    expect(pager(), first);

    await tap(tester, 'Newer');
    expect(pager(), first);
  });

  testWidgets('a long history still builds one page', (tester) async {
    await pump(tester, history(1000));

    expect(rows(), 10);
    expect(find.text('Task 999'), findsOneWidget);
    expect(find.text('1–10 of 1,000'), findsOneWidget);
  });

  testWidgets('ten or fewer entries need no pager', (tester) async {
    await pump(tester, history(10));

    expect(rows(), 10);
    expect(find.widgetWithText(MuButton, 'Newer'), findsNothing);
    expect(find.widgetWithText(MuButton, 'Older'), findsNothing);
  });

  testWidgets('while the history loads, its card sketches the rows', (
    tester,
  ) async {
    await show(tester, Completer<List<UserLogEntry>>().future);
    await tester.pump();

    final card = find
        .ancestor(
          of: find.text('Karma history'),
          matching: find.byType(Container),
        )
        .first;
    expect(
      find.descendant(of: card, matching: find.byType(MuSkeletonBox)),
      findsWidgets,
    );
  });
}
