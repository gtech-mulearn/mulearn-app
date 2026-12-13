import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/material_pages.dart';

void main() {
  GoRouter router() => GoRouter(
    initialLocation: '/home',
    routes: withMaterialPages([
      GoRoute(
        path: '/detail',
        builder: (_, _) => const Scaffold(body: Text('Detail')),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => Scaffold(body: shell),
        branches: [
          StatefulShellBranch(
            routes: withMaterialPages([
              GoRoute(
                path: '/home',
                builder: (_, _) => const Scaffold(body: Text('Home')),
              ),
            ]),
          ),
        ],
      ),
    ]),
  );

  Future<void> swipeFromLeftEdge(WidgetTester tester) async {
    final gesture = await tester.startGesture(const Offset(5, 300));
    await gesture.moveBy(const Offset(20, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(500, 0));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
  }

  testWidgets('a pushed screen swipes back from the left edge on iOS', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final r = router();
    await tester.pumpWidget(MaterialApp.router(routerConfig: r));

    unawaited(r.push('/detail'));
    await tester.pumpAndSettle();
    expect(find.text('Detail'), findsOneWidget);
    expect(
      ModalRoute.of(tester.element(find.text('Detail'))),
      isA<PageRoute<void>>(),
    );

    await swipeFromLeftEdge(tester);
    expect(find.text('Detail'), findsNothing);
    expect(find.text('Home'), findsOneWidget);
  });
}
