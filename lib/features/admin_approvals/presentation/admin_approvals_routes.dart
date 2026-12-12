import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/screens/admin_approvals_screen.dart';

/// The routes of the Admin workspace's Approvals tool, each gated on
/// [AdminTool.approvals]. `app_router.dart` spreads them in.
List<RouteBase> adminApprovalsRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminApprovals,
    tool: AdminTool.approvals,
    build: (_) => const AdminApprovalsScreen(),
  ),
];
