import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/features/push_admin/data/push_admin_paths.dart';
import 'package:mulearn_app/features/team/data/outreach_paths.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/presentation/providers/campaigns_controller.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'team_test_support.dart';

Future<void> _settle(WidgetTester tester, [int frames = 8]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Finder _rich(String text) => find.textContaining(text, findRichText: true);

Map<String, dynamic> _campaign({
  String id = 'c-new',
  String title = 'Hello',
  String status = 'draft',
  int targetCount = 4120,
  String? scheduledAt,
  Map<String, dynamic> audience = const {'type': 'all', 'ids': <String>[]},
}) => {
  'id': id,
  'title': title,
  'body': 'A short message.',
  'route': null,
  'audience': audience,
  'status': status,
  'scheduled_at': scheduledAt,
  'respect_quiet_hours': true,
  'target_count': targetCount,
  'sent_count': 0,
  'skipped_count': 0,
  'failed_count': 0,
  'created_at': '2026-11-18T08:00:00Z',
  'sent_at': null,
  'created_by': 'Asha Nair',
};

FakeResponse _list(List<Map<String, dynamic>> rows) =>
    FakeResponse(200, okEnvelope({'campaigns': rows}));

/// `GET push/admin/audience-options/` as the backend answers it: role
/// titles (each once), interest groups and colleges ("Title (CODE)") by id,
/// narrowed by `search`, on one page.
FakeResponse _audienceOptions(RequestOptions req) {
  final search = '${req.queryParameters['search'] ?? ''}'.toLowerCase();
  final options = switch (req.queryParameters['type']) {
    'roles' => const [
      {'id': 'Student', 'label': 'Student'},
      {'id': 'Mentor', 'label': 'Mentor'},
      {'id': 'Enabler', 'label': 'Enabler'},
    ],
    'igs' => const [
      {'id': 'ig1', 'label': 'Web'},
    ],
    'colleges' => const [
      {'id': 'col1', 'label': 'Amrita School (AMR)'},
      {'id': 'col2', 'label': 'Govt College (GCK)'},
    ],
    _ => const <Map<String, String>>[],
  };
  return FakeResponse(
    200,
    okEnvelope({
      'options': [
        for (final o in options)
          if (o['label']!.toLowerCase().contains(search)) o,
      ],
      'pagination': {
        'pageIndex': 1,
        'perPage': 25,
        'hasNext': false,
        'nextCursor': null,
      },
    }),
  );
}

Map<String, FakeResponse Function(RequestOptions)> _options() => {
  'GET ${TeamPaths.audienceOptions}': _audienceOptions,
};

/// The audience options asked for, in order.
List<Map<String, String>> _optionQueries(FakeHttpAdapter adapter) => [
  for (final r in callsTo(adapter, 'GET', TeamPaths.audienceOptions))
    r.uri.queryParameters,
];

/// Opens the audience list behind [hint], taps each of [labels] and closes
/// it with Done.
Future<void> _pickFrom(
  WidgetTester tester,
  String hint,
  List<String> labels,
) async {
  await tester.ensureVisible(find.text(hint));
  await tester.tap(find.text(hint));
  await _settle(tester, 12);
  for (final label in labels) {
    await tester.tap(find.text(label));
    await _settle(tester, 2);
  }
  await tester.tap(
    find.widgetWithText(MuButton, 'Done (${labels.length} selected)'),
  );
  await _settle(tester, 12);
}

Future<void> _fillBasics(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField).at(0), 'Hello');
  await tester.enterText(find.byType(TextField).at(1), 'A short message.');
  await _settle(tester, 2);
}

/// Sends to Colleges and picks Amrita School (`col1`).
Future<void> _pickCollege(WidgetTester tester) async {
  await tester.tap(find.text('Colleges'));
  await _settle(tester);
  await _pickFrom(tester, 'Pick colleges', ['Amrita School (AMR)']);
}

/// Picks [label] in the Opens field.
Future<void> _opens(WidgetTester tester, String label) async {
  await tester.tap(find.text('Just open the app'));
  await _settle(tester);
  await tester.tap(find.text(label).last);
  await _settle(tester, 12);
}

/// The test push endpoint's success reply.
FakeResponse _testSent(int sent) => FakeResponse(
  200,
  okEnvelope({
    'sent': sent,
    'failed': 0,
    'skipped': <String, int>{},
    'deferred': 0,
    'retry_after': 0,
  }, message: 'Test push sent to your devices.'),
);

/// `GET /push/admin/stats/` for [days]: 4,100 people on 5,230 phones, a
/// campaign, an activity type and a test push that found no phone, and the
/// reminder copy [variants].
FakeResponse _stats(RequestOptions req, {List<Object> variants = const []}) =>
    FakeResponse(
      200,
      okEnvelope({
        'days': int.parse('${req.queryParameters['days'] ?? 14}'),
        'devices': {'devices': 5230, 'users': 4100},
        'rows': [
          {
            'source': 'campaign',
            'kind': 'CAMPAIGN',
            'status': 'sent',
            'n': 3900,
            'opened': 780,
          },
          {
            'source': 'campaign',
            'kind': 'CAMPAIGN',
            'status': 'skipped_quiet',
            'n': 150,
            'opened': 0,
          },
          {
            'source': 'campaign',
            'kind': 'CAMPAIGN',
            'status': 'failed',
            'n': 70,
            'opened': 0,
          },
          {
            'source': 'activity',
            'kind': 'KARMA_AWARDED',
            'status': 'sent',
            'n': 1200,
            'opened': 300,
          },
          {
            'source': 'test',
            'kind': 'TEST',
            'status': 'no_device',
            'n': 1,
            'opened': 0,
          },
        ],
        'variants': variants,
      }),
    );

List<String?> _statsDays(FakeHttpAdapter adapter) => [
  for (final r in callsTo(adapter, 'GET', OutreachPaths.pushStats))
    r.uri.queryParameters['days'],
];

void main() {
  testWidgets('the list shows status pills, the audience and people counts', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, loadFixture('serializer/team_campaigns')),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);

    expect(find.text('Push campaigns'), findsOneWidget);
    expect(_rich('Streak week'), findsOneWidget);
    expect(
      _rich('Mentor, Student · ~1,200 people · Asha Nair'),
      findsOneWidget,
    );
    expect(_rich('Everyone · ~5,000 people · —'), findsOneWidget);
    expect(find.widgetWithText(MuPill, 'Scheduled'), findsOneWidget);
    expect(find.widgetWithText(MuPill, 'Sent'), findsOneWidget);
  });

  testWidgets('a scheduled campaign shows when it goes out, not Just now', (
    tester,
  ) async {
    final now = teamTestNow.toLocal();
    final tomorrow6pm = DateTime(now.year, now.month, now.day + 1, 18);
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([
        _campaign(
          status: 'scheduled',
          scheduledAt: tomorrow6pm.toUtc().toIso8601String(),
        ),
      ]),
    });
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminPushCampaigns,
    );

    expect(find.text('Tomorrow · 6:00 PM'), findsOneWidget);
    expect(find.text('Just now'), findsNothing);

    unawaited(router.push(RoutePaths.adminPushCampaignPath('c-new')));
    await _settle(tester, 12);
    expect(find.text('Tomorrow · 6:00 PM'), findsWidgets);
  });

  testWidgets('a type the app does not know reads as a custom audience', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([
        _campaign(
          audience: {
            'type': 'cohort',
            'ids': <String>['x'],
          },
        ),
      ]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);

    expect(_rich('Custom audience · ~4,120 people'), findsOneWidget);
    expect(_rich('Everyone'), findsNothing);
  });

  testWidgets('a status the app does not know is neutral, with no actions', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(id: 'c1', status: 'paused')]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);

    expect(find.text('Unknown'), findsOneWidget);
    expect(find.text('Failed'), findsNothing);

    await tester.tap(_rich('Hello'));
    await _settle(tester, 12);

    expect(find.text('Unknown'), findsOneWidget);
    expect(find.text('Send now'), findsNothing);
    expect(find.text('Cancel campaign'), findsNothing);
  });

  testWidgets('a row opens the campaign', (tester) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, loadFixture('serializer/team_campaigns')),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);

    await tester.tap(_rich('Streak week'));
    await _settle(tester, 12);

    expect(find.text('Send now'), findsOneWidget);
    expect(find.text('Cancel campaign'), findsOneWidget);
  });

  testWidgets('roles are sent as titles', (tester) async {
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) => FakeResponse(
        200,
        okEnvelope(_campaign(), message: 'Campaign saved.'),
      ),
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    await tester.tap(find.text('Roles'));
    await _settle(tester);
    // Nothing is asked until the list opens.
    expect(_optionQueries(adapter), isEmpty);
    await _pickFrom(tester, 'Pick roles', ['Student', 'Mentor']);
    expect(_optionQueries(adapter), [
      {'type': 'roles', 'pageIndex': '1', 'perPage': '25'},
    ]);
    await tester.tap(find.text('Save draft'));
    await _settle(tester, 14);

    final sent =
        callsTo(adapter, 'POST', TeamPaths.campaigns).single.data as Map;
    expect(sent['audience'], {
      'type': 'roles',
      'ids': ['Student', 'Mentor'],
    });
    expect(sent['title'], 'Hello');
    expect(sent['body'], 'A short message.');
    expect(sent['route'], isNull);
    expect(sent['respect_quiet_hours'], isTrue);
    // Lands on the new campaign.
    expect(find.text('Send now'), findsOneWidget);
  });

  testWidgets('Everyone is sent with no ids and saves a draft', (tester) async {
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, okEnvelope(_campaign())),
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    await tester.tap(find.text('Save draft'));
    await _settle(tester, 14);

    final sent =
        callsTo(adapter, 'POST', TeamPaths.campaigns).single.data as Map;
    expect(sent['audience'], {'type': 'all', 'ids': <String>[]});
    expect(sent.containsKey('scheduled_at'), isFalse);
    expect(find.text('Draft saved'), findsOneWidget);
    expect(find.text('Send now'), findsOneWidget);
  });

  testWidgets('interest groups are sent by id', (tester) async {
    const audience = {
      'type': 'igs',
      'ids': ['ig1'],
    };
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, okEnvelope(_campaign(audience: audience))),
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(audience: audience)]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    await tester.tap(find.text('Interest groups'));
    await _settle(tester);
    await tester.tap(find.text('Save draft'));
    await _settle(tester);
    expect(find.text('Pick at least one interest group.'), findsOneWidget);
    expect(callsTo(adapter, 'POST', TeamPaths.campaigns), isEmpty);

    await _pickFrom(tester, 'Pick interest groups', ['Web']);
    expect(find.text('Pick at least one interest group.'), findsNothing);
    expect(_optionQueries(adapter).single['type'], 'igs');
    await tester.tap(find.text('Save draft'));
    await _settle(tester, 14);

    final sent =
        callsTo(adapter, 'POST', TeamPaths.campaigns).single.data as Map;
    expect(sent['audience'], audience);
  });

  testWidgets('colleges are sent by id', (tester) async {
    const audience = {
      'type': 'colleges',
      'ids': ['col1'],
    };
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, okEnvelope(_campaign(audience: audience))),
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(audience: audience)]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    await _pickCollege(tester);
    await tester.tap(find.text('Save draft'));
    await _settle(tester, 14);

    final sent =
        callsTo(adapter, 'POST', TeamPaths.campaigns).single.data as Map;
    expect(sent['audience'], audience);
  });

  testWidgets('colleges are listed at once and searched by name or code', (
    tester,
  ) async {
    final adapter = teamAdapter(_options());
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await tester.tap(find.text('Colleges'));
    await _settle(tester);
    await tester.tap(find.text('Pick colleges'));
    await _settle(tester, 12);
    // Same-named colleges tell apart by their code.
    expect(find.text('Amrita School (AMR)'), findsOneWidget);
    expect(find.text('Govt College (GCK)'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(MuSearchField),
        matching: find.byType(TextField),
      ),
      'gck',
    );
    await tester.pump(const Duration(milliseconds: 400));
    await _settle(tester, 4);
    expect(find.text('Amrita School (AMR)'), findsNothing);
    expect(_optionQueries(adapter), [
      {'type': 'colleges', 'pageIndex': '1', 'perPage': '25'},
      {'type': 'colleges', 'pageIndex': '1', 'perPage': '25', 'search': 'gck'},
    ]);
    await tester.tap(find.text('Govt College (GCK)'));
    await _settle(tester, 2);
    await tester.tap(find.widgetWithText(MuButton, 'Done (1 selected)'));
    await _settle(tester, 12);

    // The pick is a removable chip.
    expect(find.text('Govt College (GCK)'), findsOneWidget);
    expect(find.byTooltip('Remove Govt College (GCK)'), findsOneWidget);
    // The remove button is a full touch target.
    final size = tester.getSize(find.byTooltip('Remove Govt College (GCK)'));
    expect(size.width, greaterThanOrEqualTo(MuSizes.touchMin));
    expect(size.height, greaterThanOrEqualTo(MuSizes.touchMin));
    // Tapping it takes the college off the audience.
    await tester.tap(find.byTooltip('Remove Govt College (GCK)'));
    await _settle(tester, 2);
    expect(find.text('Govt College (GCK)'), findsNothing);
  });

  testWidgets('a list that fails to load offers Try again', (tester) async {
    var fail = true;
    final adapter = teamAdapter({
      'GET ${TeamPaths.audienceOptions}': (req) =>
          fail ? FakeResponse(500, failure('Down.')) : _audienceOptions(req),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await tester.tap(find.text('Interest groups'));
    await _settle(tester);
    await tester.tap(find.text('Pick interest groups'));
    await _settle(tester, 12);
    expect(find.text('Web'), findsNothing);

    fail = false;
    await tester.tap(find.widgetWithText(MuButton, 'Try again'));
    await _settle(tester, 6);
    expect(find.text('Web'), findsOneWidget);
  });

  testWidgets('Send now confirms with the people count, then posts', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
      'POST ${TeamPaths.campaignAction('c-new', 'send')}': (_) =>
          FakeResponse(200, okEnvelope(null, message: 'Sending.')),
    });
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminPushCampaignPath('c-new'),
    );

    await tester.tap(find.text('Send now'));
    await _settle(tester, 12);

    expect(find.text('This goes to about 4,120 people.'), findsOneWidget);
    expect(
      callsTo(adapter, 'POST', TeamPaths.campaignAction('c-new', 'send')),
      isEmpty,
    );

    await tester.tap(find.text('Send'));
    await _settle(tester, 12);

    expect(
      callsTo(adapter, 'POST', TeamPaths.campaignAction('c-new', 'send')),
      hasLength(1),
    );
    router.go(RoutePaths.admin);
    await _settle(tester);
  });

  testWidgets(
    'Send now on a scheduled campaign says it replaces the schedule',
    (tester) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([
          _campaign(status: 'scheduled', scheduledAt: '2026-11-25T10:00:00Z'),
        ]),
      });
      await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminPushCampaignPath('c-new'),
      );

      await tester.tap(find.text('Send now'));
      await _settle(tester, 12);

      expect(
        find.text('This goes to about 4,120 people. It replaces the schedule.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('Send now says 1 person, not 1 people', (tester) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign(targetCount: 1)]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('c-new'));

    await tester.tap(find.text('Send now'));
    await _settle(tester, 12);

    expect(find.text('This goes to about 1 person.'), findsOneWidget);
  });

  testWidgets('Cancel campaign confirms, then posts', (tester) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(status: 'sending')]),
      'POST ${TeamPaths.campaignAction('c-new', 'cancel')}': (_) =>
          FakeResponse(200, okEnvelope(null)),
    });
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminPushCampaignPath('c-new'),
    );
    expect(find.text('Send now'), findsNothing);

    await tester.tap(find.text('Cancel campaign'));
    await _settle(tester, 12);
    expect(
      callsTo(adapter, 'POST', TeamPaths.campaignAction('c-new', 'cancel')),
      isEmpty,
    );
    await tester.tap(find.text('Yes, cancel it'));
    await _settle(tester, 12);

    expect(
      callsTo(adapter, 'POST', TeamPaths.campaignAction('c-new', 'cancel')),
      hasLength(1),
    );
    router.go(RoutePaths.admin);
    await _settle(tester);
  });

  testWidgets('a path starting with // is not an app path', (tester) async {
    final adapter = teamAdapter({..._options()});
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    await tester.tap(find.text('Just open the app'));
    await _settle(tester);
    await tester.tap(find.text('Another app path…').last);
    await _settle(tester, 12);
    await tester.enterText(find.byType(TextField).at(2), '//evil.example');
    await tester.tap(find.text('Save draft'));
    await _settle(tester);

    expect(
      find.text('Start the path with a single /, like /events.'),
      findsOneWidget,
    );
    expect(callsTo(adapter, 'POST', TeamPaths.campaigns), isEmpty);
  });

  testWidgets('people are searched and picked, and their μIDs are sent', (
    tester,
  ) async {
    const people = [
      {'id': 'asha@mulearn', 'label': 'Asha Nair (asha@mulearn)'},
      {'id': 'meera@mulearn', 'label': 'Meera S (meera@mulearn)'},
      {'id': 'ravi@mulearn', 'label': 'Ravi K (ravi@mulearn)'},
    ];
    const audience = {
      'type': 'muids',
      'ids': ['ravi@mulearn', 'meera@mulearn'],
    };
    final adapter = teamAdapter({
      ..._options(),
      'GET ${TeamPaths.audienceOptions}': (req) {
        final search = '${req.queryParameters['search'] ?? ''}';
        return FakeResponse(
          200,
          okEnvelope({
            'options': [
              for (final p in people)
                if (p['label']!.toLowerCase().contains(search)) p,
            ],
            'pagination': {
              'pageIndex': 1,
              'perPage': 25,
              'hasNext': false,
              'nextCursor': null,
            },
          }),
        );
      },
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, okEnvelope(_campaign(audience: audience))),
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(audience: audience)]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    Future<void> search(String text) async {
      await tester.enterText(find.byType(TextField).last, text);
      await tester.pump(const Duration(milliseconds: 400));
      await _settle(tester, 4);
    }

    await _fillBasics(tester);
    await tester.tap(find.text('μIDs'));
    await _settle(tester);
    // No free-text box for μIDs: only title and message take typing.
    expect(find.byType(TextField), findsNWidgets(2));
    await tester.tap(find.text('Save draft'));
    await _settle(tester);
    expect(find.text('Pick at least one person.'), findsOneWidget);
    expect(callsTo(adapter, 'POST', TeamPaths.campaigns), isEmpty);

    await tester.ensureVisible(find.text('Search by name or μID'));
    await tester.tap(find.text('Search by name or μID'));
    await _settle(tester, 12);
    expect(find.text('Asha Nair (asha@mulearn)'), findsOneWidget);

    // Two searches, one pick from each: the first pick is kept while the
    // second search replaces the rows.
    await search('ravi');
    expect(find.text('Asha Nair (asha@mulearn)'), findsNothing);
    await tester.tap(find.text('Ravi K (ravi@mulearn)'));
    await _settle(tester, 2);
    await search('meera');
    expect(find.text('Ravi K (ravi@mulearn)'), findsNothing);
    await tester.tap(find.text('Meera S (meera@mulearn)'));
    await _settle(tester, 2);
    expect(
      [
        for (final r in callsTo(adapter, 'GET', TeamPaths.audienceOptions))
          r.uri.queryParameters,
      ],
      [
        {'type': 'muids', 'pageIndex': '1', 'perPage': '25'},
        {'type': 'muids', 'pageIndex': '1', 'perPage': '25', 'search': 'ravi'},
        {'type': 'muids', 'pageIndex': '1', 'perPage': '25', 'search': 'meera'},
      ],
    );
    await tester.tap(find.widgetWithText(MuButton, 'Done (2 selected)'));
    await _settle(tester, 12);

    expect(find.text('Pick at least one person.'), findsNothing);
    expect(find.text('Ravi K (ravi@mulearn)'), findsOneWidget);
    expect(find.text('Meera S (meera@mulearn)'), findsOneWidget);

    await tester.tap(find.text('Save draft'));
    await _settle(tester, 14);
    final sent =
        callsTo(adapter, 'POST', TeamPaths.campaigns).single.data as Map;
    expect(sent['audience'], audience);
  });

  testWidgets('Schedule sends a UTC time an hour from now by default', (
    tester,
  ) async {
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, okEnvelope(_campaign(status: 'scheduled'))),
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(status: 'scheduled')]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    expect(find.text('Schedule campaign'), findsNothing);
    await tester.tap(find.text('Schedule'));
    await _settle(tester);
    expect(find.byIcon(LucideIcons.calendarDays), findsOneWidget);
    // The save button says what it does.
    expect(find.text('Save draft'), findsNothing);
    await tester.tap(find.text('Schedule campaign'));
    await _settle(tester, 14);

    final sent =
        callsTo(adapter, 'POST', TeamPaths.campaigns).single.data as Map;
    expect(sent['scheduled_at'], '2026-11-18T10:00:00.000Z');
    expect(find.text('Campaign scheduled'), findsOneWidget);
  });

  group('quiet hours', () {
    Future<void> toQuietHours(WidgetTester tester) => tester.scrollUntilVisible(
      find.text('Respect quiet hours'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    const warning = 'That time is in the default quiet hours';

    testWidgets('say people in them are skipped, not held', (tester) async {
      await pumpTeam(
        tester,
        teamAdapter(_options()),
        RoutePaths.adminPushCampaignNew,
      );
      await toQuietHours(tester);

      expect(
        find.text("Skip people in their quiet hours. They don't get it later."),
        findsOneWidget,
      );
    });

    testWidgets('a time in the default quiet hours is flagged', (tester) async {
      // An hour from now is 18:00 UTC, 11:30 PM in Asia/Kolkata.
      await pumpTeam(
        tester,
        teamAdapter(_options()),
        RoutePaths.adminPushCampaignNew,
        now: DateTime.utc(2026, 11, 18, 17),
      );
      await tester.tap(find.text('Schedule'));
      await _settle(tester);
      await toQuietHours(tester);

      expect(find.textContaining(warning), findsOneWidget);
      expect(
        find.textContaining('Asia/Kolkata): people on them'),
        findsOneWidget,
      );

      // Not respecting them, nobody is skipped.
      await tester.tap(find.text('Respect quiet hours'));
      await _settle(tester);
      expect(find.textContaining(warning), findsNothing);
    });

    testWidgets('a time outside them is not', (tester) async {
      // An hour from now is 10:00 UTC, 3:30 PM in Asia/Kolkata.
      await pumpTeam(
        tester,
        teamAdapter(_options()),
        RoutePaths.adminPushCampaignNew,
      );
      await tester.tap(find.text('Schedule'));
      await _settle(tester);
      await toQuietHours(tester);

      expect(find.textContaining(warning), findsNothing);
    });

    testWidgets('Send now in them says people on them are skipped', (
      tester,
    ) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
      });
      // 11:30 PM in Asia/Kolkata.
      await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminPushCampaignPath('c-new'),
        now: DateTime.utc(2026, 11, 18, 18),
      );

      await tester.tap(find.text('Send now'));
      await _settle(tester, 12);

      expect(
        find.textContaining(
          "This goes to about 4,120 people. It's the default quiet hours now",
        ),
        findsOneWidget,
      );
    });
  });

  group('while every push is paused', () {
    const notice = 'All pushes are paused.';
    FakeResponse paused(RequestOptions _) =>
        FakeResponse(200, okEnvelope(pushConfigBody(killSwitch: true)));

    testWidgets('the composer says so', (tester) async {
      await pumpTeam(
        tester,
        teamAdapter({..._options(), 'GET ${PushAdminPaths.config}': paused}),
        RoutePaths.adminPushCampaignNew,
      );

      expect(find.textContaining(notice), findsOneWidget);
    });

    testWidgets('a campaign still to go out says so; a sent one does not', (
      tester,
    ) async {
      final adapter = teamAdapter({
        'GET ${PushAdminPaths.config}': paused,
        'GET ${TeamPaths.campaigns}': (_) => _list([
          _campaign(),
          _campaign(id: 'c-sent', title: 'Gone out', status: 'sent'),
        ]),
      });
      final router = await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminPushCampaignPath('c-new'),
      );
      expect(find.textContaining(notice), findsOneWidget);

      router.go(RoutePaths.adminPushCampaignPath('c-sent'));
      await _settle(tester);
      expect(find.text('Gone out'), findsOneWidget);
      expect(find.textContaining(notice), findsNothing);
    });

    testWidgets('Send now says it reaches no one, not about quiet hours', (
      tester,
    ) async {
      final adapter = teamAdapter({
        'GET ${PushAdminPaths.config}': paused,
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
      });
      // 11:30 PM in Asia/Kolkata: quiet hours, which don't come into it.
      await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminPushCampaignPath('c-new'),
        now: DateTime.utc(2026, 11, 18, 18),
      );

      await tester.tap(find.text('Send now'));
      await _settle(tester, 12);

      expect(
        find.text(
          'This goes to about 4,120 people. All pushes are paused, so it '
          'reaches no one and is not sent again later.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('nothing says so while pushes are on', (tester) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
      });
      await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminPushCampaignPath('c-new'),
      );

      expect(find.textContaining(notice), findsNothing);
    });
  });

  testWidgets('a title the backend counts as over 100 is refused', (
    tester,
  ) async {
    final adapter = teamAdapter(_options());
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    // 100 characters on screen, 101 code points (how the backend counts).
    await tester.enterText(find.byType(TextField).at(0), '${'a' * 99}👍🏽');
    await tester.tap(find.text('Save draft'));
    await _settle(tester);

    expect(
      find.text(
        'Too long. Some emoji count as 2 or more of the 100 characters.',
      ),
      findsOneWidget,
    );
    expect(callsTo(adapter, 'POST', TeamPaths.campaigns), isEmpty);
  });

  testWidgets('a backend error shows as a toast', (tester) async {
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(400, failure('Pick a time in the future.')),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    await tester.tap(find.text('Save draft'));
    await _settle(tester, 12);

    expect(find.text('Pick a time in the future.'), findsOneWidget);
    expect(find.text('Send now'), findsNothing);
  });

  testWidgets('a sending campaign refreshes every 5 seconds until it is sent', (
    tester,
  ) async {
    var gets = 0;
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(status: ++gets < 3 ? 'sending' : 'sent')]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('c-new'));

    expect(
      find.text('Sending now. The numbers update as it goes.'),
      findsOneWidget,
    );
    expect(gets, 1);
    await tester.pump(const Duration(seconds: 5));
    await _settle(tester, 2);
    expect(gets, 2);
    await tester.pump(const Duration(seconds: 5));
    await _settle(tester, 2);
    expect(gets, 3);
    expect(
      find.text('Sending now. The numbers update as it goes.'),
      findsNothing,
    );

    // Sent: nothing changes by itself any more.
    await tester.pump(const Duration(minutes: 2));
    await _settle(tester, 2);
    expect(gets, 3);
  });

  testWidgets('the list wakes a second after a scheduled time', (tester) async {
    var gets = 0;
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([
        _campaign(
          status: ++gets < 2 ? 'scheduled' : 'sending',
          // Two minutes after the test's now.
          scheduledAt: '2026-11-18T09:02:00Z',
        ),
      ]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
    expect(gets, 1);

    await tester.pump(const Duration(seconds: 120));
    await _settle(tester, 2);
    expect(gets, 1);
    await tester.pump(const Duration(seconds: 1));
    await _settle(tester, 2);
    expect(gets, 2);
    // Now sending: every 5 seconds.
    await tester.pump(const Duration(seconds: 5));
    await _settle(tester, 2);
    expect(gets, 3);
  });

  testWidgets('a campaign past its time is asked about every 30 seconds', (
    tester,
  ) async {
    var gets = 0;
    var fail = false;
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) {
        gets++;
        return fail
            ? FakeResponse(500, failure('Down.'))
            : _list([
                _campaign(
                  status: 'scheduled',
                  scheduledAt: '2026-11-18T08:59:00Z',
                ),
              ]);
      },
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
    expect(gets, 1);

    await tester.pump(const Duration(seconds: 29));
    await _settle(tester, 2);
    expect(gets, 1);
    await tester.pump(const Duration(seconds: 1));
    await _settle(tester, 2);
    expect(gets, 2);

    // A failed refresh keeps the list and tries again on time.
    fail = true;
    await tester.pump(const Duration(seconds: 30));
    await _settle(tester, 2);
    expect(gets, 3);
    expect(_rich('Hello'), findsOneWidget);
    await tester.pump(const Duration(seconds: 30));
    await _settle(tester, 2);
    expect(gets, 4);
  });

  testWidgets('an older campaign opened by id refreshes while sending', (
    tester,
  ) async {
    var gets = 0;
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign(status: 'sent')]),
      'GET ${TeamPaths.campaign('old')}': (_) => FakeResponse(
        200,
        okEnvelope({
          'campaign': _campaign(
            id: 'old',
            title: 'An older push',
            status: ++gets < 2 ? 'sending' : 'sent',
          ),
        }),
      ),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('old'));
    expect(
      find.text('Sending now. The numbers update as it goes.'),
      findsOneWidget,
    );

    await tester.pump(const Duration(seconds: 5));
    await _settle(tester, 2);
    expect(gets, 2);
    expect(
      find.text('Sending now. The numbers update as it goes.'),
      findsNothing,
    );
    await tester.pump(const Duration(minutes: 2));
    await _settle(tester, 2);
    expect(gets, 2);
    expect(callsTo(adapter, 'GET', TeamPaths.campaigns), hasLength(1));
  });

  testWidgets('pull to refresh on the detail reloads', (tester) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(status: 'sending')]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('c-new'));
    expect(callsTo(adapter, 'GET', TeamPaths.campaigns), hasLength(1));

    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    await _settle(tester, 30);

    expect(callsTo(adapter, 'GET', TeamPaths.campaigns), hasLength(2));
  });

  testWidgets('the detail shows a new campaign when the refresh fails', (
    tester,
  ) async {
    var gets = 0;
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, okEnvelope(_campaign())),
      'GET ${TeamPaths.campaigns}': (_) {
        gets++;
        return gets == 1
            ? _list(const [])
            : FakeResponse(500, failure('Down.'));
      },
    });
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminPushCampaigns,
    );
    unawaited(router.push(RoutePaths.adminPushCampaignNew));
    await _settle(tester, 12);

    await _fillBasics(tester);
    await tester.tap(find.text('Save draft'));
    await _settle(tester, 14);

    // The list, the refresh after saving, and the detail's refresh on open
    // (both fail; the saved campaign stays).
    expect(gets, 3);
    expect(find.text('Send now'), findsOneWidget);
    expect(find.text('Hello'), findsOneWidget);
  });

  testWidgets('it does not poll when nothing is sending', (tester) async {
    var gets = 0;
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) {
        gets++;
        return _list([_campaign(status: 'sent')]);
      },
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
    await tester.pump(const Duration(seconds: 30));
    await _settle(tester, 2);
    expect(gets, 1);
  });

  testWidgets('a status the app does not know offers no Send or Cancel', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(status: 'archived')]),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('c-new'));

    expect(find.text('Hello'), findsOneWidget);
    expect(find.text('Send now'), findsNothing);
    expect(find.text('Cancel campaign'), findsNothing);
  });

  testWidgets('a campaign older than the newest 100 is fetched by id', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
      'GET ${TeamPaths.campaign('old')}': (_) => FakeResponse(
        200,
        okEnvelope({
          'campaign': _campaign(
            id: 'old',
            title: 'An older push',
            status: 'scheduled',
            scheduledAt: '2026-11-25T10:00:00Z',
          ),
        }),
      ),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('old'));

    expect(callsTo(adapter, 'GET', TeamPaths.campaign('old')), hasLength(1));
    expect(find.text('An older push'), findsOneWidget);
    expect(find.text('Send now'), findsOneWidget);
    expect(find.text('Campaign not found'), findsNothing);
  });

  testWidgets('a campaign the backend does not have reads as not found', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
      // The backend's 404 still says statusCode 400 in its body.
      'GET ${TeamPaths.campaign('gone')}': (_) =>
          FakeResponse(404, failure('Campaign not found.')),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('gone'));

    expect(find.text('Campaign not found'), findsOneWidget);
    expect(find.text('It may have been removed.'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('a refused Send now reloads, so the old buttons go', (
    tester,
  ) async {
    var gets = 0;
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) {
        gets++;
        // The scheduler started it between opening and pressing Send now.
        return _list([_campaign(status: gets == 1 ? 'scheduled' : 'sent')]);
      },
      'POST ${TeamPaths.campaignAction('c-new', 'send')}': (_) =>
          FakeResponse(400, failure('This campaign is already sending.')),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('c-new'));

    await tester.tap(find.text('Send now'));
    await _settle(tester, 12);
    await tester.tap(find.text('Send'));
    await _settle(tester, 14);

    expect(find.text('This campaign is already sending.'), findsOneWidget);
    expect(gets, 2);
    expect(find.text('Send now'), findsNothing);
    expect(find.text('Cancel campaign'), findsNothing);
  });

  testWidgets('cancelling an older campaign fetches it again', (tester) async {
    var fetches = 0;
    final adapter = teamAdapter({
      'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
      'GET ${TeamPaths.campaign('old')}': (_) {
        fetches++;
        return FakeResponse(
          200,
          okEnvelope({
            'campaign': _campaign(
              id: 'old',
              title: 'An older push',
              status: fetches == 1 ? 'scheduled' : 'cancelled',
              scheduledAt: '2026-11-25T10:00:00Z',
            ),
          }),
        );
      },
      'POST ${TeamPaths.campaignAction('old', 'cancel')}': (_) =>
          FakeResponse(200, okEnvelope(null)),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignPath('old'));

    await tester.tap(find.text('Cancel campaign'));
    await _settle(tester, 12);
    await tester.tap(find.text('Yes, cancel it'));
    await _settle(tester, 14);

    expect(fetches, 2);
    expect(find.text('Cancel campaign'), findsNothing);
    expect(find.text('Send now'), findsNothing);
  });

  group('Send test to me', () {
    testWidgets('pushes the title, message and link, and saves nothing', (
      tester,
    ) async {
      final adapter = teamAdapter({
        ..._options(),
        'POST ${TeamPaths.testPush}': (_) => _testSent(2),
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

      await _fillBasics(tester);
      await _opens(tester, 'Events');
      await tester.tap(find.text('Send test to me'));
      await _settle(tester, 12);

      expect(callsTo(adapter, 'POST', TeamPaths.testPush).single.data, {
        'title': 'Hello',
        'body': 'A short message.',
        'route': RoutePaths.events,
      });
      expect(find.text('Test push sent. Check your phone.'), findsOneWidget);
      // The composer stays open: a test is not a campaign.
      expect(callsTo(adapter, 'POST', TeamPaths.campaigns), isEmpty);
      expect(find.text('New push'), findsOneWidget);
    });

    testWidgets('sends no route when the push only opens the app', (
      tester,
    ) async {
      final adapter = teamAdapter({
        ..._options(),
        'POST ${TeamPaths.testPush}': (_) => _testSent(1),
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

      await _fillBasics(tester);
      await tester.tap(find.text('Send test to me'));
      await _settle(tester, 12);

      final sent =
          callsTo(adapter, 'POST', TeamPaths.testPush).single.data as Map;
      expect(sent['route'], isNull);
      expect(find.text('Test push sent. Check your phone.'), findsOneWidget);
    });

    testWidgets('needs a title, a message and a valid path; not an audience', (
      tester,
    ) async {
      final adapter = teamAdapter({
        ..._options(),
        'POST ${TeamPaths.testPush}': (_) => _testSent(1),
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

      await tester.tap(find.text('Send test to me'));
      await _settle(tester);
      expect(find.text('Add a title.'), findsOneWidget);
      expect(find.text('Add a message.'), findsOneWidget);

      await _fillBasics(tester);
      await _opens(tester, 'Another app path…');
      await tester.enterText(find.byType(TextField).at(2), 'events');
      await tester.tap(find.text('Send test to me'));
      await _settle(tester);
      expect(
        find.text('Start the path with a single /, like /events.'),
        findsOneWidget,
      );
      expect(callsTo(adapter, 'POST', TeamPaths.testPush), isEmpty);

      // An audience with nothing picked does not stop a test.
      await tester.enterText(find.byType(TextField).at(2), '/events/42');
      await tester.tap(find.text('μIDs'));
      await _settle(tester);
      await tester.tap(find.text('Send test to me'));
      await _settle(tester, 12);
      expect(
        (callsTo(adapter, 'POST', TeamPaths.testPush).single.data
            as Map)['route'],
        '/events/42',
      );
      expect(find.text('Pick at least one person.'), findsNothing);
    });

    testWidgets('a push that reached no phone says why, without raw data', (
      tester,
    ) async {
      final adapter = teamAdapter({
        ..._options(),
        'POST ${TeamPaths.testPush}': (_) => FakeResponse(
          400,
          failure(
            'No push was sent: register this account on a phone first '
            "({'sent': 0, 'failed': 0, 'skipped': {'no_device': 1}, "
            "'deferred': 0, 'retry_after': 0}).",
          ),
        ),
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

      await _fillBasics(tester);
      await tester.tap(find.text('Send test to me'));
      await _settle(tester, 12);

      expect(
        find.text('No push was sent: register this account on a phone first.'),
        findsOneWidget,
      );
      expect(_rich("'sent'"), findsNothing);
    });

    testWidgets('while it sends, neither button can be pressed again', (
      tester,
    ) async {
      final release = Completer<void>();
      final adapter = teamAdapter({
        ..._options(),
        'POST ${TeamPaths.testPush}': (_) => _testSent(1),
      })..holds['POST ${TeamPaths.testPush}'] = release.future;
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

      await _fillBasics(tester);
      await tester.tap(find.text('Send test to me'));
      await _settle(tester, 2);

      final test = tester.widget<MuButton>(
        find.widgetWithText(MuButton, 'Sending'),
      );
      expect(test.loading, isTrue);
      expect(test.onPressed, isNull);
      expect(
        tester
            .widget<MuButton>(find.widgetWithText(MuButton, 'Save draft'))
            .onPressed,
        isNull,
      );

      release.complete();
      await _settle(tester, 12);
      expect(find.text('Test push sent. Check your phone.'), findsOneWidget);
      expect(
        tester
            .widget<MuButton>(find.widgetWithText(MuButton, 'Save draft'))
            .onPressed,
        isNotNull,
      );
    });
  });

  testWidgets('while a campaign saves, nothing opens a picker', (tester) async {
    // A picker opened during the save would sit over the page the save
    // replaces.
    final release = Completer<void>();
    final adapter = teamAdapter({
      ..._options(),
      'POST ${TeamPaths.campaigns}': (_) =>
          FakeResponse(200, okEnvelope(_campaign(status: 'scheduled'))),
      'GET ${TeamPaths.campaigns}': (_) =>
          _list([_campaign(status: 'scheduled')]),
    })..holds['POST ${TeamPaths.campaigns}'] = release.future;
    await pumpTeam(tester, adapter, RoutePaths.adminPushCampaignNew);

    await _fillBasics(tester);
    await _pickCollege(tester);
    await tester.tap(find.text('Schedule'));
    await _settle(tester);
    await tester.tap(find.text('Schedule campaign'));
    await _settle(tester, 2);

    // Opens and the colleges list.
    expect(
      tester.widget<MuSelectField>(find.byType(MuSelectField)).enabled,
      isFalse,
    );
    expect(
      tester
          .widget<MuMultiSelectField>(find.byType(MuMultiSelectField))
          .enabled,
      isFalse,
    );
    expect(
      tester
          .widget<MuSwitchTile>(find.widgetWithText(MuSwitchTile, 'Schedule'))
          .onChanged,
      isNull,
    );
    for (final icon in [LucideIcons.calendarDays, LucideIcons.clock]) {
      expect(
        tester.widget<MuButton>(find.widgetWithIcon(MuButton, icon)).onPressed,
        isNull,
      );
    }
    expect(
      tester
          .widget<MuButton>(find.widgetWithText(MuButton, 'Send test to me'))
          .onPressed,
      isNull,
    );

    release.complete();
    await _settle(tester, 14);
    expect(find.text('Send now'), findsOneWidget);
  });

  group('campaignRefreshDelay', () {
    final now = DateTime.utc(2026, 11, 18, 9);
    PushCampaign c(CampaignStatus status, [DateTime? at]) => PushCampaign(
      id: 'c',
      title: 'T',
      body: 'B',
      audienceType: AudienceType.all,
      audienceIds: const [],
      status: status,
      respectQuietHours: true,
      targetCount: 0,
      sentCount: 0,
      skippedCount: 0,
      failedCount: 0,
      createdAt: now,
      scheduledAt: at,
    );

    test('nothing that changes by itself: no refresh', () {
      expect(campaignRefreshDelay(const [], now), isNull);
      expect(
        campaignRefreshDelay([
          c(CampaignStatus.draft),
          c(CampaignStatus.sent),
          c(CampaignStatus.cancelled),
          c(CampaignStatus.failed),
          c(CampaignStatus.unknown),
          // Scheduled without a time: nothing to wake for.
          c(CampaignStatus.scheduled),
        ], now),
        isNull,
      );
    });

    test('sending: every 5 seconds, whatever else is scheduled', () {
      expect(
        campaignRefreshDelay([
          c(CampaignStatus.scheduled, now.add(const Duration(minutes: 9))),
          c(CampaignStatus.sending),
        ], now),
        const Duration(seconds: 5),
      );
    });

    test('scheduled: a second after the first time, 5 s to 1 h away', () {
      expect(
        campaignRefreshDelay([
          c(CampaignStatus.scheduled, now.add(const Duration(minutes: 10))),
          c(CampaignStatus.scheduled, now.add(const Duration(minutes: 3))),
        ], now),
        const Duration(minutes: 3, seconds: 1),
      );
      expect(
        campaignRefreshDelay([
          c(CampaignStatus.scheduled, now.add(const Duration(seconds: 2))),
        ], now),
        const Duration(seconds: 5),
      );
      expect(
        campaignRefreshDelay([
          c(CampaignStatus.scheduled, now.add(const Duration(hours: 3))),
        ], now),
        const Duration(hours: 1),
      );
    });

    test('past its time: every 30 seconds until the scheduler starts it', () {
      expect(
        campaignRefreshDelay([c(CampaignStatus.scheduled, now)], now),
        const Duration(seconds: 30),
      );
      expect(
        campaignRefreshDelay([
          c(CampaignStatus.scheduled, now.subtract(const Duration(hours: 2))),
        ], now),
        const Duration(seconds: 30),
      );
    });
  });

  group('Delivery', () {
    testWidgets('shows reach and what was sent, by kind, for 14 days', (
      tester,
    ) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
        'GET ${OutreachPaths.pushStats}': _stats,
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
      // Nothing is asked until Delivery is open.
      expect(_statsDays(adapter), isEmpty);

      await tester.tap(find.text('Delivery'));
      await _settle(tester);

      expect(_statsDays(adapter), ['14']);
      expect(find.text('REACHABLE PEOPLE'), findsOneWidget);
      expect(find.text('4,100'), findsOneWidget);
      expect(find.text('ACTIVE PHONES'), findsOneWidget);
      expect(find.text('5,230'), findsOneWidget);
      expect(find.text('SENT IN THE LAST 14 DAYS'), findsOneWidget);
      // Largest volume first, each with what became of it.
      expect(find.text('3,900'), findsOneWidget);
      expect(
        find.text('20% opened · 70 failed · 150 in quiet hours'),
        findsOneWidget,
      );
      expect(find.text('Karma awarded'), findsOneWidget);
      expect(find.text('25% opened'), findsOneWidget);
      expect(find.text('Test pushes'), findsOneWidget);
      expect(find.text('1 without a phone'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('3,900')).dy,
        lessThan(tester.getTopLeft(find.text('Karma awarded')).dy),
      );
      // No reminder copy was sent in the period.
      expect(find.text('COPY VERSIONS'), findsNothing);

      // Nothing polls.
      await tester.pump(const Duration(seconds: 30));
      await _settle(tester, 2);
      expect(_statsDays(adapter), ['14']);
    });

    testWidgets('shows how each copy version of a reminder did', (
      tester,
    ) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
        'GET ${OutreachPaths.pushStats}': (req) => _stats(
          req,
          variants: [
            {'variant': 'STREAK_RESCUE:a', 'sent': 640, 'opened': 64},
            {'variant': 'STREAK_RESCUE:b', 'sent': 610, 'opened': 183},
          ],
        ),
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
      await tester.tap(find.text('Delivery'));
      await _settle(tester);

      await tester.scrollUntilVisible(
        find.text('Keep the streak · a'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('COPY VERSIONS'), findsOneWidget);
      expect(find.text('610'), findsOneWidget);
      expect(find.text('183 opened · 30%'), findsOneWidget);
      expect(find.text('640'), findsOneWidget);
      expect(find.text('64 opened · 10%'), findsOneWidget);
      // The better open rate first.
      expect(
        tester.getTopLeft(find.text('Keep the streak · b')).dy,
        lessThan(tester.getTopLeft(find.text('Keep the streak · a')).dy),
      );
    });

    testWidgets('picking a period asks for that many days', (tester) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
        'GET ${OutreachPaths.pushStats}': _stats,
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
      await tester.tap(find.text('Delivery'));
      await _settle(tester);

      await tester.tap(find.text('30 days'));
      await _settle(tester);
      expect(_statsDays(adapter), ['14', '30']);
      expect(find.text('SENT IN THE LAST 30 DAYS'), findsOneWidget);

      // Going back shows the kept numbers without asking again.
      await tester.tap(find.text('14 days'));
      await _settle(tester);
      expect(_statsDays(adapter), ['14', '30']);
      expect(find.text('SENT IN THE LAST 14 DAYS'), findsOneWidget);
    });

    testWidgets('no pushes in the period says so', (tester) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
        'GET ${OutreachPaths.pushStats}': (_) => FakeResponse(
          200,
          okEnvelope({
            'days': 14,
            'devices': {'devices': 0, 'users': 0},
            'rows': <Object>[],
            'variants': <Object>[],
          }),
        ),
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
      await tester.tap(find.text('Delivery'));
      await _settle(tester);

      expect(find.text('No pushes in the last 14 days.'), findsOneWidget);
    });

    testWidgets('a failure offers Retry, which asks again', (tester) async {
      var calls = 0;
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
        'GET ${OutreachPaths.pushStats}': (req) =>
            ++calls == 1 ? FakeResponse(500, failure('Down.')) : _stats(req),
      });
      await pumpTeam(tester, adapter, RoutePaths.adminPushCampaigns);
      await tester.tap(find.text('Delivery'));
      await _settle(tester);
      expect(find.text('Retry'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await _settle(tester);
      expect(find.text('5,230'), findsOneWidget);
    });

    testWidgets('Send now refreshes the numbers', (tester) async {
      final adapter = teamAdapter({
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
        'GET ${OutreachPaths.pushStats}': _stats,
        'POST ${TeamPaths.campaignAction('c-new', 'send')}': (_) =>
            FakeResponse(200, okEnvelope(null, message: 'Sending started.')),
      });
      final router = await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminPushCampaigns,
      );
      await tester.tap(find.text('Delivery'));
      await _settle(tester);
      expect(_statsDays(adapter), ['14']);

      unawaited(router.push(RoutePaths.adminPushCampaignPath('c-new')));
      await _settle(tester, 12);
      await tester.tap(find.text('Send now'));
      await _settle(tester, 12);
      await tester.tap(find.text('Send'));
      await _settle(tester, 12);
      router.pop();
      await _settle(tester, 12);

      expect(_statsDays(adapter), ['14', '14']);
    });

    testWidgets(
      'leaving the composer while a test push runs still refreshes them',
      (tester) async {
        final sending = Completer<void>();
        final adapter = teamAdapter({
          ..._options(),
          'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
          'GET ${OutreachPaths.pushStats}': _stats,
          'POST ${TeamPaths.testPush}': (_) => _testSent(1),
        });
        adapter.holds['POST ${TeamPaths.testPush}'] = sending.future;
        final router = await pumpTeam(
          tester,
          adapter,
          RoutePaths.adminPushCampaigns,
        );
        await tester.tap(find.text('Delivery'));
        await _settle(tester);

        await tester.tap(find.byTooltip('New push'));
        await _settle(tester, 12);
        await _fillBasics(tester);
        await tester.tap(find.text('Send test to me'));
        await _settle(tester, 12);
        router.pop();
        await _settle(tester, 12);
        expect(_statsDays(adapter), ['14']);

        sending.complete();
        await _settle(tester, 12);
        expect(_statsDays(adapter), ['14', '14']);
      },
    );

    testWidgets('a test push refreshes the numbers', (tester) async {
      final adapter = teamAdapter({
        ..._options(),
        'GET ${TeamPaths.campaigns}': (_) => _list([_campaign()]),
        'GET ${OutreachPaths.pushStats}': _stats,
        'POST ${TeamPaths.testPush}': (_) => _testSent(1),
      });
      final router = await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminPushCampaigns,
      );
      await tester.tap(find.text('Delivery'));
      await _settle(tester);

      await tester.tap(find.byTooltip('New push'));
      await _settle(tester, 12);
      await _fillBasics(tester);
      await tester.tap(find.text('Send test to me'));
      await _settle(tester, 12);
      router.pop();
      await _settle(tester, 12);

      expect(_statsDays(adapter), ['14', '14']);
    });
  });
}
