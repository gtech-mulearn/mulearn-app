import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/tasks/domain/entities/task_catalog_item.dart';
import 'package:mulearn_app/features/tasks/presentation/providers/tasks_controller.dart';

/// The page of the task with [hashtag], or null when the task catalogue
/// doesn't list it. Journey's levels carry no task id, and features don't
/// import each other, so the app joins the two here.
///
/// Waits for the catalogue when it is still loading, so a listed task never
/// falls back to its sheet just because the tap came first. A failed load is
/// tried once more; if it still fails the task opens its sheet, which is
/// built from the level's own data.
Future<String?> journeyTaskRoute(WidgetRef ref, String hashtag) async {
  final wanted = hashtag.trim().toLowerCase();
  if (wanted.isEmpty) return null;
  // Keeps the catalogue alive while it loads.
  final keep = ref.listenManual(tasksControllerProvider, (_, _) {});
  try {
    final List<TaskCatalogItem> tasks;
    try {
      tasks = await _catalogue(ref);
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

/// The catalogue, loading it once more if the load fails.
Future<List<TaskCatalogItem>> _catalogue(WidgetRef ref) async {
  try {
    return await ref.read(tasksControllerProvider.future);
  } on Object {
    ref.invalidate(tasksControllerProvider);
    return ref.read(tasksControllerProvider.future);
  }
}
