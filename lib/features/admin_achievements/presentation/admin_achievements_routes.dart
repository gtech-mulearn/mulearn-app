import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin_achievements/presentation/screens/admin_achievements_screen.dart';

/// The routes of the Admin workspace's Achievements tool, each gated on
/// [AdminTool.achievements]. `app_router.dart` spreads them in.
List<RouteBase> adminAchievementsRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminAchievements,
    tool: AdminTool.achievements,
    build: (_) => const AdminAchievementsScreen(),
  ),
];
