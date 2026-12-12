import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _host(Widget child) => MaterialApp(
  theme: ThemeData(extensions: [MuTheme.light()]),
  home: Scaffold(body: ListView(children: [child])),
);

void main() {
  testWidgets('a row opens from its screen reader label', (tester) async {
    final handle = tester.ensureSemantics();
    var opened = 0;
    await tester.pumpWidget(
      _host(
        MuFeedRow(
          leading: const MuFeedIcon(LucideIcons.inbox),
          subject: 'Approvals',
          body: 'Requests waiting for a decision',
          trailingLabel: '3 waiting',
          onTap: () => opened++,
        ),
      ),
    );

    const label = 'Approvals, Requests waiting for a decision, 3 waiting';
    expect(find.bySemanticsLabel(label), findsOneWidget);
    tester.semantics.tap(find.semantics.byLabel(label));
    expect(opened, 1);
    handle.dispose();
  });

  testWidgets('a row with actions reads its text once, then the actions', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    var opened = 0;
    var approved = 0;
    await tester.pumpWidget(
      _host(
        MuFeedRow(
          leading: const MuAvatar(name: 'Test Learner', size: MuSizes.avatarMd),
          subject: 'Test Learner',
          body: 'asked for the Enabler role',
          time: '2h ago',
          trailing: const MuFeedAmount('+50'),
          trailingLabel: '50 karma',
          onTap: () => opened++,
          actions: [
            MuButton(label: 'Approve', onPressed: () => approved++),
            MuButton(label: 'Reject', onPressed: () {}),
          ],
        ),
      ),
    );

    const label = 'Test Learner, asked for the Enabler role, 2h ago, 50 karma';
    final row = tester.getSemantics(find.byType(MuFeedRow));
    expect(row.label, label);
    final children = <String>[];
    row.visitChildren((child) {
      children.add(child.label);
      return true;
    });
    expect(children, ['Approve', 'Reject']);
    expect(find.bySemanticsLabel(RegExp('^2h ago')), findsNothing);
    expect(find.bySemanticsLabel(RegExp(r'^\+50')), findsNothing);

    // A double tap on the row opens it; it never approves.
    tester.semantics.tap(find.semantics.byLabel(label));
    expect((opened, approved), (1, 0));
    handle.dispose();
  });

  testWidgets('a row says what its leading shows, even with actions', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _host(
        const MuFeedRow(
          leading: Column(children: [Text('10:00 AM'), Text('11:00 AM')]),
          leadingLabel: '10:00 AM to 11:00 AM',
          subject: 'Flutter basics',
          time: 'Online',
          actions: [MuPill('Live now')],
        ),
      ),
    );

    final row = tester.getSemantics(find.byType(MuFeedRow));
    expect(row.label, '10:00 AM to 11:00 AM, Flutter basics, Online');
    // Said once, in the row's label.
    expect(find.bySemanticsLabel('10:00 AM'), findsNothing);
    handle.dispose();
  });
}
