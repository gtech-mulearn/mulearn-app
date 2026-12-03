import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// PR #167 review: the paged audience picker shows only results for what is
/// typed, pages only the query on screen, and shows a failed search.
void main() {
  late List<({String query, int page, String? after})> calls;
  late List<Completer<MuOptionPage>> replies;

  Future<MuOptionPage> fetch(String query, int page, String? after) {
    calls.add((query: query, page: page, after: after));
    final c = Completer<MuOptionPage>();
    replies.add(c);
    return c.future;
  }

  MuOptionPage page(String prefix, {bool next = false}) => MuOptionPage(
    [for (var i = 1; i <= 3; i++) MuOption('$prefix$i', '$prefix item $i')],
    hasNext: next,
    nextCursor: next ? '${prefix}cursor' : null,
  );

  setUp(() {
    calls = [];
    replies = [];
  });

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.light(),
        home: Scaffold(
          body: MuMultiSelectField(
            label: 'People',
            selected: const [],
            onChanged: (_) {},
            searchPaged: fetch,
          ),
        ),
      ),
    );
    await tester.tap(find.text('Search and select'));
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField).last, text);
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('a reply for text that was cleared is dropped', (tester) async {
    await open(tester);
    replies.single.complete(page('all'));
    await tester.pump();

    await type(tester, 'a');
    expect(calls.last.query, 'a');
    await type(tester, '');
    replies.last.complete(page('a'));
    await tester.pump();

    expect(find.text('all item 1'), findsOneWidget);
    expect(find.text('a item 1'), findsNothing);
  });

  testWidgets('Load more pages the query on screen, not new text', (
    tester,
  ) async {
    await open(tester);
    replies.single.complete(page('all', next: true));
    await tester.pumpAndSettle();

    // New text typed, its search not sent yet: no page 2 for it.
    await tester.enterText(find.byType(TextField).last, 'b');
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.widgetWithText(MuButton, 'Load more'));
    await tester.pump();
    expect(calls.where((c) => c.page == 2), isEmpty);

    // Back to the text on screen: page 2 of that query, with its cursor.
    await tester.enterText(find.byType(TextField).last, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.widgetWithText(MuButton, 'Load more'));
    await tester.pump();
    expect(calls.last, (query: '', page: 2, after: 'allcursor'));
  });

  testWidgets('a failed search is shown even with older rows loaded', (
    tester,
  ) async {
    await open(tester);
    replies.single.complete(page('all'));
    await tester.pump();

    await type(tester, 'zz');
    replies.last.completeError(StateError('offline'));
    await tester.pump();

    expect(
      find.text("Couldn't search. Check your connection and try again."),
      findsOneWidget,
    );
    expect(find.text('all item 1'), findsNothing);

    await tester.tap(find.widgetWithText(MuButton, 'Try again'));
    await tester.pump();
    expect(calls.last.query, 'zz');
  });

  testWidgets('a failed next page says so and Try again asks for it', (
    tester,
  ) async {
    await open(tester);
    replies.single.complete(page('all', next: true));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(MuButton, 'Load more'));
    await tester.pump();
    replies.last.completeError(StateError('offline'));
    await tester.pump();

    expect(find.text("Couldn't load more."), findsOneWidget);
    expect(find.text('all item 1'), findsOneWidget, reason: 'rows stay');
    await tester.tap(find.widgetWithText(MuButton, 'Try again'));
    await tester.pump();
    expect(calls.last, (query: '', page: 2, after: 'allcursor'));
    expect(find.text("Couldn't load more."), findsNothing);
  });
}
