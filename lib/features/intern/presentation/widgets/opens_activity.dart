import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/widgets/opens_rows.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_activity.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_activity_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/intern_tasks_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/reviews_providers.dart';
import 'package:mulearn_app/features/intern/presentation/providers/timesheets_providers.dart';

/// For a page that shows the intern's activity.
mixin OpensActivity<W extends ConsumerStatefulWidget> on OpensRows<W> {
  /// Opens the timesheet, the review or the task that [activity] is about.
  /// [list] is the one it is shown in.
  Future<void> openActivity(
    InternActivity activity, {
    required ProviderListenable<AsyncValue<Object?>> Function() list,
  }) => switch (activity) {
    LoggedTimesheet(:final sheet) => openRow(
      sheet,
      path: RoutePaths.internTimesheetPath(sheet.id),
      item: internTimesheetProvider(sheet.id),
      list: list,
      rows: () => ref.read(internTimesheetsControllerProvider.notifier),
      reload: () => ref.read(timesheetActionsProvider.notifier).reload(),
    ),
    SentReview(:final review) => openRow(
      review,
      path: RoutePaths.internReviewPath(review.id),
      item: internReviewProvider(review.id),
      list: list,
      rows: () => ref.read(internReviewsControllerProvider.notifier),
      reload: () => ref.read(reviewActionsProvider.notifier).reload(),
    ),
    SubmittedTask(:final task) => openRow(
      task,
      path: RoutePaths.internTaskPath(task.id),
      item: internTaskControllerProvider(task.id),
      list: list,
      rows: () => ref.read(submittedTasksProvider.notifier),
      reload: () => ref.invalidate(internTasksControllerProvider),
    ),
  };
}
