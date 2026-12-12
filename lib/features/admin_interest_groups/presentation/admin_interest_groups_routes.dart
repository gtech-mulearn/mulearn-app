import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/screens/admin_interest_group_screen.dart';
import 'package:mulearn_app/features/admin_interest_groups/presentation/screens/admin_interest_groups_screen.dart';

/// The routes of the Admin workspace's Interest Groups tool, each gated on
/// [AdminTool.interestGroups]. `app_router.dart` spreads them in.
List<RouteBase> adminInterestGroupsRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminInterestGroups,
    tool: AdminTool.interestGroups,
    build: (_) => const AdminInterestGroupsScreen(),
  ),
  adminToolRoute(
    path: RoutePaths.adminInterestGroup,
    tool: AdminTool.interestGroups,
    build: (state) =>
        AdminInterestGroupScreen(id: state.pathParameters['id'] ?? ''),
  ),
];
