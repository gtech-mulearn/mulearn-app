import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_load_more_footer.dart';

Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('shows the dots while the next page loads', (tester) async {
    await tester.pumpWidget(
      host(MuLoadMoreFooter(isLoading: true, error: null, onRetry: () {})),
    );

    expect(find.byType(MuDotsLoader), findsOneWidget);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('offers a retry after a failed page', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      host(
        MuLoadMoreFooter(
          isLoading: false,
          error: Exception('offline'),
          onRetry: () => retries++,
        ),
      ),
    );

    expect(find.text("Couldn't load more."), findsOneWidget);
    await tester.tap(find.widgetWithText(MuButton, 'Try again'));
    expect(retries, 1);
  });

  testWidgets("shows the note in the theme's ink, in dark mode too", (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MuThemeData.dark(),
        home: Scaffold(
          body: MuLoadMoreFooter(
            isLoading: false,
            error: Exception('offline'),
            onRetry: () {},
          ),
        ),
      ),
    );

    final note = tester.widget<Text>(find.text("Couldn't load more."));
    expect(note.style?.color, MuTheme.dark().colors.ink3);
  });
}
