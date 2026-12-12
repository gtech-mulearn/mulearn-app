import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/widgets/workspace_gate.dart';

/// A route of one Admin workspace tool. [build] runs only when the signed-in
/// user can use [tool] (`WorkspaceAccess.tool`), so a deep link never builds
/// the screen or makes its requests for someone without it; they get the
/// pending banner or "Not available" instead.
GoRoute adminToolRoute({
  required String path,
  required AdminTool tool,
  required Widget Function(GoRouterState state) build,
}) => GoRoute(
  path: path,
  builder: (_, state) => WorkspaceGate(
    select: (a) => a.tool(tool),
    role: 'Admin',
    builder: (_) => build(state),
  ),
);
