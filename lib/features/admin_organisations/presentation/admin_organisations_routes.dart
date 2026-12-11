import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin_organisations/presentation/screens/admin_organisations_screen.dart';

/// The routes of the Admin workspace's Organisations tool, each gated on
/// [AdminTool.organisations]. `app_router.dart` spreads them in.
List<RouteBase> adminOrganisationsRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminOrganisations,
    tool: AdminTool.organisations,
    build: (_) => const AdminOrganisationsScreen(),
  ),
];
