import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/role_titles.dart';
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/widgets/workspace_gate.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_activity_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_home_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_karma_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_leaderboard_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_leave_request_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_leave_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_leaves_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_review_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_review_write_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_reviews_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_task_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_task_submit_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_tasks_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_team_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_timesheet_edit_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_timesheet_log_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_timesheet_screen.dart';
import 'package:mulearn_app/features/intern/presentation/screens/intern_timesheets_screen.dart';

/// The intern workspace's routes, each behind the verified Intern role.
/// `app_router.dart` spreads them in.
List<RouteBase> internRoutes() => [
  _route(RoutePaths.intern, (_) => const InternHomeScreen()),
  _route(RoutePaths.internTasks, (_) => const InternTasksScreen()),
  _route(
    RoutePaths.internTask,
    (state) => InternTaskScreen(id: state.pathParameters['id']!),
  ),
  _route(
    RoutePaths.internTaskSubmit,
    (state) => InternTaskSubmitScreen(id: state.pathParameters['id']!),
  ),
  _route(RoutePaths.internTimesheets, (_) => const InternTimesheetsScreen()),
  // Before the one with an id, or "new" would be taken for one.
  _route(
    RoutePaths.internTimesheetLog,
    (state) => InternTimesheetLogScreen(
      day: tryParseDay(state.uri.queryParameters['day']),
    ),
  ),
  _route(
    RoutePaths.internTimesheet,
    (state) => InternTimesheetScreen(id: state.pathParameters['id']!),
  ),
  _route(
    RoutePaths.internTimesheetEdit,
    (state) => InternTimesheetEditScreen(id: state.pathParameters['id']!),
  ),
  _route(RoutePaths.internLeaves, (_) => const InternLeavesScreen()),
  // Before the one with an id, too.
  _route(RoutePaths.internLeaveNew, (_) => const InternLeaveRequestScreen()),
  _route(
    RoutePaths.internLeave,
    (state) => InternLeaveScreen(id: state.pathParameters['id']!),
  ),
  _route(RoutePaths.internReviews, (_) => const InternReviewsScreen()),
  // And here.
  _route(RoutePaths.internReviewWrite, (_) => const InternReviewWriteScreen()),
  _route(
    RoutePaths.internReview,
    (state) => InternReviewScreen(id: state.pathParameters['id']!),
  ),
  _route(RoutePaths.internActivity, (_) => const InternActivityScreen()),
  _route(RoutePaths.internKarma, (_) => const InternKarmaScreen()),
  _route(RoutePaths.internTeam, (_) => const InternTeamScreen()),
  _route(RoutePaths.internLeaderboard, (_) => const InternLeaderboardScreen()),
];

GoRoute _route(String path, Widget Function(GoRouterState state) build) =>
    GoRoute(
      path: path,
      builder: (_, state) => WorkspaceGate(
        select: (access) => access.intern,
        role: RoleTitles.intern,
        builder: (_) => build(state),
      ),
    );
