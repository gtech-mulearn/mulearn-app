import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Gives each route that only has a `builder` the [MaterialPage] go_router
/// would build for a MaterialApp: the platform's slide in and out, and on
/// iOS the swipe from the left edge to go back.
///
/// go_router 18 tells a MaterialApp apart by looking for `material_ui`'s
/// `MaterialApp`. The app runs on Flutter's own, so go_router takes it for a
/// bare WidgetsApp and shows every route with no transition and no back
/// swipe. Shell routes pass through as they are; wrap their branches' routes
/// where they're declared.
List<RouteBase> withMaterialPages(List<RouteBase> routes) => [
  for (final route in routes) _withPage(route),
];

RouteBase _withPage(RouteBase route) {
  if (route is! GoRoute) return route;
  final builder = route.builder;
  return GoRoute(
    path: route.path,
    name: route.name,
    pageBuilder:
        route.pageBuilder ??
        (builder == null
            ? null
            : (context, state) => MaterialPage<void>(
                key: state.pageKey,
                name: state.name ?? state.path,
                arguments: <String, String>{
                  ...state.pathParameters,
                  ...state.uri.queryParameters,
                },
                restorationId: state.pageKey.value,
                child: builder(context, state),
              )),
    parentNavigatorKey: route.parentNavigatorKey,
    redirect: route.redirect,
    metadata: route.metadata,
    onExit: route.onExit,
    caseSensitive: route.caseSensitive,
    routes: withMaterialPages(route.routes),
  );
}
