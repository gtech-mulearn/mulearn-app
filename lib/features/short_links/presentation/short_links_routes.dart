import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/short_links/presentation/screens/short_link_screen.dart';
import 'package:mulearn_app/features/short_links/presentation/screens/short_links_screen.dart';

/// The routes of the Admin workspace's Short links tool, each gated on
/// [AdminTool.shortLinks]. `app_router.dart` spreads them in.
List<RouteBase> shortLinksRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminShortLinks,
    tool: AdminTool.shortLinks,
    build: (_) => const ShortLinksScreen(),
  ),
  adminToolRoute(
    path: RoutePaths.adminShortLink,
    tool: AdminTool.shortLinks,
    build: (state) => ShortLinkScreen(linkId: state.pathParameters['id']!),
  ),
];
