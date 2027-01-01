import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/widgets/hub_section.dart';

class _Question extends Notifier<int> {
  @override
  int build() => 0;

  void next() => state++;
}

/// A part of a workspace's home with the first few of something.
void main() {
  const down = ApiException(message: 'Down.', kind: ApiErrorKind.server);
  late int opened;
  late int retried;

  /// How many there are: each time it loads, the next answer.
  late List<FutureOr<int> Function()> answers;
  final question = NotifierProvider<_Question, int>(_Question.new);
  final count = FutureProvider<int>((ref) {
    ref.watch(question);
    return answers.removeAt(0)();
  }, retry: (_, _) => null);

  setUp(() => (opened, retried) = (0, 0));

  /// Shows the section for the first of [replies].
  Future<ProviderContainer> pump(
    WidgetTester tester,
    List<FutureOr<int> Function()> replies,
  ) async {
    answers = [...replies];
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: ThemeData(extensions: [MuTheme.light()]),
          home: Scaffold(
            // As on the page: a list reads the parts of an item together.
            body: ListView(
              children: [
                Consumer(
                  builder: (_, ref, _) => HubSection(
                    'Top interns',
                    action: 'Full board',
                    onAction: () => opened++,
                    value: ref.watch(count),
                    onRetry: () => retried++,
                    builder: (count) => MuEmptyLine('$count of them'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return container;
  }

  testWidgets('has what there is, and the way to all of it', (tester) async {
    await pump(tester, [() => 3]);
    expect(find.text('TOP INTERNS'), findsOneWidget);
    expect(find.text('3 of them'), findsOneWidget);
    expect(find.byType(MuDotsLoader), findsNothing);
    expect(find.text('Retry'), findsNothing);

    await tester.tap(find.text('Full board'));
    expect((opened, retried), (1, 0));
  });

  testWidgets('loads, and the way to all of it is there meanwhile', (
    tester,
  ) async {
    await pump(tester, [() => Completer<int>().future]);
    expect(find.byType(MuDotsLoader), findsOneWidget);
    expect(find.text('TOP INTERNS'), findsOneWidget);

    await tester.tap(find.text('Full board'));
    expect(opened, 1);
  });

  testWidgets('says what went wrong, and offers a Retry', (tester) async {
    await pump(tester, [() => throw down]);
    expect(find.text('Down.'), findsOneWidget);
    expect(find.byType(MuDotsLoader), findsNothing);
    expect(find.text('Full board'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    expect((opened, retried), (0, 1));
  });

  for (final (what, load) in <(String, void Function(ProviderContainer))>[
    ('loads again', (container) => container.invalidate(count)),
    (
      'loads for something else',
      (container) => container.read(question.notifier).next(),
    ),
  ]) {
    testWidgets('keeps what is there while it $what, or can’t', (tester) async {
      Future<void> isStillThere() async {
        // What has changed arrives in the first, and is drawn in the second.
        await tester.pump();
        await tester.pump();
        expect(find.text('3 of them'), findsOneWidget);
        expect(find.byType(MuDotsLoader), findsNothing);
        expect(find.text('Retry'), findsNothing);
      }

      final second = Completer<int>();
      final container = await pump(tester, [() => 3, () => second.future]);
      load(container);
      await isStillThere();
      expect(container.read(count).isLoading, isTrue);
      second.completeError(down);
      await isStillThere();
      expect(container.read(count).hasError, isTrue);
    });
  }

  for (final (what, reply, rest) in [
    ('there', () => 3, ['3 of them']),
    ('missing', () => throw down, ['Down.', 'Retry']),
  ]) {
    testWidgets('a screen reader goes over what is $what part by part', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, [reply]);
      expect(
        [
          for (final node in tester.semantics.simulatedAccessibilityTraversal())
            node.label,
        ],
        ['TOP INTERNS', 'Full board', ...rest],
      );
      semantics.dispose();
    });
  }
}
