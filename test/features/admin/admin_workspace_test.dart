import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin/presentation/screens/admin_workspace_screen.dart';

/// The Admin home (docs/admin-workspace.md): one grouped list of the tools
/// the user can use, each row opening its tool.
void main() {
  Future<void> pump(
    WidgetTester tester, {
    required Set<AdminTool> tools,
    int? waiting,
  }) async {
    final container = ProviderContainer(
      overrides: [
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: WorkspaceState.hidden,
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
            admin: tools.isEmpty ? WorkspaceState.hidden : WorkspaceState.open,
            adminTools: tools,
          ),
        ),
        approvalsWaitingProvider.overrideWith((ref) async => waiting),
      ],
    );
    addTearDown(container.dispose);
    final router = GoRouter(
      initialLocation: RoutePaths.admin,
      routes: [
        GoRoute(
          path: RoutePaths.admin,
          builder: (_, __) => const AdminWorkspaceScreen(),
        ),
        // Each tool's route answers with its path, to check where rows go.
        for (final (_, rows) in adminSections)
          for (final row in rows)
            GoRoute(
              path: row.route,
              builder: (_, __) => Text('opened ${row.route}'),
            ),
      ],
    );
    addTearDown(router.dispose);
    // Tall enough to build every row of the full list.
    tester.view.physicalSize = const Size(1080, 9000);
    addTearDown(tester.view.resetPhysicalSize);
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

  testWidgets('a verified Admin sees every section, Approvals on top', (
    tester,
  ) async {
    await pump(tester, tools: AdminTool.values.toSet());

    for (final heading in [
      'Directory',
      'Learning',
      'Rewards',
      'Outreach',
      'System',
    ]) {
      expect(find.text(heading.toUpperCase()), findsOneWidget, reason: heading);
    }
    for (final label in [
      'Approvals',
      'Members',
      'Organisations',
      'Interest groups',
      'Tasks',
      'Karma vouchers',
      'Achievements',
      'Announcements',
      'Push campaigns',
      'Short links',
      'Sent history',
      'Push settings',
      'Error log',
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    final approvalsY = tester.getTopLeft(find.text('Approvals')).dy;
    final membersY = tester.getTopLeft(find.text('Members')).dy;
    expect(approvalsY, lessThan(membersY));
  });

  testWidgets('a Fellow sees only their tools; empty headings are left out', (
    tester,
  ) async {
    await pump(
      tester,
      tools: {
        AdminTool.tasks,
        AdminTool.karmaVouchers,
        AdminTool.shortLinks,
        AdminTool.errorLog,
      },
    );

    for (final label in [
      'Tasks',
      'Karma vouchers',
      'Short links',
      'Error log',
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    for (final label in [
      'Approvals',
      'Members',
      'Interest groups',
      'Achievements',
      'Announcements',
      'Push settings',
    ]) {
      expect(find.text(label), findsNothing, reason: label);
    }
    expect(find.text('DIRECTORY'), findsNothing);
    expect(find.text('LEARNING'), findsOneWidget);
    expect(find.text('SYSTEM'), findsOneWidget);
  });

  testWidgets('a row opens its tool', (tester) async {
    await pump(tester, tools: {AdminTool.shortLinks});

    await tester.tap(find.text('Short links'));
    await tester.pumpAndSettle();
    expect(find.text('opened ${RoutePaths.adminShortLinks}'), findsOneWidget);
  });

  testWidgets('Approvals shows how many wait', (tester) async {
    await pump(tester, tools: {AdminTool.approvals}, waiting: 3);
    expect(find.text('3 waiting'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Approvals.*3 waiting')),
      findsOneWidget,
    );
  });

  testWidgets('Approvals with nothing waiting says so', (tester) async {
    await pump(tester, tools: {AdminTool.approvals}, waiting: 0);
    expect(find.text('None waiting'), findsOneWidget);
  });

  testWidgets('an unknown count shows nothing', (tester) async {
    await pump(tester, tools: {AdminTool.approvals});
    expect(find.textContaining('waiting'), findsNothing);
  });

  testWidgets('screen readers can open a row', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, tools: {AdminTool.errorLog});

    final row = find.bySemanticsLabel(RegExp('^Error log'));
    expect(
      tester
          .getSemantics(row)
          .getSemanticsData()
          .hasAction(SemanticsAction.tap),
      isTrue,
    );
    tester.semantics.tap(find.semantics.byLabel(RegExp('^Error log')));
    await tester.pumpAndSettle();
    expect(find.text('opened ${RoutePaths.adminErrorLog}'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('with no tools it says none are granted yet', (tester) async {
    await pump(tester, tools: {});
    expect(find.text('No admin tools yet'), findsOneWidget);
  });
}
