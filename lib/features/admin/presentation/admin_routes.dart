import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/widgets/workspace_gate.dart';
import 'package:mulearn_app/features/admin/presentation/screens/admin_workspace_screen.dart';

/// The Admin home. Each tool's own routes live in its feature
/// (`<feature>_routes.dart`); `app_router.dart` spreads them all in.
List<RouteBase> adminRoutes() => [
  GoRoute(
    path: RoutePaths.admin,
    builder: (_, __) => WorkspaceGate(
      select: (a) => a.admin,
      role: 'Admin',
      builder: (_) => const AdminWorkspaceScreen(),
    ),
  ),
];
