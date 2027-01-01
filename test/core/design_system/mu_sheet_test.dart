import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/feedback/mu_sheet.dart';
import 'package:mulearn_app/core/design_system/input/mu_button.dart';

Widget _host(Future<void> Function(BuildContext) open) => MaterialApp(
  home: Scaffold(
    body: Builder(
      builder: (context) => Center(
        child: TextButton(
          onPressed: () => open(context),
          child: const Text('open'),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('sheet shows its body and closes on a scrim tap', (tester) async {
    await tester.pumpWidget(
      _host(
        (context) => showMuSheet<void>(
          context,
          builder: (_) => MuSheetBody(
            eyebrow: 'One step',
            title: 'Sign in to register for IoT Build Night',
            body: "We'll bring you straight back here.",
            actions: [
              MuButton(
                label: 'Continue with Google',
                block: true,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('ONE STEP'), findsOneWidget);
    expect(
      find.text('Sign in to register for IoT Build Night'),
      findsOneWidget,
    );

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('Sign in to register for IoT Build Night'), findsNothing);
  });

  testWidgets('confirm resolves true on confirm, false on cancel', (
    tester,
  ) async {
    bool? result;
    await tester.pumpWidget(
      _host(
        (context) async => result = await showMuConfirm(
          context,
          title: 'Leave Pandas Saturdays?',
          body: "You'll lose your seat.",
          confirmLabel: 'Leave',
          destructive: true,
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave'));
    await tester.pumpAndSettle();
    expect(result, isTrue);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(result, isFalse);
  });

  testWidgets('a destructive confirm ignores scrim taps', (tester) async {
    await tester.pumpWidget(
      _host(
        (context) => showMuConfirm(
          context,
          title: 'Delete session?',
          confirmLabel: 'Delete',
          destructive: true,
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('Delete session?'), findsOneWidget);
  });

  testWidgets('a long confirm on a small phone with large text keeps its '
      'buttons on screen and scrolls its text', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    bool? result;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 640),
          textScaler: TextScaler.linear(2),
        ),
        child: _host(
          (context) async => result = await showMuConfirm(
            context,
            title: 'Delete this task?',
            body: '${List.filled(12, 'Its title is long.').join(' ')} The end.',
            confirmLabel: 'Delete',
            destructive: true,
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Delete').hitTestable(), findsOneWidget);
    expect(find.text('Cancel').hitTestable(), findsOneWidget);

    // The rest of the text is a drag away.
    final body = find.textContaining('The end.');
    final hidden = tester.getBottomLeft(body).dy;
    await tester.drag(find.text('Delete this task?'), const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(tester.getBottomLeft(body).dy, lessThan(hidden));
    expect(
      tester.getBottomLeft(body).dy,
      lessThanOrEqualTo(tester.getTopLeft(find.text('Cancel')).dy),
    );

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('sheet surface stays above viewInsets instead of filling below', (
    tester,
  ) async {
    // PR #222 review: MediaQueryData.size doesn't resize the test surface;
    // size it so the 300 px keyboard really starts at y=500.
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(400, 800),
          viewInsets: EdgeInsets.only(bottom: 300),
        ),
        child: _host(
          (context) => showMuSheet<void>(
            context,
            builder: (_) => const MuSheetBody(title: 'Above keyboard'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final rect = tester.getRect(
      find
          .ancestor(
            of: find.text('Above keyboard'),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(rect.bottom, lessThanOrEqualTo(500));
  });
}
