import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/notifications/domain/entities/app_notification.dart';

part 'notification_target.freezed.dart';

/// Where tapping a notification goes: a screen in the app (a go_router
/// location), a web page opened in the browser (the dashboard for screens the
/// app doesn't have, or a sender's own https link), or nothing.
@freezed
sealed class NotificationTarget with _$NotificationTarget {
  const factory NotificationTarget.appRoute(String location) = AppRoute;
  const factory NotificationTarget.webPage(Uri uri) = WebPage;
  const factory NotificationTarget.none() = NoTarget;
}

/// The dashboard's rule (`notification-href.ts`): a safe `redirect_url`
/// wins, otherwise the typed link; unknown types get nothing. Dashboard
/// paths the app has become app routes; the rest open on [dashboardBase].
///
/// Deliberate difference: `EVENT_PUBLISHED` opens the public event page. The
/// backend sends it to everyone in the event's scope
/// (`Audience.event_scope`), while the dashboard links it to the organiser's
/// manage page.
NotificationTarget notificationTarget(
  AppNotification n, {
  required Uri dashboardBase,
}) {
  final fromUrl = _fromRedirectUrl(n.redirectUrl?.trim(), dashboardBase);
  if (fromUrl != null) return fromUrl;
  return _fromType(n, dashboardBase) ?? const NoTarget();
}

NotificationTarget? _fromRedirectUrl(String? url, Uri base) {
  if (url == null || url.isEmpty) return null;
  if (url.startsWith('/') && !url.startsWith('//')) return _fromPath(url, base);
  final uri = Uri.tryParse(url);
  if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) return null;
  if (uri.origin == base.origin) return _fromPath(uri.path, base);
  return WebPage(uri);
}

final _circle = RegExp(r'^/dashboard/learning-circle/?([^/]*)/?$');
final _event = RegExp(r'^/dashboard/events/?([^/]*)/?$');
// The backend sends both forms (`dash_ig_view.py` notifications).
final _interestGroup = RegExp(r'^(?:/dashboard)?/interest-groups/([^/]+)/?$');

/// The dashboard's other pages that the app has, to its own.
const _pages = {
  '/dashboard/intern': RoutePaths.intern,
  '/dashboard/intern/leaderboard': RoutePaths.internLeaderboard,
  '/dashboard/intern/leave': RoutePaths.internLeaves,
  '/dashboard/intern/monthly-review': RoutePaths.internReviews,
  '/dashboard/intern/quest-log': RoutePaths.internActivity,
  '/dashboard/intern/tasks': RoutePaths.internTasks,
  '/dashboard/intern/team': RoutePaths.internTeam,
  '/dashboard/intern/timesheet': RoutePaths.internTimesheets,
  '/dashboard/jobs': RoutePaths.opportunities,
  '/dashboard/profile': RoutePaths.profile,
  '/dashboard/weekly-twitches': RoutePaths.weeklyTwitches,
};

/// The notification type announcing each Weekly Twitches show, to its route
/// segment (`TwitchShow` in the weekly_twitches feature).
const _twitchShows = {
  'OFFICE_HOURS_ANNOUNCED': 'office-hours',
  'SALT_MANGO_TREE_ANNOUNCED': 'salt-mango-tree',
  'INSPIRATION_STATION_ANNOUNCED': 'inspiration-station',
  'GRAB_YOUR_SUPERPOWERS_ANNOUNCED': 'grab-your-superpowers',
};

NotificationTarget _fromPath(String pathAndQuery, Uri base) {
  final path = Uri.parse(pathAndQuery).path;
  final circle = _circle.firstMatch(path);
  if (circle != null) {
    final id = circle.group(1)!;
    return AppRoute(
      id.isEmpty
          ? RoutePaths.learningCircles
          : RoutePaths.learningCircleDetailPath(id),
    );
  }
  final event = _event.firstMatch(path);
  if (event != null) {
    final id = event.group(1)!;
    return AppRoute(
      id.isEmpty ? RoutePaths.events : RoutePaths.eventDetailPath(id),
    );
  }
  final group = _interestGroup.firstMatch(path);
  if (group != null) {
    return AppRoute(RoutePaths.interestGroupDetailPath(group.group(1)!));
  }
  final page = _pages[path.replaceFirst(RegExp(r'/$'), '')];
  return page == null ? WebPage(base.resolve(pathAndQuery)) : AppRoute(page);
}

const _manageEventTypes = {
  'ADMIN_EVENT_PENDING',
  'CAMPUS_EVENT_PENDING',
  'MENTOR_EVENT_PENDING',
  'EVENT_APPROVAL_STAGE',
  'EVENT_REJECTED',
};

NotificationTarget? _fromType(AppNotification n, Uri base) {
  final type = n.type ?? '';
  final id = n.entityId;
  WebPage web(String path) => WebPage(base.resolve(path));

  if (type == 'EVENT_PUBLISHED' || type == 'EVENT_CANCELLED') {
    return id == null ? null : AppRoute(RoutePaths.eventDetailPath(id));
  }
  if (_manageEventTypes.contains(type) ||
      type.startsWith('EVENT_CO_OWNER_') ||
      type.startsWith('EVENT_COLLAB_')) {
    return web(
      id == null
          ? '/dashboard/manage-events'
          : '/dashboard/manage-events/${Uri.encodeComponent(id)}',
    );
  }
  if (type == 'ADMIN_COMPANY_PENDING') {
    return web('/dashboard/management/manage-companies');
  }
  if (type == 'COMPANY_DELEGATE_REVOKED') return web('/dashboard');
  if (type == 'COMPANY_REJECTED') return web('/dashboard/company/profile/edit');
  if (type == 'JOB_APPLICATION_STATUS') {
    return const AppRoute(RoutePaths.opportunities);
  }
  if (type == 'COMPANY_MENTOR_APPLICATION_SUBMITTED') {
    return web('/dashboard/company/mentors');
  }
  // An Appraiser changed or returned a task: for the Lead who verified it.
  // The app has no pages for Leads and Appraisers.
  if (type == 'INTERN_TASK_ADJUSTED' || type == 'INTERN_TASK_RETURNED') {
    return web('/dashboard/management/manage-interns/tasks');
  }
  if (type == 'INTERN_APPRAISAL_OVERDUE') {
    return web('/dashboard/management/manage-interns/appraisal');
  }

  switch (n.entityType) {
    case 'learning_circle':
      return id == null
          ? null
          : AppRoute(RoutePaths.learningCircleDetailPath(id));
    case 'company_admin_link':
      return web('/dashboard/company/admin');
    case 'company':
      return web(
        type.startsWith('COMPANY_DELEGATE_')
            ? '/dashboard/company/admin'
            : '/dashboard/company',
      );
    case 'mentor_application':
      return const AppRoute(RoutePaths.home);
    case 'job':
      return web(
        id == null
            ? '/dashboard/company/jobs'
            : '/dashboard/company/jobs/${Uri.encodeComponent(id)}',
      );
    case 'job_application':
      return const AppRoute(RoutePaths.opportunities);
    case 'karma_activity_log':
      return const AppRoute(RoutePaths.profile);
    // Intern karma has its own history (backend 6633ffed, 2026-12-08).
    case 'intern_karma_activity_log':
      return const AppRoute(RoutePaths.internKarma);
    // The month-end review window opening, and its last day (backend
    // 13cd238e): the list, which offers the form while it can be sent.
    case 'intern_monthly_review':
      return const AppRoute(RoutePaths.internReviews);
    case 'media_content':
      final show = _twitchShows[type];
      if (show == null) return const AppRoute(RoutePaths.weeklyTwitches);
      return AppRoute(
        id == null
            ? RoutePaths.weeklyTwitchesShowPath(show)
            : RoutePaths.weeklyTwitchPath(show, id),
      );
  }
  return null;
}
