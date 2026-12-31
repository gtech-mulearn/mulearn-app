import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: SizedBox(width: 340, child: SingleChildScrollView(child: child)),
    ),
  ),
);

/// Shows focus highlights as a hardware keyboard does, for this test only.
void _keyboardHighlights() {
  final strategy = FocusManager.instance.highlightStrategy;
  FocusManager.instance.highlightStrategy =
      FocusHighlightStrategy.alwaysTraditional;
  addTearDown(() => FocusManager.instance.highlightStrategy = strategy);
}

/// Whether the field shows the kit's focused frame.
bool _framed(WidgetTester tester) =>
    tester.widget<MuFieldChrome>(find.byType(MuFieldChrome)).focused;

void main() {
  group('MuTextField', () {
    testWidgets('validates on submit, then re-validates as the person types', (
      tester,
    ) async {
      final form = GlobalKey<FormState>();
      await tester.pumpWidget(
        _host(
          Form(
            key: form,
            child: MuTextField(
              label: 'Email',
              help: "We'll send a code to verify it.",
              validator: (v) => (v ?? '').contains('@')
                  ? null
                  : 'Enter an email like you@college.edu.',
            ),
          ),
        ),
      );
      expect(find.text("We'll send a code to verify it."), findsOneWidget);

      form.currentState!.validate();
      await tester.pump();
      expect(find.text('Enter an email like you@college.edu.'), findsOneWidget);
      expect(
        find.text("We'll send a code to verify it."),
        findsNothing,
        reason: 'the error replaces the help',
      );

      await tester.enterText(find.byType(TextField), 'aysha@cet.ac.in');
      await tester.pump();
      expect(
        find.text('Enter an email like you@college.edu.'),
        findsNothing,
        reason: 'fixed while typing',
      );
      expect(
        find.text('aysha@cet.ac.in'),
        findsOneWidget,
        reason: 'never clears the text',
      );
    });

    testWidgets('a screen reader hears the label with the field, once, and '
        'the line under it after it', (tester) async {
      final handle = tester.ensureSemantics();
      Future<void> hears(MuTextField field, List<Matcher> stops) async {
        await tester.pumpWidget(
          _host(KeyedSubtree(key: UniqueKey(), child: field)),
        );
        expect(
          tester.semantics.simulatedAccessibilityTraversal(),
          stops,
          reason: field.label,
        );
      }

      await hears(
        const MuTextField(
          label: 'Remark',
          initialValue: 'Nearly done',
          help: 'Optional.',
        ),
        [
          isSemantics(label: 'Remark', value: 'Nearly done', isTextField: true),
          isSemantics(label: 'Optional.', isLiveRegion: false),
        ],
      );
      await hears(
        const MuTextField(label: 'Hours', hint: '7.5', error: 'Add hours.'),
        [
          isSemantics(label: 'Hours\n7.5', value: '', isTextField: true),
          isSemantics(label: 'Add hours.', isLiveRegion: true),
        ],
      );
      handle.dispose();
    });

    testWidgets('a server error shows until the text changes', (tester) async {
      await tester.pumpWidget(
        _host(const MuTextField(label: 'muid', error: 'This muid is taken.')),
      );
      expect(find.text('This muid is taken.'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'aysha2');
      await tester.pump();
      expect(find.text('This muid is taken.'), findsNothing);
    });

    testWidgets('a password can be shown and hidden', (tester) async {
      await tester.pumpWidget(
        _host(const MuTextField(label: 'Password', obscure: true)),
      );
      expect(
        tester.widget<TextField>(find.byType(TextField)).obscureText,
        isTrue,
      );
      await tester.tap(find.bySemanticsLabel('Show password'));
      await tester.pump();
      expect(
        tester.widget<TextField>(find.byType(TextField)).obscureText,
        isFalse,
      );
      expect(find.bySemanticsLabel('Hide password'), findsOneWidget);
    });
  });

  group('MuSelectField', () {
    final colleges = [
      for (final name in [
        'CET Trivandrum',
        'GEC Thrissur',
        'TKM Kollam',
        'MEC Kochi',
        'NIT Calicut',
        'SJC Palai',
        'RIT Kottayam',
        'MBCET Trivandrum',
      ])
        MuOption(name.split(' ').first.toLowerCase(), name),
    ];

    testWidgets('opens a searchable sheet and reports the pick', (
      tester,
    ) async {
      String? picked;
      MuOption? whole;
      await tester.pumpWidget(
        _host(
          MuSelectField(
            label: 'College',
            options: colleges,
            onChanged: (v) => picked = v,
            onPicked: (o) => whole = o,
          ),
        ),
      );
      expect(find.text('Select'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('College, Select'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'thrissur');
      await tester.pump();
      expect(find.text('CET Trivandrum'), findsNothing);
      await tester.tap(find.text('GEC Thrissur'));
      await tester.pumpAndSettle();

      expect(picked, 'gec');
      expect(whole, const MuOption('gec', 'GEC Thrissur'));
      expect(find.text('GEC Thrissur'), findsOneWidget);
    });

    testWidgets('a keyboard reaches it, frames it and opens it with Enter', (
      tester,
    ) async {
      _keyboardHighlights();
      String? picked;
      await tester.pumpWidget(
        _host(
          MuSelectField(
            label: 'College',
            options: colleges,
            onChanged: (v) => picked = v,
          ),
        ),
      );

      Focus.of(tester.element(find.text('Select'))).requestFocus();
      await tester.pump();
      await tester.pump(); // the frame follows a frame after the focus
      expect(_framed(tester), isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      await tester.tap(find.text('GEC Thrissur'));
      await tester.pumpAndSettle();
      expect(picked, 'gec');
    });

    testWidgets('a keyboard opens a multi-select with Space', (tester) async {
      _keyboardHighlights();
      List<MuOption>? picked;
      await tester.pumpWidget(
        _host(
          MuMultiSelectField(
            label: 'Colleges',
            options: colleges,
            selected: const [],
            onChanged: (v) => picked = v,
          ),
        ),
      );

      Focus.of(tester.element(find.text('Search and select'))).requestFocus();
      await tester.pump();
      await tester.pump();
      expect(_framed(tester), isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(find.text('GEC Thrissur'), findsOneWidget);
      expect(picked, isNull);
    });

    testWidgets('offers "not listed" when allowed', (tester) async {
      String? picked;
      await tester.pumpWidget(
        _host(
          MuSelectField(
            label: 'College',
            options: colleges.take(3).toList(),
            allowOther: true,
            onChanged: (v) => picked = v,
          ),
        ),
      );
      await tester.tap(find.bySemanticsLabel('College, Select'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Not listed? Add it'));
      await tester.pumpAndSettle();
      expect(picked, muOtherOptionValue);
    });

    testWidgets('an empty list says nothing is listed yet', (tester) async {
      await tester.pumpWidget(
        _host(
          MuSelectField(
            label: 'Community',
            options: const [],
            allowOther: true,
            onChanged: (_) {},
          ),
        ),
      );
      await tester.tap(find.bySemanticsLabel('Community, Select'));
      await tester.pumpAndSettle();

      expect(find.text('Nothing listed yet.'), findsOneWidget);
      expect(find.textContaining('Nothing matches'), findsNothing);
      expect(find.text('Not listed? Add it'), findsOneWidget);
    });

    testWidgets('validates inside a form', (tester) async {
      final form = GlobalKey<FormState>();
      await tester.pumpWidget(
        _host(
          Form(
            key: form,
            child: MuSelectField(
              label: 'College',
              options: colleges,
              onChanged: (_) {},
              validator: (v) =>
                  v == null ? 'Pick your college to continue.' : null,
            ),
          ),
        ),
      );
      expect(form.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Pick your college to continue.'), findsOneWidget);
      expect(
        find.semantics.byLabel(
          'College, Select, Pick your college to continue.',
        ),
        findsOne,
      );
    });

    testWidgets('reads its error after what it shows, and is announced when '
        'one appears', (tester) async {
      for (final error in [null, '', 'No longer listed.']) {
        await tester.pumpWidget(
          _host(
            Column(
              children: [
                MuSelectField(
                  label: 'College',
                  options: colleges,
                  value: 'gec',
                  onChanged: (_) {},
                  error: error,
                ),
                MuMultiSelectField(
                  label: 'Colleges',
                  options: colleges,
                  selected: colleges.take(2).toList(),
                  onChanged: (_) {},
                  error: error,
                ),
              ],
            ),
          ),
        );
        final told = error != null && error.isNotEmpty;
        for (final field in ['College, GEC Thrissur', 'Colleges, 2 selected']) {
          expect(
            find.semantics
                .byLabel(told ? '$field, $error' : field)
                .evaluate()
                .single,
            isSemantics(isButton: true, isLiveRegion: told, hasTapAction: true),
          );
        }
      }
    });

    testWidgets('a pick counts when the value changed behind the sheet', (
      tester,
    ) async {
      String? value = 'cet';
      late StateSetter set;
      await tester.pumpWidget(
        _host(
          StatefulBuilder(
            builder: (context, setState) {
              set = setState;
              return MuSelectField(
                label: 'College',
                options: colleges,
                value: value,
                onChanged: (v) => setState(() => value = v),
              );
            },
          ),
        ),
      );
      await tester.tap(find.bySemanticsLabel('College, CET Trivandrum'));
      await tester.pumpAndSettle();
      set(() => value = null);
      await tester.pumpAndSettle();
      await tester.tap(find.text('GEC Thrissur'));
      await tester.pumpAndSettle();

      expect(value, 'gec');
      expect(find.bySemanticsLabel('College, GEC Thrissur'), findsOneWidget);
    });

    testWidgets('a field that went away behind its sheet reports nothing', (
      tester,
    ) async {
      final reported = <Object?>[];
      for (final (label, done, field) in [
        (
          'College, Select',
          null,
          MuSelectField(
            label: 'College',
            options: colleges,
            onChanged: reported.add,
            onPicked: reported.add,
          ),
        ),
        (
          'Colleges, 0 selected',
          'Done (1 selected)',
          MuMultiSelectField(
            label: 'Colleges',
            options: colleges,
            selected: const [],
            onChanged: reported.add,
          ),
        ),
      ]) {
        await tester.pumpWidget(_host(field));
        await tester.tap(find.bySemanticsLabel(label));
        await tester.pumpAndSettle();
        await tester.pumpWidget(_host(const SizedBox()));
        await tester.tap(find.text('GEC Thrissur'));
        await tester.pump();
        if (done != null) await tester.tap(find.text(done));
        await tester.pumpAndSettle();

        expect(find.text('GEC Thrissur'), findsNothing, reason: label);
        expect(reported, isEmpty, reason: label);
      }
    });

    // The keyboard of the sheet's search can push the field that far away.
    testWidgets('in a lazy list, a pick counts though the field scrolled away '
        'behind its sheet', (tester) async {
      final reported = <Object?>[];
      for (final (label, done, field, pick) in [
        (
          'College, Select',
          null,
          MuSelectField(
            label: 'College',
            options: colleges,
            onChanged: reported.add,
          ),
          'gec',
        ),
        (
          'Colleges, 0 selected',
          'Done (1 selected)',
          MuMultiSelectField(
            label: 'Colleges',
            options: colleges,
            selected: const [],
            onChanged: reported.addAll,
          ),
          const MuOption('gec', 'GEC Thrissur'),
        ),
      ]) {
        final scroll = ScrollController();
        addTearDown(scroll.dispose);
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey(label),
            home: Scaffold(
              body: ListView(
                controller: scroll,
                children: [field, const SizedBox(height: 5000)],
              ),
            ),
          ),
        );
        await tester.tap(find.bySemanticsLabel(label));
        await tester.pumpAndSettle();
        scroll.jumpTo(3000);
        await tester.pumpAndSettle();
        await tester.tap(find.text('GEC Thrissur'));
        await tester.pump();
        if (done != null) await tester.tap(find.text(done));
        await tester.pumpAndSettle();

        expect(reported, [pick], reason: label);
        expect(
          find.byWidget(field, skipOffstage: false),
          findsNothing,
          reason: '$label: kept only while its sheet is open',
        );
        reported.clear();
      }
    });
  });

  testWidgets('MuOtpField completes on the last digit and takes a paste', (
    tester,
  ) async {
    String? done;
    await tester.pumpWidget(
      _host(
        MuOtpField(label: 'Code sent to you', onCompleted: (v) => done = v),
      ),
    );
    await tester.enterText(find.byType(TextField), '481');
    await tester.pump();
    expect(done, isNull);
    expect(find.text('4'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '481902');
    await tester.pump();
    expect(done, '481902');

    await tester.enterText(find.byType(TextField), '12a4567');
    await tester.pump();
    final text = tester
        .widget<TextField>(find.byType(TextField))
        .controller!
        .text;
    expect(text, '124567', reason: 'digits only, six at most');
  });

  group('selection controls', () {
    testWidgets('a switch row toggles from anywhere on the row', (
      tester,
    ) async {
      var on = false;
      await tester.pumpWidget(
        _host(
          StatefulBuilder(
            builder: (context, set) => MuSwitchTile(
              label: 'Task reviews',
              value: on,
              onChanged: (v) => set(() => on = v),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Task reviews'));
      await tester.pumpAndSettle();
      expect(on, isTrue);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Task reviews')),
        isSemantics(isToggled: true),
      );
    });

    testWidgets('a screen reader hears a row’s second line too', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          Column(
            children: [
              MuCheckboxTile(
                label: 'Build the search page',
                subtitle: 'Due today',
                value: true,
                onChanged: (_) {},
              ),
              MuSwitchTile(
                label: 'Reminders',
                subtitle: 'An hour before',
                value: false,
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Build the search page')),
        isSemantics(hint: 'Due today', isChecked: true),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Reminders')),
        isSemantics(hint: 'An hour before', isToggled: false),
      );
    });

    testWidgets('a keyboard reaches a switch row, rings it and flips it', (
      tester,
    ) async {
      _keyboardHighlights();
      var on = false;
      await tester.pumpWidget(
        _host(
          StatefulBuilder(
            builder: (context, set) => MuSwitchTile(
              label: 'Task reviews',
              value: on,
              onChanged: (v) => set(() => on = v),
            ),
          ),
        ),
      );

      Focus.of(tester.element(find.text('Task reviews'))).requestFocus();
      await tester.pump();
      await tester.pump(); // the ring follows a frame after the focus
      final ring = tester.widget<CustomPaint>(
        find
            .descendant(
              of: find.byType(MuFocusRing),
              matching: find.byType(CustomPaint),
            )
            .first,
      );
      expect(ring.foregroundPainter, isNotNull);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(on, isTrue);
    });

    testWidgets('radio cards pick one role', (tester) async {
      String? role = 'student';
      await tester.pumpWidget(
        _host(
          StatefulBuilder(
            builder: (context, set) => Column(
              children: [
                for (final r in ['student', 'mentor'])
                  MuRadioCard<String>(
                    value: r,
                    groupValue: role,
                    title: r == 'student' ? 'Student' : 'Mentor',
                    subtitle: r == 'student'
                        ? 'Learn and earn karma'
                        : 'Guide learners',
                    onChanged: (v) => set(() => role = v),
                  ),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.text('Mentor'));
      await tester.pumpAndSettle();
      expect(role, 'mentor');
      expect(
        tester.getSemantics(find.bySemanticsLabel('Mentor, Guide learners')),
        isSemantics(isChecked: true),
      );
      expect(
        tester.getSemantics(
          find.bySemanticsLabel('Student, Learn and earn karma'),
        ),
        isSemantics(isChecked: false),
      );
    });

    testWidgets('choice tile shows its state and reports taps', (tester) async {
      String? picked;
      await tester.pumpWidget(
        _host(
          Row(
            children: [
              for (final t in ['College', 'Community'])
                Expanded(
                  child: MuChoiceTile<String>(
                    value: t,
                    groupValue: 'College',
                    title: t,
                    icon: Icons.school,
                    onChanged: (v) => picked = v,
                  ),
                ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Community'));
      await tester.pumpAndSettle();
      expect(picked, 'Community');
      expect(
        tester.getSemantics(find.bySemanticsLabel('College')),
        isSemantics(isChecked: true, isInMutuallyExclusiveGroup: true),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Community')),
        isSemantics(isChecked: false),
      );
      expect(
        tester.getSize(find.byType(MuChoiceTile<String>).first).height,
        greaterThanOrEqualTo(48),
      );
    });

    testWidgets('a checklist toggles its steps', (tester) async {
      var items = const [
        MuChecklistItem('Build it', done: true),
        MuChecklistItem('Push it'),
      ];
      await tester.pumpWidget(
        _host(
          StatefulBuilder(
            builder: (context, set) => MuChecklist(
              items: items,
              onToggle: (i) => set(() {
                items = [
                  for (var j = 0; j < items.length; j++)
                    if (j == i)
                      MuChecklistItem(items[j].label, done: !items[j].done)
                    else
                      items[j],
                ];
              }),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Push it'));
      await tester.pump();
      expect(items[1].done, isTrue);
    });
  });

  testWidgets('loaders: skeleton waits 300ms; dots announce what is loading', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(const MuDelayed(child: MuSkeletonBox(width: 100))),
    );
    expect(find.byType(MuSkeletonBox), findsNothing);
    await tester.pump(const Duration(milliseconds: 320));
    expect(find.byType(MuSkeletonBox), findsOneWidget);

    await tester.pumpWidget(
      _host(const MuDotsLoader(label: 'Checking your code…')),
    );
    expect(find.bySemanticsLabel('Checking your code…'), findsOneWidget);
  });
}
