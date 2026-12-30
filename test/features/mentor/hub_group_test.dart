import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/hub_group.dart';

/// A part of the mentor hub: a heading over its rows, or nothing at all.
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

  Future<void> pump(WidgetTester tester, List<HubRow> rows) async {
    tester.view.physicalSize = const Size(1080, 2400);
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
      row('Tasks', status: '2 in review'),
    ]);

    final pill = tester.widget<MuPill>(find.byType(MuPill));
    expect((pill.label, pill.tone), ('3 waiting', MuPillTone.warning));
    expect(find.text('2 in review'), findsOneWidget);
    expect(
      tester.widgetList<MuFeedIcon>(find.byType(MuFeedIcon)).map((i) => i.tone),
      [MuFeedTone.pending, MuFeedTone.event],
    );
  });

  testWidgets('large text moves the status under the title', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final semantics = tester.ensureSemantics();
    await pump(tester, [
      row('Requests', status: '3 waiting', urgent: true),
      row('Tasks'),
    ]);

    expect(find.byType(MuPill), findsNothing);
    expect(find.text('About Requests · 3 waiting'), findsOneWidget);
    expect(find.text('About Tasks'), findsOneWidget);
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
