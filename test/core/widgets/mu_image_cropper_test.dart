import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/mu_image_cropper.dart';

/// #208: framing a cover or profile photo from a tab (Profile lives in the
/// shell's nested navigator) must cover the bottom nav, so it can't be seen
/// or tapped mid-crop.
void main() {
  testWidgets('the cropper opens above the tab shell and its bottom nav', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    var selected = <int>[];
    final router = GoRouter(
      initialLocation: '/you',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => Scaffold(
            extendBody: true,
            body: shell,
            bottomNavigationBar: MuNavCapsule(
              items: const [
                MuNavItem(icon: LucideIcons.home, label: 'Home'),
                MuNavItem(icon: LucideIcons.user, label: 'You'),
              ],
              currentIndex: shell.currentIndex,
              onSelect: (i) => selected = [...selected, i],
            ),
          ),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(path: '/home', builder: (_, _) => const SizedBox()),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/you',
                  builder: (context, _) => Scaffold(
                    body: Center(
                      child: Builder(
                        builder: (context) => TextButton(
                          onPressed: () => unawaited(
                            showMuImageCropper(
                              context,
                              bytes: Uint8List(0),
                              aspect: 3,
                              title: 'Adjust cover',
                            ),
                          ),
                          child: const Text('Change cover'),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MaterialApp.router(theme: MuThemeData.light(), routerConfig: router),
    );
    await tester.pumpAndSettle();
    expect(find.byType(MuNavCapsule).hitTestable(), findsOneWidget);
    final homeTab = tester.getCenter(find.bySemanticsLabel('Home'));

    await tester.tap(find.text('Change cover'));
    // The photo is still decoding (a loader runs), so pump past the
    // transition instead of settling.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Adjust cover'), findsOneWidget);
    // The shell (and its nav) is under an opaque root route now.
    expect(find.byType(MuNavCapsule).hitTestable(), findsNothing);
    // A tap where the Home tab was doesn't reach it.
    await tester.tapAt(homeTab);
    await tester.pump();
    expect(selected, isEmpty);

    // Cancel returns to the tab, nav back in place.
    await tester.tap(find.byTooltip('Cancel'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Adjust cover'), findsNothing);
    expect(find.byType(MuNavCapsule).hitTestable(), findsOneWidget);
  });
}
