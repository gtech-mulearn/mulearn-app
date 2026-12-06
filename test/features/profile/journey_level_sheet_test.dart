import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/journey_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// #250: some levels list 60+ tasks. Their sheet searches by name and
/// hashtag, filters All / Pending / Done, and lists lazily with a visible
/// scrollbar; short levels stay a plain list.
void main() {
  Map<String, dynamic> task(int i, {required bool done}) => {
    'task_name': 'Task number $i',
    'active': true,
    'completed': done,
    'karma': 10,
    'hashtag': '#tag-$i',
  };

  Future<void> pump(
    WidgetTester tester, {
    int count = 60,
    Size size = const Size(1080, 2340),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
      'GET /api/v1/dashboard/profile/ig-edit/': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': <Object>[],
      }),
      'GET /api/v1/dashboard/profile/get-user-levels/': (_) =>
          FakeResponse(200, {
            'hasError': false,
            'statusCode': 200,
            'message': {'general': <String>[]},
            'response': [
              {
                'name': 'lvl1',
                'karma': 200,
                'tasks': [
                  // Every third task is done.
                  for (var i = 1; i <= count; i++) task(i, done: i % 3 == 0),
                ],
              },
            ],
          }),
    });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => const JourneyScreen())],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          theme: MuThemeData.light(),
          routerConfig: router,
        ),
      ),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.ensureVisible(find.text('Level 1').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Level 1').last);
    await tester.pumpAndSettle();
  }

  int rows() =>
      find.textContaining(RegExp(r'^Task number \d+$')).evaluate().length;

  testWidgets('a long level lists lazily, with a scrollbar, at 360dp', (
    tester,
  ) async {
    await pump(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(MuSearchField), findsOneWidget);
    expect(find.byType(MuFilterChip), findsNWidgets(3));
    final scrollbar = tester.widget<Scrollbar>(find.byType(Scrollbar));
    expect(scrollbar.thumbVisibility, isTrue);
    final list = tester.widget<ListView>(
      find.descendant(
        of: find.byType(Scrollbar),
        matching: find.byType(ListView),
      ),
    );
    expect(list.shrinkWrap, isFalse);
    expect(list.controller, same(scrollbar.controller));
    // Only what fits is built, not all 60 rows.
    expect(rows(), lessThan(30));
    // The sheet leaves some of the page in view.
    final sheetTop = tester.getTopLeft(find.byType(MuSearchField)).dy;
    expect(sheetTop, greaterThan(780 * (1 - 0.85)));
  });

  testWidgets('search narrows by name or hashtag, any case', (tester) async {
    await pump(tester);

    await tester.enterText(find.byType(TextField), 'NUMBER 4');
    await tester.pumpAndSettle();
    // 4 and 40 to 49.
    expect(rows(), 11);

    await tester.enterText(find.byType(TextField), '#TAG-57');
    await tester.pumpAndSettle();
    expect(find.text('Task number 57'), findsOneWidget);
    expect(rows(), 1);

    await tester.enterText(find.byType(TextField), 'nothing like this');
    await tester.pumpAndSettle();
    expect(rows(), 0);
    expect(find.text('No tasks match'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Done and Pending filter, with the search', (tester) async {
    await pump(tester);

    await tester.tap(find.widgetWithText(MuFilterChip, 'Done'));
    await tester.pumpAndSettle();
    expect(find.text('Task number 3'), findsOneWidget);
    expect(find.text('Task number 1'), findsNothing);
    expect(find.text('Task number 2'), findsNothing);

    await tester.enterText(find.byType(TextField), 'number 1');
    await tester.pumpAndSettle();
    // Done ones among 1 and 10 to 19: 12, 15, 18.
    expect(rows(), 3);

    await tester.tap(find.widgetWithText(MuFilterChip, 'Pending'));
    await tester.pumpAndSettle();
    // Pending ones among 1 and 10 to 19: the other 8.
    expect(rows(), 8);
    expect(find.text('Task number 12'), findsNothing);

    await tester.tap(find.widgetWithText(MuFilterChip, 'All'));
    await tester.pumpAndSettle();
    expect(rows(), 11);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the keyboard pushes the list up instead of covering it', (
    tester,
  ) async {
    await pump(tester);
    await tester.showKeyboard(find.byType(TextField));
    tester.view.viewInsets = const FakeViewPadding(bottom: 300 * 3);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    final list = find.descendant(
      of: find.byType(Scrollbar),
      matching: find.byType(ListView),
    );
    expect(tester.getBottomLeft(list).dy, lessThanOrEqualTo(780 - 300));
    expect(rows(), greaterThan(0));
  });

  testWidgets('landscape with the keyboard up: everything scrolls, uncut', (
    tester,
  ) async {
    // 780 x 360dp, then a 220dp keyboard.
    await pump(tester, size: const Size(2340, 1080));
    await tester.tap(find.byType(TextField));
    tester.view.viewInsets = const FakeViewPadding(bottom: 220 * 3);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'task');
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    // The field kept its focus, so the keyboard stays up.
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);
    // The controls fill the little room left; the tasks scroll up under
    // them, all in one scroll.
    final sheet = find.byType(CustomScrollView);
    await tester.drag(sheet, const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(rows(), greaterThan(0));
    expect(field.focusNode.hasFocus, isTrue);

    // And the header comes back at the top.
    await tester.drag(sheet, const Offset(0, 2000));
    await tester.pumpAndSettle();
    final header = tester.getRect(find.text('60 TASKS · 20 DONE'));
    expect(header.top, greaterThanOrEqualTo(0));
    expect(header.bottom, lessThanOrEqualTo(360 - 220));
  });

  testWidgets('a short level stays a plain list', (tester) async {
    await pump(tester, count: 5);

    expect(find.byType(MuSearchField), findsNothing);
    expect(find.byType(MuFilterChip), findsNothing);
    expect(rows(), 5);
  });
}
