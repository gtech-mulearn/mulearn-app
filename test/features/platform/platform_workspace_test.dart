import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/platform/presentation/screens/platform_workspace_screen.dart';

/// The Platform workspace is the way in to every platform tool, the team
/// workspace included (PR #167 review: it had no in-app path).
void main() {
  Future<void> pump(WidgetTester tester, {required bool team}) async {
    final container = ProviderContainer(
      overrides: [
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            platform: WorkspaceState.open,
            pushAdmin: WorkspaceState.open,
            team: team ? WorkspaceState.open : WorkspaceState.hidden,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: '/platform',
      routes: [
        GoRoute(
          path: '/platform',
          builder: (_, __) => const PlatformWorkspaceScreen(),
        ),
        GoRoute(path: '/team', builder: (_, __) => const Text('team home')),
        GoRoute(
          path: '/platform/notifications',
          builder: (_, __) => const Text('push admin'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets('with team access, a Team row opens the team workspace', (
    tester,
  ) async {
    await pump(tester, team: true);

    final row = find.bySemanticsLabel(
      'Team: announcements, campaigns and activity',
    );
    expect(row, findsOneWidget);
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.text('team home'), findsOneWidget);
  });

  testWidgets('without team access there is no Team row', (tester) async {
    await pump(tester, team: false);

    expect(
      find.bySemanticsLabel('Team: announcements, campaigns and activity'),
      findsNothing,
    );
    expect(find.bySemanticsLabel('Notifications'), findsOneWidget);
  });

  testWidgets('screen readers can open a row', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, team: true);

    final row = find.bySemanticsLabel(
      'Team: announcements, campaigns and activity',
    );
    expect(
      tester
          .getSemantics(row)
          .getSemanticsData()
          .hasAction(SemanticsAction.tap),
      isTrue,
    );
    tester.semantics.tap(
      find.semantics.byLabel('Team: announcements, campaigns and activity'),
    );
    await tester.pumpAndSettle();
    expect(find.text('team home'), findsOneWidget);
    semantics.dispose();
  });
}
