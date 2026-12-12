import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/admin_route.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/screens/karma_vouchers_screen.dart';

/// The routes of the Admin workspace's Karma vouchers tool, each gated on
/// [AdminTool.karmaVouchers]. `app_router.dart` spreads them in.
List<RouteBase> adminKarmaVouchersRoutes() => [
  adminToolRoute(
    path: RoutePaths.adminKarmaVouchers,
    tool: AdminTool.karmaVouchers,
    build: (_) => const KarmaVouchersScreen(),
  ),
];
