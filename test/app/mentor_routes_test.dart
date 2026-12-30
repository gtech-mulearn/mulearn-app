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

const _screens = {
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
};

/// The app's own router: each page of the mentor workspace opens its screen,
/// and only for a mentor whose workspace is open.
void main() {
  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  /// Opens [path] for someone whose mentor workspace is [mentor]. Returns
  /// the requests that made. None gets an answer.
  Future<FakeHttpAdapter> open(
    WidgetTester tester,
    String path,
    WorkspaceState mentor,
  ) async {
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
          (ref) async => const CurrentUser(
            muid: 'mentor@mulearn',
            fullName: 'Asha Menon',
            roles: ['Mentor'],
            userDomains: ['coder'],
          ),
        ),
        workspaceAccessProvider.overrideWith(
          (ref) async => WorkspaceAccess(
            mentor: mentor,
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

  for (final MapEntry(key: path, value: screen) in _screens.entries) {
    testWidgets('$path opens for a mentor and stays closed to others', (
      tester,
    ) async {
      final asked = await open(tester, path, WorkspaceState.open);
      expect(find.byType(screen), findsOneWidget);
      // About one session or task: the one in the path.
      if (RegExp('/([st]-1)').firstMatch(path) case final id?) {
        expect(
          asked.requests.map((r) => r.uri.path),
          contains(endsWith('/${id[1]}/')),
        );
      }

      for (final (state, instead) in [
        (WorkspaceState.pending, find.byType(RolePendingBanner)),
        (WorkspaceState.hidden, find.text('Not available')),
      ]) {
        await tester.pumpWidget(const SizedBox());
        final adapter = await open(tester, path, state);
        expect(instead, findsOneWidget, reason: '$state');
        expect(find.byType(screen), findsNothing, reason: '$state');
        expect(
          adapter.requests.where((r) => r.uri.path.contains('/mentor/')),
          isEmpty,
          reason: '$state',
        );
      }
    });
  }
}
