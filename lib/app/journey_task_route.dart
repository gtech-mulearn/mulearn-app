import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/tasks/domain/entities/task_catalog_item.dart';
import 'package:mulearn_app/features/tasks/presentation/providers/tasks_controller.dart';

/// The page of the task with [hashtag], or null when the task catalogue
/// doesn't list it. Journey's levels carry no task id, and features don't
/// import each other, so the app joins the two here.
///
/// Waits for the catalogue when it is still loading, so a listed task never
/// falls back to its sheet just because the tap came first. A load that
/// failed for a passing reason (no connection, a timeout, a server error) is
/// tried once more while [stillWanted] says the tap still counts; otherwise,
/// or if it fails again, the task opens its sheet, which is built from the
/// level's own data.
Future<String?> journeyTaskRoute(
  WidgetRef ref,
  String hashtag, {
  bool Function()? stillWanted,
}) async {
  final wanted = hashtag.trim().toLowerCase();
  if (wanted.isEmpty) return null;
  // Keeps the catalogue alive while it loads.
  final keep = ref.listenManual(tasksControllerProvider, (_, _) {});
  try {
    final List<TaskCatalogItem> tasks;
    try {
      tasks = await _catalogue(ref, stillWanted);
    } on Object {
      return null;
    }
    for (final task in tasks) {
      if (task.hashtag?.trim().toLowerCase() == wanted) {
        return RoutePaths.taskDetailPath(task.id);
      }
    }
    return null;
  } finally {
    keep.close();
  }
}

/// The catalogue, loading it once more if the load failed for a passing
/// reason and the tap still counts.
Future<List<TaskCatalogItem>> _catalogue(
  WidgetRef ref,
  bool Function()? stillWanted,
) async {
  try {
    return await ref.read(tasksControllerProvider.future);
  } on Object catch (e) {
    final passing =
        e is ApiException &&
        const {
          ApiErrorKind.network,
          ApiErrorKind.timeout,
          ApiErrorKind.server,
        }.contains(e.kind);
    if (!passing || !(stillWanted?.call() ?? true)) rethrow;
    ref.invalidate(tasksControllerProvider);
    return ref.read(tasksControllerProvider.future);
  }
}
