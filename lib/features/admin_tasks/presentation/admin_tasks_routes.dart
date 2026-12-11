import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/screens/admin_task_screen.dart';
import 'package:mulearn_app/features/admin_tasks/presentation/screens/admin_tasks_screen.dart';

/// The routes of the Admin workspace's Tasks tool, each gated on
/// [AdminTool.tasks]. `app_router.dart` spreads them in.
List<RouteBase> adminTasksRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminTasks,
    tool: AdminTool.tasks,
    build: (_) => const AdminTasksScreen(),
  ),
  adminToolRoute(
    path: RoutePaths.adminTask,
    tool: AdminTool.tasks,
    build: (state) => AdminTaskScreen(id: state.pathParameters['id'] ?? ''),
  ),
];
