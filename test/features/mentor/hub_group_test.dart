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
    VoidCallback? onTap,
  }) => (
    icon: icon,
    tone: tone,
    title: title,
    caption: 'About $title',
    status: status == null ? null : Text(status),
    statusLabel: status,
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
      row('Requests', tone: MuFeedTone.pending),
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
      (LucideIcons.inbox, MuFeedTone.pending),
      (LucideIcons.clock, MuFeedTone.event),
    ]);
    // Each says it opens something.
    expect(find.byIcon(LucideIcons.chevronRight), findsNWidgets(2));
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
