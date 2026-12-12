import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/push_admin/presentation/screens/push_settings_screen.dart';

/// The Admin workspace's Push settings tool (verified Admins only): the
/// push engine's settings. Push campaigns, their stats and the test push
/// are Outreach's (`teamRoutes()`).
List<RouteBase> pushAdminRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminPushSettings,
    tool: AdminTool.pushSettings,
    build: (_) => const PushSettingsScreen(),
  ),
];
