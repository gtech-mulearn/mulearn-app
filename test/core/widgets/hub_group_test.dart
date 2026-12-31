import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/hub_group.dart';

/// A part of a workspace's home: a heading over its rows, or nothing at all.
void main() {
  HubRow row(
    String title, {
    IconData icon = LucideIcons.inbox,
    MuFeedTone tone = MuFeedTone.event,
    String? status,
    bool urgent = false,
    VoidCallback? onTap,
  }) => (
    icon: icon,
    tone: tone,
    title: title,
    caption: 'About $title',
    status: status,
    urgent: urgent,
    onTap: onTap ?? () {},
  );

  Future<void> pump(
    WidgetTester tester,
    List<HubRow> rows, {
    double width = 360,
  }) async {
    tester.view.physicalSize = Size(width * 3, 2400);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: HubGroup('Sessions', rows: rows)),
      ),
    );
  }

  testWidgets('a group with no rows shows nothing, heading included', (
    tester,
  ) async {
    await pump(tester, const []);

    expect(find.byType(MuSectionEyebrow), findsNothing);
    expect(find.byType(MuFeedGroup), findsNothing);
  });

  testWidgets('rows sit under the heading, and only the last has no line', (
    tester,
  ) async {
    await pump(tester, [
      row('Requests', tone: MuFeedTone.neutral),
      row('Availability', icon: LucideIcons.clock),
    ]);

    expect(
      tester.getBottomLeft(find.text('SESSIONS')).dy,
      lessThan(tester.getTopLeft(find.byType(MuFeedGroup)).dy),
    );
    final rows = tester.widgetList<MuFeedRow>(find.byType(MuFeedRow));
    expect(rows.map((r) => r.subject), ['Requests', 'Availability']);
    expect(rows.map((r) => r.divider), [true, false]);
    final icons = rows.map((r) => r.leading as MuFeedIcon);
    expect(icons.map((i) => (i.icon, i.tone)), [
      (LucideIcons.inbox, MuFeedTone.neutral),
      (LucideIcons.clock, MuFeedTone.event),
    ]);
    // Each says it opens something.
    expect(find.byIcon(LucideIcons.chevronRight), findsNWidgets(2));
  });

  testWidgets('a row stands out only when it is urgent', (tester) async {
    await pump(tester, [
      row('Requests', status: '3 waiting', urgent: true),
      row('Tasks', status: 'None waiting'),
    ]);

    final pill = tester.widget<MuPill>(find.byType(MuPill));
    expect(
      (pill.label, pill.tone, pill.icon),
      ('3 waiting', MuPillTone.warning, LucideIcons.bell),
    );
    expect(find.text('None waiting'), findsOneWidget);
    expect(
      tester.widgetList<MuFeedIcon>(find.byType(MuFeedIcon)).map((i) => i.tone),
      [MuFeedTone.pending, MuFeedTone.event],
    );
  });

  // Beside the status, the title needs a screen of 330 dp at normal text size.
  for (final (width, text, beside) in [
    (360.0, 1.0, true),
    (360.0, 1.1, false),
    (320.0, 1.0, false),
    (320.0, 0.85, true),
    (430.0, 1.3, true),
    (411.0, 1.3, false),
  ]) {
    testWidgets('$width dp wide, text ×$text: the status is '
        '${beside ? 'beside' : 'under'} the title', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = text;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pump(tester, [
        row('Requests', status: '3 waiting', urgent: true),
      ], width: width);

      expect(find.byType(MuPill), beside ? findsOneWidget : findsNothing);
      expect(
        find.text('About Requests · 3 waiting'),
        beside ? findsNothing : findsOneWidget,
      );
    });
  }

  // A longer one needs more room.
  for (final (status, room) in [
    ('Overdue', 330.0),
    ('Due Sat 2 Jan', 330.0),
    ('Was due yesterday', 362.0),
    ('Was due Mon 28 Dec', 370.0),
  ]) {
    testWidgets('“$status” is beside the title from $room dp on', (
      tester,
    ) async {
      for (final (width, beside) in [(room - 1, false), (room, true)]) {
        await pump(tester, [
          row('Monthly review', status: status, urgent: true),
          row('Tasks', status: 'New'),
        ], width: width);
        expect(
          find.widgetWithText(MuPill, status),
          beside ? findsOneWidget : findsNothing,
          reason: '$width dp',
        );
        expect(
          find.text('About Monthly review · $status'),
          beside ? findsNothing : findsOneWidget,
          reason: '$width dp',
        );
        // The row beside it goes by its own.
        expect(
          find.text('New'),
          width < 330 ? findsNothing : findsOneWidget,
          reason: '$width dp',
        );
      }
    });
  }

  testWidgets('large text moves the status under the title', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final semantics = tester.ensureSemantics();
    await pump(tester, [
      row('Requests', status: '3 waiting', urgent: true),
      row('Tasks'),
      (
        icon: LucideIcons.users,
        tone: MuFeedTone.event,
        title: 'Groups',
        caption: null,
        status: null,
        urgent: false,
        onTap: () {},
      ),
    ]);

    expect(find.byType(MuPill), findsNothing);
    expect(find.text('About Requests · 3 waiting'), findsOneWidget);
    expect(find.text('About Tasks'), findsOneWidget);
    expect(
      tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)).last.time,
      isNull,
      reason: 'nothing to say leaves no empty line',
    );
    expect(
      find.bySemanticsLabel('Requests, About Requests · 3 waiting'),
      findsOneWidget,
    );
    expect(
      tester.widget<MuFeedIcon>(find.byType(MuFeedIcon).first).tone,
      MuFeedTone.pending,
    );
    semantics.dispose();
  });

  testWidgets('a row opens on tap, and screen readers hear its status', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var opened = 0;
    await pump(tester, [
      row('Requests', status: '3 waiting', onTap: () => opened++),
    ]);

    await tester.tap(find.text('3 waiting'));
    expect(opened, 1);
    expect(
      find.bySemanticsLabel('Requests, About Requests, 3 waiting'),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
