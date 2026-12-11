import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin_members/presentation/screens/admin_members_screen.dart';

/// The routes of the Admin workspace's Members tool, each gated on
/// [AdminTool.members]. `app_router.dart` spreads them in.
List<RouteBase> adminMembersRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminMembers,
    tool: AdminTool.members,
    build: (_) => const AdminMembersScreen(),
  ),
];
