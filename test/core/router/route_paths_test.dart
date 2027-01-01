import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/router/route_paths.dart';

/// Ids come from links, too: whatever one says, it stays one part of the
/// path.
void main() {
  const id = '../a/b?c=1#d';
  const escaped = '..%2Fa%2Fb%3Fc%3D1%23d';

  for (final (name, path, expected) in [
    ('a task', RoutePaths.internTaskPath(id), '/intern/tasks/$escaped'),
    (
      'the form that submits a task',
      RoutePaths.internTaskSubmitPath(id),
      '/intern/tasks/$escaped/submit',
    ),
    (
      'a timesheet',
      RoutePaths.internTimesheetPath(id),
      '/intern/timesheets/$escaped',
    ),
    (
      'the form that changes a timesheet',
      RoutePaths.internTimesheetEditPath(id),
      '/intern/timesheets/$escaped/edit',
    ),
    (
      'a leave request',
      RoutePaths.internLeavePath(id),
      '/intern/leave/$escaped',
    ),
    (
      'a monthly review',
      RoutePaths.internReviewPath(id),
      '/intern/monthly-review/$escaped',
    ),
    ('someone’s profile', RoutePaths.publicProfilePath(id), '/u/$escaped'),
  ]) {
    test('the path of $name', () => expect(path, expected));
  }

  test('the form that logs a day, with the day', () {
    expect(
      RoutePaths.internTimesheetLogPath('2026-12-31&x=1'),
      '/intern/timesheets/new?day=2026-12-31%26x%3D1',
    );
  });
}
