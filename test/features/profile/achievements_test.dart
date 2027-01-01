import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/config/feature_flags.dart';
import 'package:mulearn_app/core/data/location_remote_datasource.dart';
import 'package:mulearn_app/core/design_system/design_system.dart'
    show MuNavCapsule, MuNavItem, MuSpacing;
import 'package:mulearn_app/core/design_system/input/mu_button.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:mulearn_app/features/profile/data/dtos/achievement_progress_dto.dart';
import 'package:mulearn_app/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:mulearn_app/features/profile/domain/achievement_sections.dart';
import 'package:mulearn_app/features/profile/domain/entities/vc_credential_info.dart';
import 'package:mulearn_app/features/profile/domain/entities/vc_credential_type.dart';
import 'package:mulearn_app/features/profile/domain/entities/vc_subject_info.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/achievements_tab.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _muid = 'qastudentone@mulearn';
final _earned = ApiPaths.userAchievements(_muid);
const _eligible = '/api/v1/dashboard/achievement/eligible/';
const _progress = '/api/v1/dashboard/achievement/progress/';
const _catalog = '/api/v1/dashboard/achievement/list/';

/// FEAT-06: `eligible/`, `progress/`, `claim/<id>/` (achievement_views.py:442-554;
/// claim_achievement in mu_celery/achievement_tasks.py). Recorded on dev with
/// two QA-only badges (milestone total_karma ≥ 0 and ≥ 500), then removed.
void main() {
  List<Map<String, dynamic>> listOf(String fixture) =>
      (loadFixtureResponse(fixture)! as List<dynamic>)
          .cast<Map<String, dynamic>>();

  group('progress items', () {
    test('eligible and progress replies parse', () {
      final eligible = listOf(
        'dev/achievement_eligible',
      ).map((j) => AchievementProgressDto.fromJson(j).toDomain()).toList();
      final progress = listOf(
        'dev/achievement_progress',
      ).map((j) => AchievementProgressDto.fromJson(j).toDomain()).toList();

      expect(eligible.single.name, 'QA Starter Badge');
      expect(eligible.single.eligible, isTrue);
      final rising = progress.firstWhere((p) => p.name == 'QA Rising Badge');
      expect(rising.eligible, isFalse);
      expect(rising.current, 0);
      expect(rising.required, 500);
      expect(rising.percentage, 0);
    });

    test('a progress dict without percentage derives it', () {
      final p = AchievementProgressDto.fromJson({
        'achievement_id': 'a',
        'achievement_name': 'n',
        'eligible': false,
        'reason': 'Streak: 3/10 days',
        'progress': {'current': 3, 'required': 10},
      }).toDomain();

      expect(p.percentage, 30);
    });
  });

  test(
    "In Progress is what's neither earned nor ready to claim (the dashboard's filter)",
    () {
      final progress = listOf(
        'dev/achievement_progress',
      ).map((j) => AchievementProgressDto.fromJson(j).toDomain()).toList();
      final eligible = listOf(
        'dev/achievement_eligible',
      ).map((j) => AchievementProgressDto.fromJson(j).toDomain()).toList();

      final inProgress = inProgressAchievements(
        progress,
        earnedIds: const {},
        eligibleIds: {for (final e in eligible) e.achievementId},
      );

      expect(inProgress.map((p) => p.name), ['QA Rising Badge']);
    },
  );

  group('claim', () {
    ProfileRepositoryImpl repo(FakeHttpAdapter adapter) =>
        ProfileRepositoryImpl(
          remote: ProfileRemoteDataSource(fakeDio(adapter)),
          locationRemote: LocationRemoteDataSource(fakeDio(adapter)),
        );

    test(
      'issueVc sends strict serializer keys and saveIssuedVcUrl accepts empty response',
      () async {
        final adapter = FakeHttpAdapter({
          'POST /api/v1/integrations/qseverse/issue-vc/': (_) =>
              const FakeResponse(200, {
                'hasError': false,
                'statusCode': 200,
                'message': {'general': <String>[]},
                'response': [
                  {
                    'message': 'https://cdn.example.com/qr.png',
                    'subject_info': {
                      'course_name': 'Level 6 Badge',
                      'credential_id': 'cred-1',
                      'credential_type': 'Badge',
                      'did': 'did:qse:123',
                      'email': 'qa@mulearn.org',
                      'full_name': 'QA Student',
                      's3_url': 'https://s3.example.com/vc.png',
                      'template_id': 'tpl-1',
                      'type': 'Badge',
                    },
                  },
                ],
              }),
          'POST /api/v1/dashboard/achievement/issue-vc/': (_) =>
              const FakeResponse(200, {
                'hasError': false,
                'statusCode': 200,
                'message': {
                  'general': ['Achievement issued successfully'],
                },
                'response': <String, dynamic>{},
              }),
        });

        final issued = await repo(adapter).issueVc(
          subjectInfo: const VcSubjectInfo(
            type: VcCredentialType.badge,
            did: 'did:qse:123',
            name: 'QA Student',
            email: 'qa@mulearn.org',
          ),
          credentialInfo: const VcCredentialInfo(
            courseName: 'Level 6 Badge',
            name: 'Level 6 Badge',
            tags: ['Level 6 skill'],
            description: 'Karma level 6 badge',
          ),
          templateId: 'tpl-1',
        );

        expect(
          issued.single.subjectInfo.s3Url,
          'https://s3.example.com/vc.png',
        );
        final vcReq = adapter.requests.firstWhere(
          (r) => r.uri.path == '/api/v1/integrations/qseverse/issue-vc/',
        );
        expect(vcReq.data, {
          'subject_info': {
            'type': 'Badge',
            'did': 'did:qse:123',
            'full_name': 'QA Student',
            'email': 'qa@mulearn.org',
          },
          'credential_info': {
            'name': 'Level 6 Badge',
            'description': 'Karma level 6 badge',
          },
          'template_id': 'tpl-1',
        });

        await repo(adapter).saveIssuedVcUrl(
          achievementId: 'ach-uuid',
          vcUrl: 'https://s3.example.com/vc.png',
        );
        final saveReq = adapter.requests.last;
        expect(saveReq.data, {
          'achievement_id': 'ach-uuid',
          'vc_url': 'https://s3.example.com/vc.png',
        });
      },
    );

    test(
      'a claim posts to claim/<id>/ and returns the backend message',
      () async {
        final adapter = FakeHttpAdapter({
          'POST /api/v1/dashboard/achievement/claim/a1/': (_) =>
              FakeResponse(200, loadFixture('dev/achievement_claim_ok')),
        });

        final result = await repo(adapter).claimAchievement('a1');

        expect(result.achievementName, 'QA Starter Badge');
        expect(result.message, 'Achievement claimed successfully!');
        expect(result.vcPending, isFalse);
      },
    );

    test("a refused claim surfaces the backend's reason", () async {
      final adapter = FakeHttpAdapter({
        'POST /api/v1/dashboard/achievement/claim/a1/': (_) =>
            FakeResponse(400, loadFixture('dev/achievement_claim_repeat')),
      });

      await expectLater(
        repo(adapter).claimAchievement('a1'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.message,
            'message',
            'Achievement already claimed',
          ),
        ),
      );
    });
  });

  group('tab', () {
    late FakeHttpAdapter adapter;
    var claimed = false;

    setUp(() {
      claimed = false;
      adapter = FakeHttpAdapter({
        'GET $_earned': (_) => claimed
            ? FakeResponse(200, loadFixture('dev/achievement_user_earned'))
            : const FakeResponse(200, {
                'hasError': false,
                'statusCode': 200,
                'message': {'general': <String>[]},
                'response': <Object>[],
              }),
        'GET $_eligible': (_) => claimed
            ? const FakeResponse(200, {
                'hasError': false,
                'statusCode': 200,
                'message': {'general': <String>[]},
                'response': <Object>[],
              })
            : FakeResponse(200, loadFixture('dev/achievement_eligible')),
        'GET $_progress': (_) =>
            FakeResponse(200, loadFixture('dev/achievement_progress')),
        'GET $_catalog': (_) =>
            FakeResponse(200, loadFixture('dev/achievement_catalog')),
        'POST /api/v1/dashboard/achievement/claim/f98238dc-b660-4dcf-aa63-e765fadeb4a3/':
            (_) {
              claimed = true;
              return FakeResponse(200, loadFixture('dev/achievement_claim_ok'));
            },
      });
    });

    Future<void> pumpTab(WidgetTester tester, {bool own = true}) async {
      final tokens = TokenStorage(FakeSecureStorage());
      await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
      final container = ProviderContainer(
        retry: (_, __) => null,
        overrides: [
          dioProvider.overrideWithValue(fakeDio(adapter)),
          tokenStorageProvider.overrideWithValue(tokens),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            home: Scaffold(
              body: AchievementsTab(
                muid: _muid,
                userName: 'QA',
                isOwnProfile: own,
              ),
            ),
          ),
        ),
      );
      await settle(tester);
    }

    testWidgets('your own profile: Earned, Eligible and In Progress', (
      tester,
    ) async {
      await pumpTab(tester);

      expect(find.text('Earned'), findsOneWidget);
      expect(find.text('Eligible'), findsOneWidget);
      expect(find.text('In Progress'), findsOneWidget);

      await tester.tap(find.text('In Progress'));
      await settle(tester);
      expect(find.text('QA Rising Badge'), findsOneWidget);
      expect(find.text('0 / 500'), findsOneWidget);
    });

    testWidgets('claiming moves a badge from Eligible to Earned', (
      tester,
    ) async {
      await pumpTab(tester);
      await tester.tap(find.text('Eligible'));
      await settle(tester);

      await tester.tap(find.widgetWithText(MuButton, 'Claim'));
      await settle(tester);

      expect(
        adapter.requests.where((RequestOptions r) => r.method == 'POST'),
        hasLength(1),
      );
      expect(find.text('Achievement claimed successfully!'), findsOneWidget);
      // Toasts drop in from the top; in this bare harness the tabs sit at
      // the very top, so let the toast leave before tapping one.
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Earned'));
      await settle(tester);
      expect(find.text('QA Starter Badge'), findsOneWidget);
    });

    testWidgets("someone else's profile shows only what they earned", (
      tester,
    ) async {
      claimed = true;
      await pumpTab(tester, own: false);

      expect(find.text('Eligible'), findsNothing);
      expect(find.text('QA Starter Badge'), findsOneWidget);
      expect(
        adapter.requests.where((RequestOptions r) => r.uri.path == _eligible),
        isEmpty,
      );
    });

    /// The profile page's layout: the tab inside the page's own scroll, with
    /// the floating nav over the bottom of the screen.
    ///
    /// With a [bottomInset] (dp), the page sits in the real shell layout:
    /// `Scaffold(extendBody: true)` with the [MuNavCapsule] on a phone whose
    /// system bar is that tall.
    Future<void> pumpInPage(
      WidgetTester tester, {
      bool own = true,
      double bottomInset = 0,
    }) async {
      if (bottomInset > 0) {
        tester.view.physicalSize = const Size(1080, 2340);
        tester.view.devicePixelRatio = 3;
        tester.view.padding = FakeViewPadding(bottom: bottomInset * 3);
        tester.view.viewPadding = FakeViewPadding(bottom: bottomInset * 3);
        addTearDown(tester.view.reset);
      }
      final tokens = TokenStorage(FakeSecureStorage());
      await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
      final container = ProviderContainer(
        retry: (_, _) => null,
        overrides: [
          dioProvider.overrideWithValue(fakeDio(adapter)),
          tokenStorageProvider.overrideWithValue(tokens),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            home: Scaffold(
              extendBody: bottomInset > 0,
              body: SingleChildScrollView(
                child: AchievementsTab(
                  muid: _muid,
                  userName: 'QA',
                  isOwnProfile: own,
                  scrollable: false,
                ),
              ),
              bottomNavigationBar: bottomInset > 0
                  ? MuNavCapsule(
                      items: const [
                        MuNavItem(icon: Icons.home, label: 'Home'),
                        MuNavItem(icon: Icons.person, label: 'You'),
                      ],
                      currentIndex: 1,
                      onSelect: (_) {},
                    )
                  : null,
            ),
          ),
        ),
      );
      await settle(tester);
    }

    /// Space left under [last] at the end of the page's scroll.
    double roomUnder(WidgetTester tester, Finder last) =>
        tester.getRect(find.byType(AchievementsTab)).bottom -
        tester.getRect(last).bottom;

    const nothing = FakeResponse(200, {
      'hasError': false,
      'statusCode': 200,
      'message': {'general': <String>[]},
      'response': <Object>[],
    });

    testWidgets('with nothing earned, what is still to unlock is listed', (
      tester,
    ) async {
      await pumpInPage(tester);

      expect(find.text('No achievements yet.'), findsOneWidget);
      expect(find.text('STILL TO UNLOCK'), findsOneWidget);
      expect(find.text('QA Rising Badge'), findsOneWidget);
      expect(find.text('0 / 500'), findsOneWidget);
      expect(
        roomUnder(tester, find.text('0 / 500')),
        greaterThanOrEqualTo(MuSpacing.navClearance),
      );
    });

    testWidgets('with nothing to claim, what is still to unlock is listed', (
      tester,
    ) async {
      adapter.routes['GET $_eligible'] = (_) => nothing;
      await pumpInPage(tester);
      await tester.tap(find.text('Eligible'));
      await settle(tester);

      expect(
        find.text('Nothing to claim yet. Keep earning karma.'),
        findsOneWidget,
      );
      expect(find.text('STILL TO UNLOCK'), findsOneWidget);
    });

    testWidgets('every empty message stays clear of the floating nav', (
      tester,
    ) async {
      adapter.routes['GET $_eligible'] = (_) => nothing;
      adapter.routes['GET $_progress'] = (_) => nothing;
      await pumpInPage(tester);

      for (final (tab, message) in [
        ('Earned', 'No achievements yet.'),
        ('Eligible', 'Nothing to claim yet. Keep earning karma.'),
        ('In Progress', 'Nothing in progress right now.'),
      ]) {
        await tester.tap(find.text(tab));
        await settle(tester);
        expect(
          roomUnder(tester, find.text(message)),
          greaterThanOrEqualTo(MuSpacing.navClearance),
          reason: tab,
        );
        expect(find.text('STILL TO UNLOCK'), findsNothing, reason: tab);
      }
    });

    testWidgets(
      "empty messages clear the taller nav over Android's 3-button bar",
      (tester) async {
        adapter.routes['GET $_eligible'] = (_) => nothing;
        adapter.routes['GET $_progress'] = (_) => nothing;
        await pumpInPage(tester, bottomInset: 48);

        // The capsule is 64 + 16 + the 48dp bar: taller than the old
        // fixed 104dp clearance.
        final nav = tester.getSize(find.byType(MuNavCapsule)).height;
        expect(nav, greaterThan(MuSpacing.navClearance));
        for (final (tab, message) in [
          ('Earned', 'No achievements yet.'),
          ('Eligible', 'Nothing to claim yet. Keep earning karma.'),
          ('In Progress', 'Nothing in progress right now.'),
        ]) {
          await tester.tap(find.text(tab));
          await settle(tester);
          expect(
            roomUnder(tester, find.text(message)),
            greaterThanOrEqualTo(nav + MuSpacing.space4),
            reason: tab,
          );
        }
      },
    );

    testWidgets('a failed load keeps Retry clear of the floating nav', (
      tester,
    ) async {
      adapter.routes['GET $_earned'] = (_) => const FakeResponse(500, null);
      await pumpInPage(tester);

      expect(
        roomUnder(tester, find.byType(MuButton).last),
        greaterThanOrEqualTo(MuSpacing.navClearance),
      );
    });

    testWidgets("someone else's empty profile shows no locked list", (
      tester,
    ) async {
      await pumpInPage(tester, own: false);

      expect(find.text('No achievements yet.'), findsOneWidget);
      expect(find.text('STILL TO UNLOCK'), findsNothing);
      expect(
        adapter.requests.where((RequestOptions r) => r.uri.path == _progress),
        isEmpty,
      );
      expect(
        roomUnder(tester, find.text('No achievements yet.')),
        greaterThanOrEqualTo(MuSpacing.navClearance),
      );
    });

    testWidgets('non-VC earned badge hides Issue', (tester) async {
      expect(FeatureFlags.vcIssuance, isTrue);

      claimed = true;
      await pumpTab(tester);
      expect(find.text('Issue'), findsNothing);
    });

    testWidgets(
      'QSeverse-linked badge allows onboarding, DID selection and issuance',
      (tester) async {
        const achId = 'ach-qse-1';
        const logId = 'log-qse-1';
        var dids = <String>[];
        final launched = <Uri>[];

        adapter.routes['GET $_earned'] = (_) => const FakeResponse(200, {
          'hasError': false,
          'statusCode': 200,
          'message': {'general': <String>[]},
          'response': [
            {
              'id': logId,
              'user_id': 'user-1',
              'achievement': {
                'id': achId,
                'achievement_name': 'Level 6 Badge',
                'description': 'Karma level 6 badge',
                'icon': '',
                'icon_url': null,
                'level_id': null,
                'tags': ['Level 6'],
                'template_id': 'tpl-6',
              },
              'is_issued': true,
              'vc_url': '',
            },
          ],
        });
        adapter.routes['GET /api/v1/integrations/qseverse/connected-users/search'] =
            (_) => FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {'general': <String>[]},
              'response': {'dids': dids},
            });
        adapter.routes['POST /api/v1/integrations/qseverse/issue-vc/'] = (_) =>
            const FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {'general': <String>[]},
              'response': [
                {
                  'message': 'https://cdn.example.com/qr-issued.png',
                  'subject_info': {
                    'course_name': 'Level 6 Badge',
                    'credential_id': 'cred-6',
                    'credential_type': 'Badge',
                    'did': 'did:qse:wallet-1',
                    'email': 'qa@mulearn.org',
                    'full_name': 'QA',
                    's3_url': 'https://s3.example.com/vc-6.png',
                    'template_id': 'tpl-6',
                    'type': 'Badge',
                  },
                },
              ],
            });
        adapter.routes['POST /api/v1/dashboard/achievement/issue-vc/'] = (_) =>
            const FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {
                'general': ['Achievement issued successfully'],
              },
              'response': <String, dynamic>{},
            });

        final tokens = TokenStorage(FakeSecureStorage());
        await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
        final container = ProviderContainer(
          retry: (_, __) => null,
          overrides: [
            dioProvider.overrideWithValue(fakeDio(adapter)),
            tokenStorageProvider.overrideWithValue(tokens),
            openExternalProvider.overrideWithValue((uri) async {
              launched.add(uri);
              return true;
            }),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const MaterialApp(
              home: Scaffold(
                body: AchievementsTab(
                  muid: _muid,
                  userName: 'QA',
                  userEmail: 'qa@mulearn.org',
                ),
              ),
            ),
          ),
        );
        await settle(tester);

        expect(find.widgetWithText(MuButton, 'Issue'), findsOneWidget);
        await tester.tap(find.widgetWithText(MuButton, 'Issue'));
        await settle(tester);

        expect(find.text('No DID linked yet'), findsOneWidget);
        await tester.tap(find.text('Play Store'));
        await settle(tester);
        expect(
          launched.single.toString(),
          'https://play.google.com/store/apps/details?id=com.qseverse.passport',
        );

        // User links DID in QSeverse and taps Refresh DIDs.
        dids = ['did:qse:wallet-1'];
        await tester.tap(find.text('Refresh DIDs'));
        await settle(tester);

        expect(find.text('did:qse:wallet-1'), findsOneWidget);
        await tester.tap(find.text('Issue credential'));
        await settle(tester);

        final saveReq = adapter.requests.firstWhere(
          (r) => r.uri.path == '/api/v1/dashboard/achievement/issue-vc/',
        );
        // Must pass catalog Achievement.id, NOT UserAchievementsLog.id.
        expect(saveReq.data, {
          'achievement_id': achId,
          'vc_url': 'https://s3.example.com/vc-6.png',
        });
        expect(
          find.text(
            'Issued. Tap the QR to enlarge or scan to add to your wallet.',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets('claiming with vc_pending prompts to issue credential', (
      tester,
    ) async {
      adapter.routes['POST /api/v1/dashboard/achievement/claim/f98238dc-b660-4dcf-aa63-e765fadeb4a3/'] =
          (_) {
            claimed = true;
            return const FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {
                'general': ['Achievement claimed!'],
              },
              'response': {
                'achievement_name': 'QA Starter Badge',
                'vc_pending': true,
              },
            });
          };
      adapter.routes['GET $_earned'] = (_) => claimed
          ? const FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {'general': <String>[]},
              'response': [
                {
                  'id': 'log-1',
                  'user_id': 'u-1',
                  'achievement': {
                    'id': 'f98238dc-b660-4dcf-aa63-e765fadeb4a3',
                    'achievement_name': 'QA Starter Badge',
                    'description': 'Ready for VC',
                    'icon': '',
                    'icon_url': null,
                    'level_id': null,
                    'tags': ['qa'],
                    'template_id': 'tpl-1',
                  },
                  'is_issued': true,
                  'vc_url': '',
                },
              ],
            })
          : const FakeResponse(200, {
              'hasError': false,
              'statusCode': 200,
              'message': {'general': <String>[]},
              'response': <Object>[],
            });

      await pumpTab(tester);
      await tester.tap(find.text('Eligible'));
      await settle(tester);

      await tester.tap(find.widgetWithText(MuButton, 'Claim'));
      await settle(tester);

      expect(find.text('Issue Verifiable Credential?'), findsOneWidget);
      expect(find.text('Issue VC'), findsOneWidget);
    });
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
}
