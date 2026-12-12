import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

import '../../support/focus_rings.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(
    body: Center(child: SizedBox(width: 340, child: child)),
  ),
);

bool _framed(WidgetTester tester) =>
    tester.widget<MuFieldChrome>(find.byType(MuFieldChrome)).focused;

/// A follow-up field whose clear button takes its date away.
class _FollowUp extends StatefulWidget {
  const _FollowUp();

  @override
  State<_FollowUp> createState() => _FollowUpState();
}

class _FollowUpState extends State<_FollowUp> {
  String? _date = 'Fri 27 Nov';

  @override
  Widget build(BuildContext context) => Column(
    children: [
      MuPickField(
        label: 'Follow up',
        value: _date,
        placeholder: 'No date',
        icon: LucideIcons.calendarPlus,
        onTap: () => setState(() => _date = 'Fri 27 Nov'),
        onClear: () => setState(() => _date = null),
        clearLabel: 'Clear follow-up date',
      ),
    ],
  );
}

void main() {
  testWidgets('Tab frames it as a focused field, Enter and Space open it, and '
      'so does a screen reader', (tester) async {
    keyboardHighlights();
    var opened = 0;
    await tester.pumpWidget(
      _host(
        MuPickField(
          label: 'Starts',
          value: 'Mon 7 Dec, 10:00 AM',
          icon: LucideIcons.calendar,
          onTap: () => opened++,
        ),
      ),
    );
    expect(_framed(tester), isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(_framed(tester), isTrue, reason: 'framed like a focused field');

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(opened, 2);

    tester.semantics.tap(find.semantics.byLabel('Starts, Mon 7 Dec, 10:00 AM'));
    expect(opened, 3, reason: 'a screen reader opens it');
  });

  testWidgets('a tap opens it without framing it', (tester) async {
    var opened = 0;
    await tester.pumpWidget(
      _host(
        MuPickField(
          label: 'Starts',
          value: null,
          icon: LucideIcons.calendar,
          onTap: () => opened++,
        ),
      ),
    );
    await tester.tap(find.text('Pick'));
    await focusMoved(tester);
    expect(opened, 1);
    expect(_framed(tester), isFalse);
  });

  testWidgets('it reads its label, then the value or the placeholder, then '
      'the error unless the placeholder already says it', (tester) async {
    await tester.pumpWidget(
      _host(
        const Column(
          children: [
            MuPickField(
              label: 'Ends',
              value: 'Mon 7 Dec, 9:00 AM',
              icon: LucideIcons.clock,
              onTap: _nothing,
              error: 'End after the start.',
            ),
            MuPickField(
              label: 'When',
              value: null,
              placeholder: 'Pick a date and time',
              icon: LucideIcons.calendarClock,
              onTap: _nothing,
              error: 'Pick a date and time',
            ),
          ],
        ),
      ),
    );

    expect(
      find.semantics.byLabel('Ends, Mon 7 Dec, 9:00 AM, End after the start.'),
      findsOne,
    );
    expect(find.semantics.byLabel('When, Pick a date and time'), findsOne);
  });

  testWidgets('an error makes it a live region, announced when the error '
      'appears', (tester) async {
    await tester.pumpWidget(
      _host(
        const Column(
          children: [
            MuPickField(
              label: 'Starts',
              value: 'Mon 7 Dec, 10:00 AM',
              icon: LucideIcons.calendar,
              onTap: _nothing,
            ),
            MuPickField(
              label: 'Ends',
              value: 'Mon 7 Dec, 9:00 AM',
              icon: LucideIcons.clock,
              onTap: _nothing,
              error: 'End after the start.',
            ),
            MuPickField(
              label: 'When',
              value: null,
              placeholder: 'Pick a date and time',
              icon: LucideIcons.calendarClock,
              onTap: _nothing,
              error: 'Pick a date and time',
            ),
          ],
        ),
      ),
    );
    SemanticsNode field(String label) =>
        find.semantics.byLabel(label).evaluate().single;

    expect(
      field('Starts, Mon 7 Dec, 10:00 AM'),
      isSemantics(isLiveRegion: false),
    );
    expect(
      field('Ends, Mon 7 Dec, 9:00 AM, End after the start.'),
      isSemantics(isLiveRegion: true),
    );
    expect(
      field('When, Pick a date and time'),
      isSemantics(isLiveRegion: true),
      reason: 'also when the placeholder already says it',
    );
  });

  testWidgets('a clear button is the next stop, and clearing hands the '
      'keyboard back to the field', (tester) async {
    keyboardHighlights();
    await tester.pumpWidget(_host(const _FollowUp()));

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(_framed(tester), isTrue);
    expect(ringsShown(tester), isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await focusMoved(tester);
    expect(ringsShown(tester), hasLength(1), reason: 'the clear button rings');
    expect(_framed(tester), isFalse, reason: 'the field leaves it the ring');

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await focusMoved(tester);
    expect(find.text('No date'), findsOneWidget);
    expect(find.byType(MuIconButton), findsNothing);
    expect(_framed(tester), isTrue, reason: 'the keyboard is back on it');
  });

  testWidgets('a screen reader clears it through an action on the field', (
    tester,
  ) async {
    await tester.pumpWidget(_host(const _FollowUp()));
    const clear = CustomSemanticsAction(label: 'Clear follow-up date');

    tester.semantics.performAction(
      find.semantics.byLabel('Follow up, Fri 27 Nov'),
      SemanticsAction.customAction,
      args: CustomSemanticsAction.getIdentifier(clear),
    );
    await tester.pump();
    expect(find.text('No date'), findsOneWidget);

    final field = find.semantics.byLabel('Follow up, No date');
    expect(
      field.evaluate().single.getSemanticsData().customSemanticsActionIds,
      anyOf(isNull, isEmpty),
      reason: 'nothing left to clear',
    );
  });
}

void _nothing() {}
