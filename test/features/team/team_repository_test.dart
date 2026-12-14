import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/features/team/domain/entities/announcement.dart';
import 'package:mulearn_app/features/team/domain/entities/campaign_draft.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/domain/entities/push_stats.dart';
import 'package:mulearn_app/features/team/domain/entities/push_test_result.dart';
import 'package:mulearn_app/features/team/domain/repositories/team_repository.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'team_test_support.dart';

TeamRepository repoFor(FakeHttpAdapter adapter) {
  final container = ProviderContainer(
    overrides: [dioProvider.overrideWithValue(fakeDio(adapter))],
  );
  addTearDown(container.dispose);
  return container.read(teamRepositoryProvider);
}

const _broadcasts = '$teamBase/notification/broadcast/list/all/';
const _campaigns = '$teamBase/push/admin/campaigns/';
const _activity = '$teamBase/notification/activity-log/';
const _colleges = '$teamBase/dashboard/organisation/institutes/college/';
const _audienceOptions = '$teamBase/push/admin/audience-options/';
const _test = '$teamBase/push/admin/test/';
const _stats = '$teamBase/push/admin/stats/';

void main() {
  test(
    'announcements: total from count, source mapped, unknown is system',
    () async {
      final adapter = teamAdapter({
        'GET $_broadcasts': (_) =>
            FakeResponse(200, loadFixture('serializer/team_broadcasts_page')),
      });
      final page = await repoFor(adapter).announcements(1);
      expect(page.total, 45);
      expect(page.hasNext, isTrue);
      expect(page.items, hasLength(2));
      expect(page.items[0].source, AnnouncementSource.team);
      expect(page.items[0].targetName, 'Global (All Users)');
      expect(page.items[0].createdByName, 'Asha Nair');
      expect(page.items[0].expiresAt, DateTime.utc(2026, 11, 23, 9, 30));
      expect(page.items[1].source, AnnouncementSource.system);
      expect(page.items[1].url, isNull);
      final query = callsTo(
        adapter,
        'GET',
        _broadcasts,
      ).single.uri.queryParameters;
      expect(query, {'page': '1', 'page_size': '20'});
    },
  );

  test('createCampaign posts the audience and a UTC scheduled_at', () async {
    final first =
        ((loadFixture('serializer/team_campaigns')['response']
                as Map)['campaigns']
            as List)[0];
    final adapter = teamAdapter({
      'POST $_campaigns': (_) =>
          FakeResponse(200, okEnvelope(first, message: 'Campaign saved.')),
    });
    final created = await repoFor(adapter).createCampaign(
      CampaignDraft(
        title: 'Streak week',
        body: 'Seven days in a row earns a badge.',
        route: '/tasks',
        audienceType: AudienceType.roles,
        audienceIds: const ['Mentor', 'Student'],
        scheduledAt: DateTime.utc(2026, 11, 20, 4, 30),
      ),
    );
    final sent = callsTo(adapter, 'POST', _campaigns).single.data as Map;
    expect(sent, {
      'title': 'Streak week',
      'body': 'Seven days in a row earns a badge.',
      'route': '/tasks',
      'audience': {
        'type': 'roles',
        'ids': ['Mentor', 'Student'],
      },
      'scheduled_at': '2026-11-20T04:30:00.000Z',
      'respect_quiet_hours': true,
    });
    expect(created.status, CampaignStatus.scheduled);
    expect(created.audienceType, AudienceType.roles);
    expect(created.audienceIds, ['Mentor', 'Student']);
    expect(created.targetCount, 1200);
  });

  test('campaigns parses the list and nullable fields', () async {
    final adapter = teamAdapter({
      'GET $_campaigns': (_) =>
          FakeResponse(200, loadFixture('serializer/team_campaigns')),
    });
    final list = await repoFor(adapter).campaigns();
    expect(list, hasLength(2));
    expect(list[1].status, CampaignStatus.sent);
    expect(list[1].audienceType, AudienceType.all);
    expect(list[1].route, isNull);
    expect(list[1].scheduledAt, isNull);
    expect(list[1].sentAt, DateTime.utc(2026, 11, 10, 8, 5));
    expect(list[1].createdBy, isNull);
    expect(list[1].respectQuietHours, isFalse);
  });

  test('campaignAction hits the send path', () async {
    final adapter = teamAdapter({
      'POST ${_campaigns}c1/send/': (_) => FakeResponse(
        200,
        okEnvelope({'status': 'sending'}, message: 'Sending started.'),
      ),
    });
    await repoFor(adapter).campaignAction('c1', CampaignAction.send);
    expect(callsTo(adapter, 'POST', '${_campaigns}c1/send/'), hasLength(1));
  });

  test('sendTestPush posts the text and route and reads the result', () async {
    final adapter = teamAdapter({
      'POST $_test': (_) => FakeResponse(
        200,
        okEnvelope({
          'sent': 2,
          'failed': 1,
          'skipped': {'skipped_quiet': 1},
          'deferred': 0,
          'retry_after': 0,
        }, message: 'Test push sent to your devices.'),
      ),
    });
    final result = await repoFor(
      adapter,
    ).sendTestPush(title: 'Hi', body: 'There', route: '/events');
    expect(result, const PushTestResult(sent: 2, failed: 1));
    expect(callsTo(adapter, 'POST', _test).single.data, {
      'title': 'Hi',
      'body': 'There',
      'route': '/events',
    });
  });

  test('sendTestPush failure throws ApiException with the message', () async {
    final adapter = teamAdapter({
      'POST $_test': (_) =>
          FakeResponse(400, failure('Push is not configured on this server.')),
    });
    await expectLater(
      repoFor(adapter).sendTestPush(title: 'Hi', body: 'There'),
      throwsA(
        isA<ApiException>().having(
          (e) => e.message,
          'message',
          'Push is not configured on this server.',
        ),
      ),
    );
  });

  test('a test push that reached no phone drops the raw result', () async {
    final adapter = teamAdapter({
      'POST $_test': (_) => FakeResponse(
        400,
        failure(
          'No push was sent: register this account on a phone first '
          "({'sent': 0, 'failed': 0, 'skipped': {'no_device': 1}, "
          "'deferred': 0, 'retry_after': 0}).",
        ),
      ),
    });
    await expectLater(
      repoFor(adapter).sendTestPush(title: 'Hi', body: 'There'),
      throwsA(
        isA<ApiException>()
            .having(
              (e) => e.message,
              'message',
              'No push was sent: register this account on a phone first.',
            )
            .having((e) => e.statusCode, 'statusCode', 400),
      ),
    );
  });

  group('a test push that reached no phone says why', () {
    // Older backends blame a missing phone whatever the cause and append
    // the raw delivery result.
    FakeHttpAdapter oldBackend(String result) => teamAdapter({
      'POST $_test': (_) => FakeResponse(
        400,
        failure(
          'No push was sent: register this account on a phone first '
          '($result).',
        ),
      ),
    });

    Future<void> says(FakeHttpAdapter adapter, String message) => expectLater(
      repoFor(adapter).sendTestPush(title: 'Hi', body: 'There'),
      throwsA(isA<ApiException>().having((e) => e.message, 'message', message)),
    );

    test('paused, from an older backend', () async {
      await says(
        oldBackend(
          "{'sent': 0, 'failed': 0, 'skipped': {'skipped_disabled': 1}, "
          "'deferred': 0, 'retry_after': 0}",
        ),
        'Pushes are paused for everyone. Turn them back on in Push '
        'settings, then send the test again.',
      );
    });

    test('throttled, from an older backend', () async {
      await says(
        oldBackend(
          "{'sent': 0, 'failed': 0, 'skipped': {}, 'deferred': 1, "
          "'retry_after': 42}",
        ),
        "This minute's sending limit is used up. Try again in 42 seconds.",
      );
    });

    test('refused by Firebase, from an older backend', () async {
      await says(
        oldBackend(
          "{'sent': 0, 'failed': 2, 'skipped': {}, 'deferred': 0, "
          "'retry_after': 0}",
        ),
        'Firebase refused the push to your phone. Try again, or sign in '
        'to the app again on the phone to refresh it.',
      );
    });

    test('no phone, from an older backend', () async {
      await says(
        oldBackend(
          "{'sent': 0, 'failed': 0, 'skipped': {'no_device': 1}, "
          "'deferred': 0, 'retry_after': 0}",
        ),
        'No push was sent: register this account on a phone first.',
      );
    });

    test("a current backend's sentence passes through", () async {
      const sentence =
          'Pushes are paused for everyone. Turn them back on in Push '
          'settings, then send the test again.';
      final adapter = teamAdapter({
        'POST $_test': (_) => FakeResponse(400, {
          ...failure(sentence),
          'response': {
            'sent': 0,
            'failed': 0,
            'skipped': {'skipped_disabled': 1},
            'deferred': 0,
            'retry_after': 0,
            'reason': 'paused',
          },
        }),
      });
      await says(adapter, sentence);
    });
  });

  test('pushStats asks for the days and adds up the rows', () async {
    final adapter = teamAdapter({
      'GET $_stats': (_) => FakeResponse(
        200,
        okEnvelope({
          'days': 7,
          'devices': {'devices': 12, 'users': 9},
          'rows': [
            {
              'source': 'campaign',
              'kind': 'CAMPAIGN',
              'status': 'sent',
              'n': 5,
              'opened': 2,
            },
            {'source': 'campaign', 'kind': 'CAMPAIGN', 'status': 'failed'},
            // Malformed: skipped, the rest still shows.
            {'source': 'test', 'status': 'sent', 'n': 1},
          ],
          'variants': <Object>[],
        }),
      ),
    });
    final stats = await repoFor(adapter).pushStats(7);
    expect(callsTo(adapter, 'GET', _stats).single.uri.queryParameters, {
      'days': '7',
    });
    expect(stats.days, 7);
    expect(stats.devices, 12);
    expect(stats.users, 9);
    expect(stats.rows, const [
      PushStatsRow(
        source: 'campaign',
        kind: 'CAMPAIGN',
        status: 'sent',
        count: 5,
        opened: 2,
      ),
      PushStatsRow(
        source: 'campaign',
        kind: 'CAMPAIGN',
        status: 'failed',
        count: 0,
        opened: 0,
      ),
    ]);
  });

  test(
    'pushStats splits each copy version into its reminder and key',
    () async {
      final adapter = teamAdapter({
        'GET $_stats': (_) => FakeResponse(
          200,
          okEnvelope({
            'days': 14,
            'devices': {'devices': 0, 'users': 0},
            'rows': <Object>[],
            'variants': [
              {'variant': 'STREAK_RESCUE:b', 'sent': 10, 'opened': 4},
              // A key may hold a colon: only the first one splits.
              {'variant': 'COMEBACK:legacy:2', 'sent': 3, 'opened': 0},
              {'variant': 'OLD', 'sent': 1},
              // Malformed: skipped, the rest still shows.
              {'sent': 5, 'opened': 1},
            ],
          }),
        ),
      });
      final stats = await repoFor(adapter).pushStats(14);
      expect(stats.versions, const [
        PushVersionStat(group: 'STREAK_RESCUE', key: 'b', sent: 10, opened: 4),
        PushVersionStat(group: 'COMEBACK', key: 'legacy:2', sent: 3, opened: 0),
        PushVersionStat(group: 'OLD', key: '', sent: 1, opened: 0),
      ]);
    },
  );

  test('pushStats from a backend without variants has no versions', () async {
    final adapter = teamAdapter({
      'GET $_stats': (_) => FakeResponse(
        200,
        okEnvelope({
          'days': 14,
          'devices': {'devices': 0, 'users': 0},
          'rows': <Object>[],
        }),
      ),
    });
    expect((await repoFor(adapter).pushStats(14)).versions, isEmpty);
  });

  test('an unknown campaign status or audience type is not trusted', () async {
    Map<String, dynamic> campaign(String status, String type) => {
      'id': 'c1',
      'title': 'T',
      'body': 'B',
      'audience': {'type': type, 'ids': <String>[]},
      'status': status,
      'created_at': '2026-11-18T08:00:00Z',
    };
    final adapter = teamAdapter({
      'GET $_campaigns': (_) => FakeResponse(
        200,
        okEnvelope({
          'campaigns': [campaign('paused', 'everyone-else')],
        }),
      ),
    });
    final list = await repoFor(adapter).campaigns();
    // Never Send or Cancel, and never "Everyone".
    expect(list.single.status, CampaignStatus.unknown);
    expect(list.single.audienceType, AudienceType.custom);
  });

  test('an unknown status in the activity log reads as unknown, and missing '
      'counts as 0', () async {
    final adapter = teamAdapter({
      'GET $_activity': (_) => FakeResponse(
        200,
        okEnvelope({
          'data': [
            {
              'id': 'l1',
              'action': 'PUSH_CAMPAIGN_SEND',
              'label': 'Sent push campaign',
              'created_at': '2026-11-17T10:05:00+00:00',
              'entity_name': 'push_campaign',
              'entity_id': 'c1',
              'campaign': {'status': 'paused', 'target_count': 7},
            },
          ],
          'pagination': {'count': 1, 'totalPages': 1, 'isNext': false},
        }),
      ),
    });
    final page = await repoFor(adapter).activity(1);
    final campaign = page.items.single.campaign!;
    expect(campaign.status, CampaignStatus.unknown);
    expect(campaign.targetCount, 7);
    expect(campaign.sentCount, 0);
    expect(campaign.skippedCount, 0);
    expect(campaign.failedCount, 0);
  });

  test('activity sends pageIndex, perPage and action', () async {
    final adapter = teamAdapter({
      'GET $_activity': (_) =>
          FakeResponse(200, loadFixture('serializer/team_activity_page')),
    });
    final page = await repoFor(
      adapter,
    ).activity(2, action: 'PUSH_CAMPAIGN_SEND');
    final query = callsTo(adapter, 'GET', _activity).single.uri.queryParameters;
    expect(query, {
      'pageIndex': '2',
      'perPage': '20',
      'action': 'PUSH_CAMPAIGN_SEND',
    });
    expect(page.hasNext, isTrue);
    expect(page.items, hasLength(3));
    expect(page.items[0].actorName, 'Asha Nair');
    expect(page.items[0].actorMuid, 'asha@mulearn');
    expect(page.items[0].roles, ['Admins']);
    expect(page.items[0].audienceSize, 1200);
    expect(page.items[0].createdAt, DateTime.utc(2026, 11, 17, 10, 5));
    expect(page.items[0].title, 'Streak week');
    expect(page.items[0].entityName, 'push_campaign');
    expect(page.items[0].entityId, 'c1000000-0000-4000-8000-000000000001');
    expect(page.items[0].campaign?.status, CampaignStatus.sent);
    expect(page.items[0].campaign?.targetCount, 1200);
    expect(page.items[0].campaign?.sentCount, 1100);
    expect(page.items[0].campaign?.skippedCount, 60);
    expect(page.items[0].campaign?.failedCount, 40);
    expect(page.items[0].newData, isEmpty);
    expect(page.items[1].title, '600 announcements');
    expect(page.items[1].oldData?['count'], 600);
    expect(page.items[1].campaign, isNull);
    expect(page.items[2].entityName, 'push_campaign');
    expect(page.items[2].campaign, isNull);
  });

  test('activity without an action omits the filter', () async {
    final adapter = teamAdapter({
      'GET $_activity': (_) =>
          FakeResponse(200, loadFixture('serializer/team_activity_page')),
    });
    await repoFor(adapter).activity(1);
    final query = callsTo(adapter, 'GET', _activity).single.uri.queryParameters;
    expect(query.containsKey('action'), isFalse);
  });

  test('searchColleges under 2 characters makes no request', () async {
    final adapter = teamAdapter();
    expect(await repoFor(adapter).searchColleges('a'), isEmpty);
    expect(adapter.requests, isEmpty);
  });

  test('searchColleges queries search and perPage', () async {
    final adapter = teamAdapter({
      'GET $_colleges': (_) => FakeResponse(
        200,
        okEnvelope({
          'data': [
            {
              'id': 'o1',
              'title': 'College of Engineering Trivandrum',
              'code': 'CET',
            },
          ],
        }),
      ),
    });
    final colleges = await repoFor(adapter).searchColleges('Engin');
    expect(colleges.single.id, 'o1');
    expect(colleges.single.title, 'College of Engineering Trivandrum');
    final query = callsTo(adapter, 'GET', _colleges).single.uri.queryParameters;
    expect(query, {'search': 'Engin', 'perPage': '20'});
  });

  test('searchPeople pages μIDs by keyset with the trimmed query', () async {
    final adapter = teamAdapter({
      'GET $_audienceOptions': (_) => FakeResponse(
        200,
        okEnvelope({
          'options': [
            {'id': 'asha@mulearn', 'label': 'Asha Nair (asha@mulearn)'},
          ],
          'pagination': {
            'pageIndex': 2,
            'perPage': 25,
            'hasNext': true,
            'nextCursor': 'asha@mulearn',
          },
        }),
      ),
    });
    final page = await repoFor(
      adapter,
    ).searchPeople(' asha ', pageIndex: 2, after: 'aa@mulearn');

    expect(page.items.single.id, 'asha@mulearn');
    expect(page.items.single.title, 'Asha Nair (asha@mulearn)');
    expect(page.hasNext, isTrue);
    expect(page.nextCursor, 'asha@mulearn');
    expect(
      callsTo(adapter, 'GET', _audienceOptions).single.uri.queryParameters,
      {
        'type': 'muids',
        'pageIndex': '2',
        'perPage': '25',
        'search': 'asha',
        'after': 'aa@mulearn',
      },
    );
  });

  test('interestGroups maps name to title', () async {
    final adapter = teamAdapter({
      'GET $teamBase/dashboard/ig/list/': (_) => FakeResponse(
        200,
        okEnvelope({
          'interestGroup': [
            {'id': 'ig1', 'name': 'Web Development', 'members': 10},
          ],
        }),
      ),
    });
    final igs = await repoFor(adapter).interestGroups();
    expect(igs.single.id, 'ig1');
    expect(igs.single.title, 'Web Development');
  });

  test('roles maps id and title', () async {
    final adapter = teamAdapter({
      'GET $teamBase/register/role/list/': (_) => FakeResponse(
        200,
        okEnvelope({
          'roles': [
            {'id': 'r1', 'title': 'Mentor'},
          ],
        }),
      ),
    });
    final roles = await repoFor(adapter).roles();
    expect(roles.single.title, 'Mentor');
  });

  test('announcement writes use the broadcast paths', () async {
    final row =
        ((loadFixture('serializer/team_broadcasts_page')['response']
                as Map)['results']
            as List)[0];
    final adapter = teamAdapter({
      'POST $teamBase/notification/admin/broadcast/': (_) => FakeResponse(
        200,
        okEnvelope({}, message: 'Broadcast dispatched successfully.'),
      ),
      'DELETE $teamBase/notification/broadcast/delete/id/b1/': (_) =>
          FakeResponse(200, okEnvelope({})),
      'DELETE $teamBase/notification/broadcast/delete/all/': (_) =>
          FakeResponse(200, okEnvelope({})),
      'PATCH $teamBase/notification/broadcast/update/id/b1/': (_) =>
          FakeResponse(200, okEnvelope(row)),
    });
    final repo = repoFor(adapter);
    await repo.sendToEveryone(
      title: 'Hi',
      description: 'There',
      redirectUrl: '/events',
      expiresInDays: 3,
    );
    expect(
      callsTo(
        adapter,
        'POST',
        '$teamBase/notification/admin/broadcast/',
      ).single.data,
      {
        'title': 'Hi',
        'description': 'There',
        'redirect_url': '/events',
        'expires_in_days': 3,
      },
    );
    final updated = await repo.updateAnnouncement(
      'b1',
      title: 'New',
      expiresAt: DateTime.utc(2026, 12),
    );
    expect(
      callsTo(
        adapter,
        'PATCH',
        '$teamBase/notification/broadcast/update/id/b1/',
      ).single.data,
      {'title': 'New', 'expires_at': '2026-12-01T00:00:00.000Z'},
    );
    expect(updated.id, 'b1000000-0000-4000-8000-000000000001');
    await repo.deleteAnnouncement('b1');
    await repo.deleteAllAnnouncements();
    expect(adapter.requests.where((r) => r.method == 'DELETE'), hasLength(2));
  });
}
