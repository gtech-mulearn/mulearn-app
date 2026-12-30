import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/session/mentor_application.dart';
import 'package:mulearn_app/core/session/workspace_access.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _userInfo = 'GET /api/v1/dashboard/user/info/';
const _mentorStatus = 'GET /api/v1/dashboard/mentor/status/';
const _profile = 'GET /api/v1/dashboard/profile/user-profile/';

/// Plan 4, Task 1: who sees which workspace, decided once from the roles,
/// the mentor applications and the profile's `role_verification`.
void main() {
  MentorApplication app(String status) =>
      MentorApplication(id: 'm1', status: status, mentorTier: 'IG');

  WorkspaceAccess derive(
    List<String> roles, {
    List<String> apps = const [],
    Map<String, bool> verified = const {},
  }) => deriveWorkspaceAccess(
    roles: roles,
    mentorApplications: [for (final s in apps) app(s)],
    roleVerified: verified,
  );

  group('deriveWorkspaceAccess', () {
    test('a learner has no workspace', () {
      final a = derive(['Student'], verified: {'student': true});
      expect([
        a.mentor,
        a.campus,
        a.enablerCampuses,
      ], everyElement(WorkspaceState.hidden));
      expect(a.campusLead, isFalse);
      expect(a.pendingCampusRoles, isEmpty);
    });

    test(
      'mentor: approved opens, pending waits, rejected and revoked show nothing',
      () {
        expect(
          derive(
            ['Mentor'],
            apps: ['APPROVED'],
            verified: {'mentor': true},
          ).mentor,
          WorkspaceState.open,
        );
        expect(
          derive(['Mentor'], apps: ['PENDING']).mentor,
          WorkspaceState.pending,
        );
        expect(
          derive(['Mentor'], apps: ['REJECTED']).mentor,
          WorkspaceState.hidden,
        );
        expect(
          derive(['Mentor'], apps: ['GRANT_REVOKED']).mentor,
          WorkspaceState.hidden,
        );
        expect(
          derive(['Mentor']).mentor,
          WorkspaceState.hidden,
          reason: 'no application yet',
        );
        expect(
          derive(
            ['Mentor'],
            apps: ['REJECTED', 'APPROVED'],
            verified: {'mentor': true},
          ).mentor,
          WorkspaceState.open,
        );
      },
    );

    // Backend 7a3dbf50 (2026-12-16): every mentor endpoint checks the
    // verified Mentor role, so with it unverified each one refuses.
    test('mentor: approved but the Mentor role unverified is pending', () {
      expect(
        derive(['Mentor'], apps: ['APPROVED']).mentor,
        WorkspaceState.pending,
      );
      expect(
        derive(
          ['Mentor'],
          apps: ['APPROVED'],
          verified: {'mentor': false},
        ).mentor,
        WorkspaceState.pending,
      );
    });

    test('an approved application without the Mentor role opens nothing', () {
      expect(
        derive(['Student'], apps: ['APPROVED']).mentor,
        WorkspaceState.hidden,
      );
    });

    test('an unverified Enabler is pending and named for the banner', () {
      final a = derive(
        ['Student', 'Enabler'],
        verified: {'student': true, 'enabler': false},
      );
      expect(a.campus, WorkspaceState.pending);
      expect(a.enablerCampuses, WorkspaceState.pending);
      expect(a.pendingCampusRoles, ['Enabler']);
    });

    test('a campus role with no verification row is pending', () {
      expect(derive(['Lead Enabler']).campus, WorkspaceState.pending);
    });

    test(
      'Zonal and District Campus Leads have no campus workspace (backend campus_staff_required)',
      () {
        final a = derive(
          ['Zonal Campus Lead', 'District Campus Lead'],
          verified: {'zonal campus lead': true, 'district campus lead': true},
        );
        expect(a.campus, WorkspaceState.hidden);
        expect(a.campusLead, isFalse);
      },
    );

    test(
      'a verified Campus Lead opens the campus workspace and its approvals',
      () {
        final a = derive(
          ['Student', 'Campus Lead'],
          verified: {'student': true, 'campus lead': true},
        );
        expect(a.campus, WorkspaceState.open);
        expect(a.campusLead, isTrue);
        expect(a.enablerCampuses, WorkspaceState.hidden);
      },
    );

    test(
      'IG chapters are managed by a verified Campus Lead or Lead Enabler only (backend role_required)',
      () {
        expect(
          derive(
            ['Campus Lead'],
            verified: {'campus lead': true},
          ).campusChapters,
          isTrue,
        );
        expect(
          derive(
            ['Lead Enabler'],
            verified: {'lead enabler': true},
          ).campusChapters,
          isTrue,
        );
        expect(
          derive(['Enabler'], verified: {'enabler': true}).campusChapters,
          isFalse,
        );
        expect(
          derive(
            ['Campus Lead'],
            verified: {'campus lead': false},
          ).campusChapters,
          isFalse,
        );
      },
    );

    // User, 2026-11-13: "remember a user can have multiple roles".
    test('one person can hold several roles and gets every workspace', () {
      final a = derive(
        ['Student', 'Mentor', 'Campus Lead', 'Enabler'],
        apps: ['APPROVED'],
        verified: {
          'student': true,
          'mentor': true,
          'campus lead': true,
          'enabler': true,
        },
      );
      expect(a.mentor, WorkspaceState.open);
      expect(a.campus, WorkspaceState.open);
      expect(a.enablerCampuses, WorkspaceState.open);
      expect(a.campusLead, isTrue);
    });

    test('each role is decided on its own: one pending, another open', () {
      final a = derive(
        ['Mentor', 'Enabler'],
        apps: ['PENDING'],
        verified: {'enabler': true},
      );
      expect(a.mentor, WorkspaceState.pending);
      expect(a.campus, WorkspaceState.open);

      final b = derive(
        ['Mentor', 'Enabler'],
        apps: ['APPROVED'],
        verified: {'enabler': false, 'mentor': true},
      );
      expect(b.mentor, WorkspaceState.open);
      expect(b.campus, WorkspaceState.pending);
      expect(b.pendingCampusRoles, ['Enabler']);
    });

    test(
      'a campus role verified while another is not still opens the campus',
      () {
        final a = derive(
          ['Enabler', 'Campus Lead'],
          verified: {'enabler': false, 'campus lead': true},
        );
        expect(a.campus, WorkspaceState.open);
        expect(a.campusLead, isTrue);
        expect(a.enablerCampuses, WorkspaceState.pending);
        expect(a.pendingCampusRoles, [
          'Enabler',
        ], reason: 'announced although the campus is open');
        expect(pendingRoleFor(a, enablerWorkspace: true), 'Enabler');
      },
    );

    test('a verified Zonal Campus Lead gets their zone, and nothing else', () {
      final a = derive(
        ['Student', 'Zonal Campus Lead'],
        verified: {'zonal campus lead': true},
      );
      expect(a.zonal, WorkspaceState.open);
      expect(a.district, WorkspaceState.hidden);
      expect(a.campus, WorkspaceState.hidden, reason: 'not campus staff');
    });

    test('an unverified District Campus Lead is pending', () {
      final a = derive(['District Campus Lead']);
      expect(a.district, WorkspaceState.pending);
      expect(a.zonal, WorkspaceState.hidden);
    });

    test('a lead holding both regional roles gets both, decided apiece', () {
      final a = derive(
        ['Zonal Campus Lead', 'District Campus Lead'],
        verified: {'district campus lead': true},
      );
      expect(a.district, WorkspaceState.open);
      expect(a.zonal, WorkspaceState.pending);
    });

    test('a verified Intern gets the intern workspace, and nothing else', () {
      final a = derive(['Student', 'Intern'], verified: {'intern': true});
      expect(a.intern, WorkspaceState.open);
      expect([
        a.mentor,
        a.campus,
        a.enablerCampuses,
        a.admin,
      ], everyElement(WorkspaceState.hidden));
    });

    test('an unverified Intern waits', () {
      expect(derive(['Intern']).intern, WorkspaceState.pending);
      expect(
        derive(['Intern'], verified: {'intern': false}).intern,
        WorkspaceState.pending,
      );
    });

    // The backend's intern endpoints ask for the Intern role itself; a Lead
    // is given both.
    test('only the Intern role opens the intern workspace', () {
      expect(
        derive(
          ['Student', 'Intern Lead', 'Admins', 'Mentor'],
          verified: {'student': true, 'intern lead': true, 'admins': true},
        ).intern,
        WorkspaceState.hidden,
      );
      expect(
        derive(
          ['Intern', 'Intern Lead'],
          verified: {'intern': true, 'intern lead': true},
        ).intern,
        WorkspaceState.open,
      );
      // Verified, but the role is gone.
      expect(
        derive(['Student'], verified: {'intern': true}).intern,
        WorkspaceState.hidden,
      );
    });

    test('an intern who is also a mentor and an enabler: each on its own', () {
      final a = derive(
        ['Intern', 'Mentor', 'Enabler'],
        apps: ['PENDING'],
        verified: {'intern': true, 'enabler': true},
      );
      expect(a.intern, WorkspaceState.open);
      expect(a.mentor, WorkspaceState.pending);
      expect(a.campus, WorkspaceState.open);
    });

    test('an unverified Campus Lead gets no approvals', () {
      final a = derive(['Campus Lead'], verified: {'campus lead': false});
      expect(a.campus, WorkspaceState.pending);
      expect(a.campusLead, isFalse);
      expect(a.pendingCampusRoles, ['Campus Lead']);
    });

    group('Admin workspace (docs/admin-workspace.md)', () {
      WorkspaceAccess admin(
        List<String> roles, {
        Map<String, bool> verified = const {},
        List<String> grants = const [],
      }) => deriveWorkspaceAccess(
        roles: roles,
        mentorApplications: const [],
        roleVerified: verified,
        dynamicTypes: grants,
      );

      test('a learner sees no Admin workspace and no tools', () {
        final a = admin(['Student'], verified: {'student': true});
        expect(a.admin, WorkspaceState.hidden);
        expect(a.adminTools, isEmpty);
        expect(a.tool(AdminTool.tasks), WorkspaceState.hidden);
        expect(a.pendingAdminRoles, isEmpty);
      });

      test('a verified Admin gets every tool', () {
        final a = admin(['Admins'], verified: {'admins': true});
        expect(a.admin, WorkspaceState.open);
        expect(a.adminTools, AdminTool.values.toSet());
        expect(a.isVerifiedAdmin, isTrue);
        expect(a.hasCapability('Push Notifications'), isTrue);
      });

      test('a Fellow gets tasks, vouchers, short links and the error log', () {
        final a = admin(['Fellow'], verified: {'fellow': true});
        expect(a.admin, WorkspaceState.open);
        expect(a.adminTools, {
          AdminTool.tasks,
          AdminTool.karmaVouchers,
          AdminTool.shortLinks,
          AdminTool.errorLog,
        });
        expect(a.tool(AdminTool.approvals), WorkspaceState.hidden);
      });

      test('an Associate gets the same as a Fellow except the error log', () {
        final a = admin(['Associate'], verified: {'associate': true});
        expect(a.adminTools, {
          AdminTool.tasks,
          AdminTool.karmaVouchers,
          AdminTool.shortLinks,
        });
      });

      test('Tech Team gets the error log; an IG Lead the Interest Groups', () {
        expect(admin(['Tech Team'], verified: {'tech team': true}).adminTools, {
          AdminTool.errorLog,
        });
        expect(admin(['IG Lead'], verified: {'ig lead': true}).adminTools, {
          AdminTool.interestGroups,
        });
      });

      test(
        'the Push Notifications grant opens the push rows, nothing more',
        () {
          final a = admin(
            ['Student'],
            verified: {'student': true},
            grants: ['Push Notifications'],
          );
          expect(a.admin, WorkspaceState.open);
          expect(a.adminTools, {
            AdminTool.announcements,
            AdminTool.pushCampaigns,
            AdminTool.sentHistory,
          });
          // Engine settings stay with Admins.
          expect(a.tool(AdminTool.pushSettings), WorkspaceState.hidden);
          expect(a.hasCapability('Push Notifications'), isTrue);
          expect(a.hasCapability('Other Service'), isFalse);
        },
      );

      test('the Achievement Management grant opens Achievements', () {
        final a = admin(['Student'], grants: ['Achievement Management']);
        expect(a.adminTools, {AdminTool.achievements});
      });

      test("a grant adds to a role's tools", () {
        final a = admin(
          ['Associate'],
          verified: {'associate': true},
          grants: ['Push Notifications'],
        );
        expect(a.adminTools, {
          AdminTool.tasks,
          AdminTool.karmaVouchers,
          AdminTool.shortLinks,
          AdminTool.announcements,
          AdminTool.pushCampaigns,
          AdminTool.sentHistory,
        });
      });

      test('an unverified admin-type role waits, named for the banner', () {
        final fellow = admin(['Fellow'], verified: {'fellow': false});
        expect(fellow.admin, WorkspaceState.pending);
        expect(fellow.adminTools, isEmpty);
        expect(fellow.tool(AdminTool.tasks), WorkspaceState.pending);
        expect(fellow.pendingAdminRoles, ['Fellow']);

        // No verification row at all counts as not verified.
        final unverifiedAdmin = admin(['Admins']);
        expect(unverifiedAdmin.admin, WorkspaceState.pending);
        expect(unverifiedAdmin.isVerifiedAdmin, isFalse);
        expect(unverifiedAdmin.pendingAdminRoles, ['Admins']);
      });

      test('one open tool opens the workspace even with a role pending', () {
        final a = admin(
          ['Fellow', 'Admins'],
          verified: {'fellow': true, 'admins': false},
        );
        expect(a.admin, WorkspaceState.open);
        expect(a.tool(AdminTool.tasks), WorkspaceState.open);
        // Not pending: the workspace is open, so the row is just absent.
        expect(a.tool(AdminTool.members), WorkspaceState.hidden);
        expect(a.pendingAdminRoles, ['Admins']);
      });
    });
  });

  test('role_verification parses case-insensitively and ignores bad rows', () {
    expect(
      parseRoleVerification([
        {'role': 'Enabler', 'is_verified': true},
        {'role': 'Student', 'is_verified': false},
        {'role': null, 'is_verified': true},
        'junk',
      ]),
      {'enabler': true, 'student': false},
    );
    expect(parseRoleVerification(null), isEmpty);
  });

  group('workspaceAccessProvider on the recorded role accounts', () {
    Future<WorkspaceAccess?> accessFor(
      String who, {
      bool expectProfileCall = true,
    }) async {
      final adapter = FakeHttpAdapter({
        _userInfo: (_) => FakeResponse(200, loadFixture('dev/user_info_$who')),
        _mentorStatus: (_) =>
            FakeResponse(200, loadFixture('dev/mentor_status')),
        _profile: (_) =>
            FakeResponse(200, loadFixture('dev/user_profile_$who')),
      });
      final tokens = TokenStorage(FakeSecureStorage());
      await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
      final c = ProviderContainer(
        retry: (_, __) => null,
        overrides: [
          dioProvider.overrideWithValue(fakeDio(adapter)),
          tokenStorageProvider.overrideWithValue(tokens),
        ],
      );
      addTearDown(c.dispose);
      final access = await c.read(workspaceAccessProvider.future);
      final profileCalls = adapter.requests
          .where((r) => r.path == '/api/v1/dashboard/profile/user-profile/')
          .length;
      expect(profileCalls, expectProfileCall ? 1 : 0);
      return access;
    }

    // The recorded mentor is approved, but dev left their Mentor role
    // unverified, which the backend refuses since 7a3dbf50.
    test(
      'mentor: approved with the role unverified waits, after one profile read',
      () async {
        final a = (await accessFor('mentor'))!;
        expect(a.mentor, WorkspaceState.pending);
        expect(a.campus, WorkspaceState.hidden);
      },
    );

    test('enabler: campus and campuses open, not a campus lead', () async {
      final a = (await accessFor('enabler'))!;
      expect(a.campus, WorkspaceState.open);
      expect(a.enablerCampuses, WorkspaceState.open);
      expect(a.campusLead, isFalse);
    });

    test('campus lead: campus open with approvals', () async {
      final a = (await accessFor('campuslead'))!;
      expect(a.campus, WorkspaceState.open);
      expect(a.campusLead, isTrue);
      expect(a.enablerCampuses, WorkspaceState.hidden);
    });
  });
}
