import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _host(Widget child, {TextScaler scaler = TextScaler.noScaling}) =>
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(size: const Size(360, 800), textScaler: scaler),
        child: Scaffold(
          body: Center(child: SizedBox(width: 320, child: child)),
        ),
      ),
    );

void main() {
  testWidgets('a door shows its place and opens it', (tester) async {
    var opened = 0;
    await tester.pumpWidget(
      _host(
        MuDoorCard(
          icon: LucideIcons.users,
          tone: IgCategory.maker,
          title: 'Members',
          subtitle: 'Find a member, change their roles',
          onTap: () => opened++,
        ),
      ),
    );

    expect(find.text('Members'), findsOneWidget);
    expect(find.text('Find a member, change their roles'), findsOneWidget);
    // The well is the tone's printed colour.
    final context = tester.element(find.byType(MuDoorCard));
    final c = context.mu.colors;
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Container &&
            w.decoration is BoxDecoration &&
            (w.decoration! as BoxDecoration).color ==
                MuTones.forIgCategory(c, IgCategory.maker),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    expect(opened, 1);
  });

  testWidgets('screen readers hear one button and can open it', (tester) async {
    final semantics = tester.ensureSemantics();
    var opened = 0;
    await tester.pumpWidget(
      _host(
        MuDoorCard(
          icon: LucideIcons.bug,
          title: 'Error log',
          subtitle: 'Recent backend errors',
          onTap: () => opened++,
        ),
      ),
    );

    final door = find.bySemanticsLabel('Error log, Recent backend errors');
    expect(door, findsOneWidget);
    expect(
      tester
          .getSemantics(door)
          .getSemanticsData()
          .hasAction(SemanticsAction.tap),
      isTrue,
    );
    tester.semantics.tap(
      find.semantics.byLabel('Error log, Recent backend errors'),
    );
    expect(opened, 1);
    semantics.dispose();
  });

  testWidgets('a long summary keeps to one line at twice the text size', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        MuDoorCard(
          icon: LucideIcons.history,
          title: 'Sent history',
          subtitle: 'Who sent which announcement or push, and to whom',
          onTap: () {},
        ),
        scaler: const TextScaler.linear(2),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
