import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/tasks/presentation/providers/tasks_controller.dart';

/// The page of the task with [hashtag], or null when the task catalogue
/// doesn't list it. Journey's levels carry no task id, and features don't
/// import each other, so the app joins the two here.
String? journeyTaskRoute(WidgetRef ref, String hashtag) {
  final wanted = hashtag.trim().toLowerCase();
  if (wanted.isEmpty) return null;
  final tasks = ref.watch(tasksControllerProvider).value ?? const [];
  for (final task in tasks) {
    if (task.hashtag?.trim().toLowerCase() == wanted) {
      return RoutePaths.taskDetailPath(task.id);
    }
  }
  return null;
}
