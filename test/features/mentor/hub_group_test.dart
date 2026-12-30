import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/hub_group.dart';

/// A part of the mentor hub: a heading over its rows, or nothing at all.
void main() {
  HubRow row(String title, {String? status, VoidCallback? onTap}) => (
    icon: LucideIcons.inbox,
    tone: MuFeedTone.event,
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
    await pump(tester, [row('Requests'), row('Availability')]);

    expect(find.text('SESSIONS'), findsOneWidget);
    expect(
      tester
          .widgetList<MuFeedRow>(find.byType(MuFeedRow))
          .map((r) => r.divider),
      [true, false],
    );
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
