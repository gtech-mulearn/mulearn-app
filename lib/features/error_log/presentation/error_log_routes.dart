import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/error_log/presentation/screens/error_log_screen.dart';

/// The routes of the Admin workspace's Error log tool, each gated on
/// [AdminTool.errorLog]. `app_router.dart` spreads them in.
List<RouteBase> errorLogRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminErrorLog,
    tool: AdminTool.errorLog,
    build: (_) => const ErrorLogScreen(),
  ),
];
