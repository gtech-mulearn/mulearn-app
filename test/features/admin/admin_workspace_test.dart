import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/admin/approvals_count.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin/presentation/screens/admin_workspace_screen.dart';

/// The Admin home (docs/admin-workspace.md), built like Home: Approvals as
/// the one slab, then a section title per heading and a door per tool the
/// user can use, each opening its tool.
void main() {
  Future<void> pump(
    WidgetTester tester, {
    required Set<AdminTool> tools,
    int? waiting,
    TextScaler scaler = TextScaler.noScaling,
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
        // Each tool's route answers with its path, to check where doors go.
        for (final row in [
          adminApprovals,
          for (final section in adminSections) ...section.rows,
        ])
          GoRoute(
            path: row.route,
            builder: (_, __) => Text('opened ${row.route}'),
          ),
      ],
    );
    addTearDown(router.dispose);
    // A 360dp phone, tall enough to build every door of the full list.
    tester.view.physicalSize = const Size(1080, 9000);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      // Keyed by its container: a test that pumps again gets a new scope.
      // A scope only registers with the container it was created with, so
      // reusing it would leave the new container to clean up on a timer
      // that outlives the test.
      UncontrolledProviderScope(
        key: ObjectKey(container),
        container: container,
        child: MaterialApp.router(
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: scaler),
            child: child!,
          ),
        ),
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
      expect(find.text(heading), findsOneWidget, reason: heading);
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
    // Approvals is the slab; every other tool is a door.
    expect(find.byType(MuSlab), findsOneWidget);
    expect(find.byType(MuDoorCard), findsNWidgets(12));
    final approvalsY = tester.getTopLeft(find.text('Approvals')).dy;
    final membersY = tester.getTopLeft(find.text('Members')).dy;
    expect(approvalsY, lessThan(membersY));
  });

  testWidgets('each heading has its own colour, shared by its doors', (
    tester,
  ) async {
    expect(
      adminSections.map((s) => s.tone).toSet(),
      hasLength(adminSections.length),
    );

    await pump(tester, tools: AdminTool.values.toSet());
    for (final section in adminSections) {
      for (final row in section.rows) {
        final door = tester.widget<MuDoorCard>(
          find.ancestor(
            of: find.text(row.label),
            matching: find.byType(MuDoorCard),
          ),
        );
        expect(door.tone, section.tone, reason: row.label);
      }
    }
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
    // No Approvals, so no slab.
    expect(find.byType(MuSlab), findsNothing);
    expect(find.text('Directory'), findsNothing);
    expect(find.text('Learning'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);
  });

  testWidgets('a door opens its tool', (tester) async {
    await pump(tester, tools: {AdminTool.shortLinks});

    await tester.tap(find.text('Short links'));
    await tester.pumpAndSettle();
    expect(find.text('opened ${RoutePaths.adminShortLinks}'), findsOneWidget);
  });

  testWidgets('the Approvals slab and its button open Approvals', (
    tester,
  ) async {
    await pump(tester, tools: {AdminTool.approvals}, waiting: 3);

    await tester.tap(find.text('Review requests'));
    await tester.pumpAndSettle();
    expect(find.text('opened ${RoutePaths.adminApprovals}'), findsOneWidget);

    await pump(tester, tools: {AdminTool.approvals}, waiting: 3);
    await tester.tap(find.text('Approvals'));
    await tester.pumpAndSettle();
    expect(find.text('opened ${RoutePaths.adminApprovals}'), findsOneWidget);
  });

  testWidgets('Approvals shows how many wait', (tester) async {
    await pump(tester, tools: {AdminTool.approvals}, waiting: 2030);
    expect(find.text('2,030 waiting'), findsOneWidget);
    expect(find.text('Review requests'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Approvals, 2,030 waiting')),
      findsOneWidget,
    );
  });

  testWidgets('Approvals with nothing waiting says so', (tester) async {
    await pump(tester, tools: {AdminTool.approvals}, waiting: 0);
    expect(find.text('None waiting'), findsOneWidget);
    expect(find.text('Open approvals'), findsOneWidget);
  });

  testWidgets('an unknown count shows nothing', (tester) async {
    await pump(tester, tools: {AdminTool.approvals});
    expect(find.textContaining('waiting'), findsNothing);
    expect(find.text('Open approvals'), findsOneWidget);
  });

  testWidgets('screen readers can open a door and the slab', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, tools: {AdminTool.approvals, AdminTool.errorLog});

    for (final (label, route) in [
      ('^Error log, Recent backend errors', RoutePaths.adminErrorLog),
      ('^Approvals', RoutePaths.adminApprovals),
    ]) {
      final node = find.bySemanticsLabel(RegExp(label));
      expect(
        tester
            .getSemantics(node)
            .getSemanticsData()
            .hasAction(SemanticsAction.tap),
        isTrue,
        reason: label,
      );
      tester.semantics.tap(find.semantics.byLabel(RegExp(label)));
      await tester.pumpAndSettle();
      expect(find.text('opened $route'), findsOneWidget, reason: label);
      await pump(tester, tools: {AdminTool.approvals, AdminTool.errorLog});
    }
    semantics.dispose();
  });

  testWidgets('every tool fits a 360dp phone at twice the text size', (
    tester,
  ) async {
    await pump(
      tester,
      tools: AdminTool.values.toSet(),
      waiting: 2030,
      scaler: const TextScaler.linear(2),
    );
    expect(tester.takeException(), isNull);
    // The last door too, built once scrolled to.
    await tester.scrollUntilVisible(find.text('Error log'), 300);
    expect(tester.takeException(), isNull);
  });

  testWidgets('with no tools it says none are granted yet', (tester) async {
    await pump(tester, tools: {});
    expect(find.text('No admin tools yet'), findsOneWidget);
  });
}
