import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/app/app_router.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/current_user.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/widgets/role_pending_banner.dart';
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
import 'package:mulearn_app/features/mentor/presentation/screens/availability_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_hub_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_session_detail_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_sessions_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_task_form_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_task_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_tasks_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/session_form_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/student_requests_screen.dart';

import '../support/fake_http_adapter.dart';
import '../support/fake_secure_storage.dart';

/// The pages of each workspace with the screen they open, by the role that
/// opens the workspace.
const _screens = {
  'Mentor': {
    '/mentor': MentorHubScreen,
    '/mentor/sessions': MentorSessionsScreen,
    '/mentor/sessions/new': SessionFormScreen,
    '/mentor/sessions/s-1': MentorSessionDetailScreen,
    '/mentor/sessions/s-1/edit': SessionFormScreen,
    '/mentor/requests': StudentRequestsScreen,
    '/mentor/availability': AvailabilityScreen,
    '/mentor/tasks': MentorTasksScreen,
    '/mentor/tasks/new': MentorTaskFormScreen,
    '/mentor/tasks/t-1': MentorTaskScreen,
    '/mentor/tasks/t-1/edit': MentorTaskFormScreen,
  },
  'Intern': {
    '/intern': InternHomeScreen,
    '/intern/tasks': InternTasksScreen,
    '/intern/tasks/t-1': InternTaskScreen,
    '/intern/tasks/t-1/submit': InternTaskSubmitScreen,
    '/intern/timesheets': InternTimesheetsScreen,
    '/intern/timesheets/new': InternTimesheetLogScreen,
    '/intern/timesheets/s-1': InternTimesheetScreen,
    '/intern/timesheets/s-1/edit': InternTimesheetEditScreen,
    '/intern/leave': InternLeavesScreen,
    '/intern/leave/new': InternLeaveRequestScreen,
    '/intern/leave/l-1': InternLeaveScreen,
    '/intern/monthly-review': InternReviewsScreen,
    '/intern/monthly-review/write': InternReviewWriteScreen,
    '/intern/monthly-review/r-1': InternReviewScreen,
    '/intern/team': InternTeamScreen,
    '/intern/activity': InternActivityScreen,
    '/intern/karma': InternKarmaScreen,
    '/intern/leaderboard': InternLeaderboardScreen,
  },
};

/// The app's own router: each page of a workspace opens its screen, and only
/// for someone whose workspace is open.
void main() {
  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  /// Opens [path] for someone with [role], whose workspace is [state].
  /// Returns the requests that made. None gets an answer.
  Future<FakeHttpAdapter> open(
    WidgetTester tester,
    String path, {
    required String role,
    required WorkspaceState state,
  }) async {
    WorkspaceState of(String workspace) =>
        workspace == role ? state : WorkspaceState.hidden;
    final adapter = FakeHttpAdapter({});
    final storage = FakeSecureStorage();
    final tokens = TokenStorage(storage);
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, __) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        secureStorageProvider.overrideWithValue(storage),
        tokenStorageProvider.overrideWithValue(tokens),
        currentUserProvider.overrideWith(
          (ref) async => CurrentUser(
            muid: 'asha@mulearn',
            fullName: 'Asha Menon',
            roles: [role],
            userDomains: const ['coder'],
          ),
        ),
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: of('Mentor'),
            intern: of('Intern'),
            campus: WorkspaceState.hidden,
            enablerCampuses: WorkspaceState.hidden,
            campusLead: false,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final router = container.read(goRouterProvider)..go(path);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    return adapter;
  }

  for (final MapEntry(key: role, value: screens) in _screens.entries) {
    for (final MapEntry(key: path, value: screen) in screens.entries) {
      testWidgets('$path opens for a verified $role only', (tester) async {
        final asked = await open(
          tester,
          path,
          role: role,
          state: WorkspaceState.open,
        );
        expect(find.byType(screen), findsOneWidget);
        // About one item: the one in the path.
        if (RegExp('/([lrst]-1)').firstMatch(path) case final id?) {
          expect(
            asked.requests.map((r) => r.uri.path),
            contains(contains('/${id[1]}/')),
          );
        }

        final banner = find.byWidgetPredicate(
          (widget) => widget is RolePendingBanner && widget.role == role,
        );
        for (final (state, instead) in [
          (WorkspaceState.pending, banner),
          (WorkspaceState.hidden, find.text('Not available')),
        ]) {
          await tester.pumpWidget(const SizedBox());
          final adapter = await open(tester, path, role: role, state: state);
          expect(instead, findsOneWidget, reason: '$state');
          expect(find.byType(screen), findsNothing, reason: '$state');
          expect(
            adapter.requests.where(
              (r) => r.uri.path.contains('/${role.toLowerCase()}/'),
            ),
            isEmpty,
            reason: '$state',
          );
        }
      });
    }
  }
}
