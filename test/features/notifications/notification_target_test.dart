import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/features/notifications/domain/entities/app_notification.dart';
import 'package:mulearn_app/features/notifications/domain/notification_target.dart';

/// Where a tapped notification leads. Mirrors the dashboard's
/// `notification-href.ts` (a safe redirect_url wins, then the typed link),
/// mapped to app routes where the app has the screen, to the web dashboard
/// otherwise.
void main() {
  final base = Uri.parse('https://mulearn-dashboard.vercel.app');

  AppNotification n({
    String? type,
    String? entityType,
    String? entityId,
    String? redirectUrl,
  }) => AppNotification(
    id: 'x',
    title: 't',
    description: 'd',
    isBroadcast: type == null,
    read: false,
    createdAt: DateTime.utc(2026, 11, 13),
    type: type,
    entityType: entityType,
    entityId: entityId,
    redirectUrl: redirectUrl,
  );

  NotificationTarget target(AppNotification x) =>
      notificationTarget(x, dashboardBase: base);

  group('redirect_url', () {
    test('interest group links open the group in the app', () {
      for (final path in [
        '/interest-groups/ig1/',
        '/interest-groups/ig1',
        '/dashboard/interest-groups/ig1',
      ]) {
        expect(
          target(n(redirectUrl: path)),
          const AppRoute('/interest-groups/ig1'),
          reason: path,
        );
      }
    });

    test('dashboard paths the app has become app routes', () {
      expect(
        target(n(redirectUrl: '/dashboard/learning-circle/')),
        const AppRoute('/circles'),
      );
      expect(
        target(n(redirectUrl: '/dashboard/learning-circle/c1')),
        const AppRoute('/circles/c1'),
      );
      expect(
        target(n(redirectUrl: '/dashboard/events/e1')),
        const AppRoute('/events/e1'),
      );
      expect(
        target(n(redirectUrl: '/dashboard/events')),
        const AppRoute('/events'),
      );
      expect(
        target(n(redirectUrl: '/dashboard/profile')),
        const AppRoute('/profile'),
      );
      expect(
        target(n(redirectUrl: '/dashboard/jobs')),
        const AppRoute('/opportunities'),
      );
      expect(
        target(n(redirectUrl: '/dashboard/weekly-twitches')),
        const AppRoute('/weekly-twitches'),
      );
      expect(
        target(
          n(
            redirectUrl:
                'https://mulearn-dashboard.vercel.app/dashboard/events/e2?x=1',
          ),
        ),
        const AppRoute('/events/e2'),
      );
    });

    test('pages the app has open there, with or without a last slash', () {
      for (final (page, route) in [
        ('intern', '/intern'),
        ('intern/leaderboard', '/intern/leaderboard'),
        ('intern/leave', '/intern/leave'),
        ('intern/monthly-review', '/intern/monthly-review'),
        ('intern/quest-log', '/intern/activity'),
        ('intern/tasks', '/intern/tasks'),
        ('intern/team', '/intern/team'),
        ('intern/timesheet', '/intern/timesheets'),
        ('jobs', '/opportunities'),
        ('profile', '/profile'),
        ('weekly-twitches', '/weekly-twitches'),
      ]) {
        for (final path in ['/dashboard/$page', '/dashboard/$page/']) {
          expect(target(n(redirectUrl: path)), AppRoute(route), reason: path);
        }
      }
      // One the app doesn't know, and pages that only sound like it.
      for (final path in [
        '/dashboard/intern/certificates',
        '/dashboard/intern/tasks/t1',
        '/dashboard/internteam',
        '/dashboard',
      ]) {
        expect(
          target(n(redirectUrl: path)),
          WebPage(base.resolve(path)),
          reason: path,
        );
      }
    });

    test('other relative paths open on the web dashboard', () {
      expect(
        target(n(redirectUrl: '/dashboard/company/jobs')),
        WebPage(
          Uri.parse(
            'https://mulearn-dashboard.vercel.app/dashboard/company/jobs',
          ),
        ),
      );
    });

    test('an https link elsewhere opens externally, like the dashboard', () {
      expect(
        target(n(redirectUrl: 'https://example.org/x')),
        WebPage(Uri.parse('https://example.org/x')),
      );
    });
  });

  group('typed', () {
    test('circle notifications open the circle', () {
      expect(
        target(
          n(type: 'LC_INVITE', entityType: 'learning_circle', entityId: 'c9'),
        ),
        const AppRoute('/circles/c9'),
      );
    });

    test('published and cancelled events open the public event page', () {
      // EVENT_PUBLISHED goes to everyone in the event's scope
      // (Audience.event_scope), not only its organiser.
      expect(
        target(n(type: 'EVENT_PUBLISHED', entityType: 'event', entityId: 'e9')),
        const AppRoute('/events/e9'),
      );
      expect(
        target(n(type: 'EVENT_CANCELLED', entityType: 'event', entityId: 'e9')),
        const AppRoute('/events/e9'),
      );
    });

    test('organiser-side event notices open the manage page on the web', () {
      expect(
        target(
          n(type: 'EVENT_APPROVAL_STAGE', entityType: 'event', entityId: 'e9'),
        ),
        WebPage(
          Uri.parse(
            'https://mulearn-dashboard.vercel.app/dashboard/manage-events/e9',
          ),
        ),
      );
      expect(
        target(
          n(type: 'EVENT_COLLAB_INVITED', entityType: 'event', entityId: 'e9'),
        ),
        WebPage(
          Uri.parse(
            'https://mulearn-dashboard.vercel.app/dashboard/manage-events/e9',
          ),
        ),
      );
    });

    test("an intern's monthly review notices open their reviews", () {
      for (final type in [
        'INTERN_MONTHLY_REVIEW_OPEN',
        'INTERN_MONTHLY_REVIEW_LAST_DAY',
      ]) {
        expect(
          target(
            // The month, not a review: there may be none yet.
            n(
              type: type,
              entityType: 'intern_monthly_review',
              entityId: '2026-12',
            ),
          ),
          const AppRoute('/intern/monthly-review'),
          reason: type,
        );
      }
    });

    test("a Lead's and an Appraiser's notices open their pages on the web", () {
      for (final (type, page) in [
        ('INTERN_TASK_ADJUSTED', 'tasks'),
        ('INTERN_TASK_RETURNED', 'tasks'),
        ('INTERN_APPRAISAL_OVERDUE', 'appraisal'),
      ]) {
        expect(
          target(n(type: type, entityType: 'intern_task', entityId: 't1')),
          WebPage(
            Uri.parse(
              'https://mulearn-dashboard.vercel.app/dashboard/management/manage-interns/$page',
            ),
          ),
          reason: type,
        );
      }
    });

    test(
      'karma notices open where it is listed; an episode opens in Weekly Twitches',
      () {
        expect(
          target(
            n(
              type: 'KARMA_AWARDED',
              entityType: 'karma_activity_log',
              entityId: 'k',
            ),
          ),
          const AppRoute('/profile'),
        );
        // Intern karma, as awarded and as taken back when its task is undone.
        for (final type in ['KARMA_AWARDED', 'KARMA_REMOVED']) {
          expect(
            target(
              n(
                type: type,
                entityType: 'intern_karma_activity_log',
                entityId: 'k2',
              ),
            ),
            const AppRoute('/intern/karma'),
            reason: type,
          );
        }
        expect(
          target(
            n(
              type: 'SALT_MANGO_TREE_ANNOUNCED',
              entityType: 'media_content',
              entityId: 'm',
            ),
          ),
          const AppRoute('/weekly-twitches/salt-mango-tree/m'),
        );
        expect(
          target(
            n(type: 'OFFICE_HOURS_ANNOUNCED', entityType: 'media_content'),
          ),
          const AppRoute('/weekly-twitches?show=office-hours'),
        );
        expect(
          target(
            n(
              type: 'SOMETHING_NEW',
              entityType: 'media_content',
              entityId: 'm',
            ),
          ),
          const AppRoute('/weekly-twitches'),
        );
      },
    );

    test(
      'an application update opens Opportunities; company notices open their web pages',
      () {
        expect(
          target(
            n(
              type: 'JOB_APPLICATION_STATUS',
              entityType: 'job_application',
              entityId: 'j',
            ),
          ),
          const AppRoute('/opportunities'),
        );
        expect(
          target(
            n(type: 'COMPANY_REJECTED', entityType: 'company', entityId: 'co'),
          ),
          WebPage(
            Uri.parse(
              'https://mulearn-dashboard.vercel.app/dashboard/company/profile/edit',
            ),
          ),
        );
      },
    );
  });

  test('unsafe or unknown targets open nothing', () {
    expect(target(n(redirectUrl: 'javascript:alert(1)')), const NoTarget());
    expect(target(n(redirectUrl: 'http://example.org/x')), const NoTarget());
    expect(target(n(redirectUrl: '//evil.example/x')), const NoTarget());
    expect(target(n(type: 'SOMETHING_NEW')), const NoTarget());
    expect(
      target(n(type: 'LC_INVITE', entityType: 'learning_circle')),
      const NoTarget(),
      reason: 'no id',
    );
  });

  test('an unsafe redirect falls back to the typed link', () {
    expect(
      target(
        n(
          type: 'LC_INVITE',
          entityType: 'learning_circle',
          entityId: 'c1',
          redirectUrl: 'javascript:x',
        ),
      ),
      const AppRoute('/circles/c1'),
    );
  });
}
