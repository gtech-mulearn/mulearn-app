import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_paths.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'team_test_support.dart';

const _firstId = 'b1000000-0000-4000-8000-000000000001';

Future<void> _settle(WidgetTester tester, [int frames = 8]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Map<String, dynamic> _page({
  required List<Map<String, dynamic>> results,
  int? count,
}) => okEnvelope({
  'count': count ?? results.length,
  'page': 1,
  'page_size': 20,
  'results': results,
});

Map<String, dynamic> _row(
  String id,
  String title, {
  String source = 'team',
  String? createdBy = 'Asha Nair',
  String? target = 'Global (All Users)',
}) => {
  'id': id,
  'title': title,
  'description': 'Bring a laptop and a teammate.',
  'url': '/events',
  'target_type': 'global',
  'target_details': target == null ? null : {'type': 'global', 'name': target},
  'source': source,
  'created_by_name': createdBy,
  'created_at': '2026-11-16T09:30:00Z',
  'expires_at': '2026-11-23T09:30:00Z',
};

FakeHttpAdapter _listAdapter({
  Map<String, FakeResponse Function(RequestOptions)> extra = const {},
}) => teamAdapter({
  // The fixture says 45 in total; later pages are empty and the last.
  'GET ${TeamPaths.broadcasts}': (o) => o.queryParameters['page'] == 1
      ? FakeResponse(200, loadFixture('serializer/team_broadcasts_page'))
      : FakeResponse(
          200,
          okEnvelope({
            'count': 45,
            'page': 3,
            'page_size': 20,
            'results': <Map<String, dynamic>>[],
          }),
        ),
  ...extra,
});

Finder _rich(String text) => find.textContaining(text, findRichText: true);

/// Holds every DELETE until [release] completes, so a test can act while a
/// delete is on its way.
class _HeldDeletes extends FakeHttpAdapter {
  _HeldDeletes(super.routes);

  final release = Completer<void>();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.method.toUpperCase() == 'DELETE') await release.future;
    return super.fetch(options, requestStream, cancelFuture);
  }
}

void main() {
  testWidgets('the list shows source labels, the creator and the target', (
    tester,
  ) async {
    await pumpTeam(tester, _listAdapter(), RoutePaths.adminAnnouncements);

    expect(find.text('Announcements'), findsOneWidget);
    expect(_rich('Hack night on Friday'), findsOneWidget);
    expect(_rich('Team · Asha Nair · Everyone'), findsOneWidget);
    // An unknown source reads as System.
    expect(
      _rich('System · Asha Nair · College of Engineering Trivandrum'),
      findsOneWidget,
    );
    expect(find.text('Mon 16 Nov'), findsNWidgets(1));
    expect(find.byTooltip('New announcement'), findsOneWidget);
  });

  testWidgets('a missing creator and target read as System and Everyone', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.broadcasts}': (_) => FakeResponse(
        200,
        _page(
          results: [
            _row(
              'b2',
              'Circle created',
              source: 'learning_circle',
              createdBy: null,
              target: null,
            ),
          ],
        ),
      ),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

    expect(_rich('Learning circle · System · Everyone'), findsOneWidget);
  });

  testWidgets('the empty state shows and offers no Delete all', (tester) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.broadcasts}': (_) =>
          FakeResponse(200, _page(results: const [])),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

    expect(find.text('No announcements'), findsOneWidget);
    expect(find.text('Delete all'), findsNothing);
  });

  testWidgets('delete all asks with the count and deletes only on confirm', (
    tester,
  ) async {
    final adapter = _listAdapter(
      extra: {
        'DELETE ${TeamPaths.broadcastDeleteAll}': (_) =>
            FakeResponse(200, okEnvelope(null)),
      },
    );
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

    await tester.tap(find.text('Delete all'));
    await _settle(tester);

    expect(find.text('Delete all 45 announcements?'), findsOneWidget);
    expect(
      find.text(
        'This includes ones the system created for learning circles, '
        "projects and events. This can't be undone.",
      ),
      findsOneWidget,
    );
    expect(callsTo(adapter, 'DELETE', TeamPaths.broadcastDeleteAll), isEmpty);

    // The dialog's confirm button is the last "Delete all" on screen.
    await tester.tap(find.text('Delete all').last);
    await _settle(tester);

    expect(
      callsTo(adapter, 'DELETE', TeamPaths.broadcastDeleteAll),
      hasLength(1),
    );
    // Every mutation refreshes the list.
    expect(
      callsTo(
        adapter,
        'GET',
        TeamPaths.broadcasts,
      ).where((r) => r.queryParameters['page'] == 1),
      hasLength(2),
    );
  });

  testWidgets('cancelling delete all makes no request', (tester) async {
    final adapter = _listAdapter();
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

    await tester.tap(find.text('Delete all'));
    await _settle(tester);
    await tester.tap(find.text('Cancel'));
    await _settle(tester);

    expect(adapter.requests.where((r) => r.method == 'DELETE'), isEmpty);
    expect(find.text('Delete all 45 announcements?'), findsNothing);
  });

  testWidgets('a failed delete all shows the backend message', (tester) async {
    final adapter = _listAdapter(
      extra: {
        'DELETE ${TeamPaths.broadcastDeleteAll}': (_) =>
            FakeResponse(400, failure('Could not delete announcements.')),
      },
    );
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

    await tester.tap(find.text('Delete all'));
    await _settle(tester);
    await tester.tap(find.text('Delete all').last);
    await _settle(tester);

    expect(find.text('Could not delete announcements.'), findsOneWidget);
  });

  testWidgets('new posts to the broadcast endpoint only after confirming, '
      'then shows what was sent', (tester) async {
    var sent = false;
    final adapter = teamAdapter({
      'GET ${TeamPaths.broadcasts}': (_) => FakeResponse(
        200,
        _page(
          results: [
            if (sent) _row('b9', 'Hack night moved'),
            _row('b1', 'Older one'),
          ],
        ),
      ),
      'POST ${TeamPaths.sendToEveryone}': (_) {
        sent = true;
        return FakeResponse(200, okEnvelope(null));
      },
    });
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    unawaited(router.push(RoutePaths.adminAnnouncementNew));
    await _settle(tester);

    await tester.enterText(find.byType(TextField).at(0), 'Hack night moved');
    await tester.enterText(
      find.byType(TextField).at(1),
      'Now at 7 pm in the main lab.',
    );
    await tester.tap(find.text('Send to everyone'));
    await _settle(tester);

    expect(find.text('Send to everyone?'), findsOneWidget);
    expect(
      find.text("It appears in every member's notifications."),
      findsOneWidget,
    );
    expect(callsTo(adapter, 'POST', TeamPaths.sendToEveryone), isEmpty);

    await tester.tap(find.text('Send'));
    await _settle(tester, 12);

    final posts = callsTo(adapter, 'POST', TeamPaths.sendToEveryone);
    expect(posts, hasLength(1));
    expect(jsonDecode(jsonEncode(posts.single.data)), {
      'title': 'Hack night moved',
      'description': 'Now at 7 pm in the main lab.',
      'expires_in_days': 7,
    });
    // Back on the list, which now shows the new announcement.
    expect(_rich('Hack night moved'), findsOneWidget);
    expect(find.text('Send to everyone?'), findsNothing);
  });

  testWidgets('new will not send without a title or message', (tester) async {
    final adapter = _listAdapter();
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    unawaited(router.push(RoutePaths.adminAnnouncementNew));
    await _settle(tester);

    await tester.tap(find.text('Send to everyone'));
    await _settle(tester);

    expect(find.text('Send to everyone?'), findsNothing);
    expect(callsTo(adapter, 'POST', TeamPaths.sendToEveryone), isEmpty);
  });

  testWidgets('edit sends a PATCH with only the changed fields', (
    tester,
  ) async {
    final adapter = _listAdapter(
      extra: {
        'PATCH ${TeamPaths.broadcastUpdate(_firstId)}': (_) =>
            FakeResponse(200, okEnvelope(_row(_firstId, 'Hack night is on'))),
      },
    );
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    unawaited(router.push(RoutePaths.adminAnnouncementEditPath(_firstId)));
    await _settle(tester);

    expect(find.text('Hack night on Friday'), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(0), 'Hack night is on');
    await tester.tap(find.text('Save'));
    await _settle(tester, 12);

    final patches = callsTo(
      adapter,
      'PATCH',
      TeamPaths.broadcastUpdate(_firstId),
    );
    expect(patches, hasLength(1));
    expect(jsonDecode(jsonEncode(patches.single.data)), {
      'title': 'Hack night is on',
    });
  });

  testWidgets('edit with nothing changed sends nothing', (tester) async {
    final adapter = _listAdapter();
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    unawaited(router.push(RoutePaths.adminAnnouncementEditPath(_firstId)));
    await _settle(tester);

    await tester.tap(find.text('Save'));
    await _settle(tester, 12);

    expect(adapter.requests.where((r) => r.method == 'PATCH'), isEmpty);
  });

  testWidgets('a row opens the detail, which deletes after confirming', (
    tester,
  ) async {
    final adapter = _listAdapter(
      extra: {
        'DELETE ${TeamPaths.broadcastDelete(_firstId)}': (_) =>
            FakeResponse(200, okEnvelope(null)),
      },
    );
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

    await tester.tap(_rich('Hack night on Friday'));
    await _settle(tester, 14);

    expect(
      find.text('Bring a laptop and a teammate to the campus lab at 6 pm.'),
      findsOneWidget,
    );
    expect(find.text('Asha Nair'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await _settle(tester);
    expect(find.text('Delete this announcement?'), findsOneWidget);
    expect(
      callsTo(adapter, 'DELETE', TeamPaths.broadcastDelete(_firstId)),
      isEmpty,
    );

    await tester.tap(find.text('Delete').last);
    await _settle(tester, 12);

    expect(
      callsTo(adapter, 'DELETE', TeamPaths.broadcastDelete(_firstId)),
      hasLength(1),
    );
    // Back on the list, never on "Not found", and the row went locally
    // without a refetch.
    expect(find.text('Looks like you wandered off the path.'), findsNothing);
    expect(_rich('Hack night on Friday'), findsNothing);
    expect(
      callsTo(
        adapter,
        'GET',
        TeamPaths.broadcasts,
      ).where((r) => r.queryParameters['page'] == 1),
      hasLength(1),
    );
  });

  testWidgets('editing a row from page 2 keeps it and shows the new title', (
    tester,
  ) async {
    const rowId = 'p2-5';
    final adapter = teamAdapter({
      'GET ${TeamPaths.broadcasts}': (o) {
        final page = o.queryParameters['page'] as int;
        return FakeResponse(
          200,
          _page(
            count: 40,
            results: [
              for (var i = 1; i <= 20; i++)
                _row('p$page-$i', 'Page $page row $i'),
            ],
          ),
        );
      },
      'PATCH ${TeamPaths.broadcastUpdate(rowId)}': (_) =>
          FakeResponse(200, okEnvelope(_row(rowId, 'Renamed row'))),
    });
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -20000));
    await _settle(tester, 12);
    expect(
      callsTo(
        adapter,
        'GET',
        TeamPaths.broadcasts,
      ).where((r) => r.queryParameters['page'] == 2),
      hasLength(1),
    );

    unawaited(router.push(RoutePaths.adminAnnouncementPath(rowId)));
    await _settle(tester, 14);
    expect(find.text('Page 2 row 5'), findsOneWidget);

    await tester.tap(find.text('Edit'));
    await _settle(tester);
    await tester.enterText(find.byType(TextField).at(0), 'Renamed row');
    await tester.tap(find.text('Save'));
    await _settle(tester, 14);

    expect(find.text('Announcement updated'), findsOneWidget);
    expect(find.text('Renamed row'), findsOneWidget);
    expect(find.text('Looks like you wandered off the path.'), findsNothing);
    // No refetch of page 1: the saved row replaced the loaded one.
    expect(
      callsTo(
        adapter,
        'GET',
        TeamPaths.broadcasts,
      ).where((r) => r.queryParameters['page'] == 1),
      hasLength(1),
    );
  });

  testWidgets('delete all says 1 announcement, not 1 announcements', (
    tester,
  ) async {
    final adapter = teamAdapter({
      'GET ${TeamPaths.broadcasts}': (_) =>
          FakeResponse(200, _page(results: [_row('b1', 'Only one')])),
    });
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

    await tester.tap(find.text('Delete all'));
    await _settle(tester);

    expect(find.text('Delete all 1 announcement?'), findsOneWidget);
  });

  testWidgets('a path starting with // is not a valid link', (tester) async {
    final adapter = _listAdapter();
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    unawaited(router.push(RoutePaths.adminAnnouncementNew));
    await _settle(tester);

    await tester.enterText(find.byType(TextField).at(0), 'Hello');
    await tester.enterText(find.byType(TextField).at(1), 'A message.');
    await tester.enterText(find.byType(TextField).at(2), '//evil.example');
    await tester.tap(find.text('Send to everyone'));
    await _settle(tester);

    expect(
      find.text('Use a path like /events, or a link starting with https://.'),
      findsOneWidget,
    );
    expect(find.text('Send to everyone?'), findsNothing);
  });

  testWidgets('a link over 100 characters is refused, not cut short', (
    tester,
  ) async {
    final adapter = _listAdapter();
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    unawaited(router.push(RoutePaths.adminAnnouncementNew));
    await _settle(tester);

    final link = 'https://example.org/${'a' * 81}';
    expect(link.length, 101);
    await tester.enterText(find.byType(TextField).at(0), 'Hello');
    await tester.enterText(find.byType(TextField).at(1), 'A message.');
    await tester.enterText(find.byType(TextField).at(2), link);
    await tester.tap(find.text('Send to everyone'));
    await _settle(tester);

    expect(find.text('Use a link of up to 100 characters.'), findsOneWidget);
    expect(find.text(link), findsOneWidget);
    expect(find.text('Send to everyone?'), findsNothing);
  });

  testWidgets('a title the backend counts as over 100 is refused', (
    tester,
  ) async {
    final adapter = _listAdapter();
    final router = await pumpTeam(
      tester,
      adapter,
      RoutePaths.adminAnnouncements,
    );
    unawaited(router.push(RoutePaths.adminAnnouncementNew));
    await _settle(tester);

    // 100 characters on screen; the thumbs-up with a skin tone is two
    // code points, which is how the backend counts.
    final title = '${'a' * 99}👍🏽';
    await tester.enterText(find.byType(TextField).at(0), title);
    await tester.enterText(find.byType(TextField).at(1), 'A message.');
    await tester.tap(find.text('Send to everyone'));
    await _settle(tester);

    expect(
      find.text(
        'Too long. Some emoji count as 2 or more of the 100 characters.',
      ),
      findsOneWidget,
    );
    expect(find.text('Send to everyone?'), findsNothing);
  });

  group('editing the expiry', () {
    Future<FakeHttpAdapter> openEdit(WidgetTester tester, DateTime now) async {
      final adapter = _listAdapter(
        extra: {
          'PATCH ${TeamPaths.broadcastUpdate(_firstId)}': (_) =>
              FakeResponse(200, okEnvelope(_row(_firstId, 'Hack night'))),
        },
      );
      final router = await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminAnnouncements,
        now: now,
      );
      unawaited(router.push(RoutePaths.adminAnnouncementEditPath(_firstId)));
      await _settle(tester);
      return adapter;
    }

    // The fixture's first announcement expires 2026-11-23 09:30 UTC.
    final expires = DateTime.utc(2026, 11, 23, 9, 30).toLocal();

    Future<void> pickDay(WidgetTester tester, int day) async {
      await tester.tap(find.byIcon(LucideIcons.calendarDays));
      await _settle(tester);
      await tester.tap(find.text('$day'));
      await tester.tap(find.text('OK'));
      await _settle(tester);
    }

    testWidgets('a time in the past is refused', (tester) async {
      // Half an hour after the old time of day, on the 18th.
      final adapter = await openEdit(tester, DateTime.utc(2026, 11, 18, 10));
      await pickDay(tester, 18);
      await tester.tap(find.text('Save'));
      await _settle(tester, 12);

      expect(find.text('Pick an expiry in the future.'), findsOneWidget);
      expect(adapter.requests.where((r) => r.method == 'PATCH'), isEmpty);
    });

    testWidgets('a new day keeps the time and is sent', (tester) async {
      final adapter = await openEdit(tester, teamTestNow);
      await pickDay(tester, 20);
      await tester.tap(find.text('Save'));
      await _settle(tester, 12);

      final patch = callsTo(
        adapter,
        'PATCH',
        TeamPaths.broadcastUpdate(_firstId),
      ).single;
      expect(jsonDecode(jsonEncode(patch.data)), {
        'expires_at': DateTime(
          expires.year,
          expires.month,
          20,
          expires.hour,
          expires.minute,
        ).toUtc().toIso8601String(),
      });
    });

    testWidgets('a new time of day is sent', (tester) async {
      final adapter = await openEdit(tester, teamTestNow);
      expect(find.text(formatTime(expires)), findsOneWidget);

      await tester.tap(find.byIcon(LucideIcons.clock));
      await _settle(tester);
      await tester.tap(find.byIcon(Icons.keyboard_outlined));
      await _settle(tester);
      final fields = find.descendant(
        of: find.byType(Dialog),
        matching: find.byType(TextField),
      );
      // Hour then minute; AM or PM stays as it was.
      await tester.enterText(fields.at(0), '4');
      await tester.enterText(fields.at(1), '15');
      await tester.tap(find.text('OK'));
      await _settle(tester);
      await tester.tap(find.text('Save'));
      await _settle(tester, 12);

      final hour = 4 + (expires.hour >= 12 ? 12 : 0);
      final patch = callsTo(
        adapter,
        'PATCH',
        TeamPaths.broadcastUpdate(_firstId),
      ).single;
      expect(jsonDecode(jsonEncode(patch.data)), {
        'expires_at': DateTime(
          expires.year,
          expires.month,
          expires.day,
          hour,
          15,
        ).toUtc().toIso8601String(),
      });
    });
  });

  group('search and filters', () {
    Map<String, dynamic> lastQuery(FakeHttpAdapter adapter) =>
        callsTo(adapter, 'GET', TeamPaths.broadcasts).last.queryParameters;

    FakeHttpAdapter filtered({List<Map<String, dynamic>>? rows}) =>
        teamAdapter({
          'GET ${TeamPaths.broadcasts}': (_) => FakeResponse(
            200,
            _page(results: rows ?? [_row(_firstId, 'Hack night')]),
          ),
        });

    testWidgets('Live, a source and search go to the backend', (tester) async {
      final adapter = filtered();
      await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);
      expect(lastQuery(adapter), {'page': 1, 'page_size': 20});

      await tester.tap(find.text('Live'));
      await _settle(tester);
      expect(lastQuery(adapter)['status'], 'live');

      await tester.ensureVisible(find.text('Learning circle'));
      await tester.tap(find.text('Learning circle'));
      await _settle(tester);
      expect(lastQuery(adapter)['source'], 'learning_circle');
      expect(lastQuery(adapter)['status'], 'live');

      await tester.enterText(find.byType(TextField), '  hack  night ');
      await tester.pump(const Duration(milliseconds: 400));
      await _settle(tester);
      expect(lastQuery(adapter)['search'], 'hack night');

      // Tapping a chosen chip again shows all.
      await tester.ensureVisible(find.text('Live'));
      await tester.tap(find.text('Live'));
      await _settle(tester);
      expect(lastQuery(adapter).containsKey('status'), isFalse);
      expect(lastQuery(adapter)['search'], 'hack night');
    });

    testWidgets('an expired announcement says so on its row', (tester) async {
      final adapter = filtered(
        rows: [
          {..._row(_firstId, 'Old news'), 'expires_at': '2026-11-17T09:00:00Z'},
        ],
      );
      await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

      expect(_rich('Expired · Team · Asha Nair'), findsOneWidget);
    });

    testWidgets('Delete all is offered only on the whole list', (tester) async {
      final adapter = filtered();
      await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);
      expect(find.text('Delete all'), findsOneWidget);

      await tester.tap(find.text('Expired'));
      await _settle(tester);
      expect(lastQuery(adapter)['status'], 'expired');
      expect(find.text('Delete all'), findsNothing);
    });

    testWidgets('nothing found says to try other filters', (tester) async {
      var first = true;
      final adapter = teamAdapter({
        'GET ${TeamPaths.broadcasts}': (_) {
          final rows = first
              ? [_row(_firstId, 'Hack night')]
              : <Map<String, dynamic>>[];
          first = false;
          return FakeResponse(200, _page(results: rows));
        },
      });
      await pumpTeam(tester, adapter, RoutePaths.adminAnnouncements);

      await tester.ensureVisible(find.text('Event'));
      await tester.tap(find.text('Event'));
      await _settle(tester);
      expect(find.text('No announcements found'), findsOneWidget);
      expect(find.text('Try other words or filters.'), findsOneWidget);
    });
  });

  testWidgets('an announcement that is not loaded shows not found', (
    tester,
  ) async {
    await pumpTeam(
      tester,
      _listAdapter(),
      RoutePaths.adminAnnouncementPath('missing'),
    );

    expect(find.text('Looks like you wandered off the path.'), findsOneWidget);
  });

  // PR #167 review #1: a link can name an announcement past page 1.
  FakeHttpAdapter twoPages() => teamAdapter({
    'GET ${TeamPaths.broadcasts}': (o) {
      final page = int.parse('${o.queryParameters['page']}');
      return FakeResponse(
        200,
        okEnvelope({
          'count': 2,
          'page': page,
          'page_size': 1,
          'results': [
            if (page == 1) _row('p1', 'On the first page'),
            if (page == 2) _row('p2', 'On the second page'),
          ],
        }),
      );
    },
  });

  testWidgets('an edit link to an announcement on a later page opens it', (
    tester,
  ) async {
    final adapter = twoPages();
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncementEditPath('p2'));
    await _settle(tester, 14);

    expect(find.text('On the second page'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
  });

  testWidgets('a link to an announcement on a later page opens its detail', (
    tester,
  ) async {
    // PR #222 review: the detail only looked through the rows loaded so far.
    final adapter = twoPages();
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncementPath('p2'));
    await _settle(tester, 14);

    expect(find.text('On the second page'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);
    expect(find.byType(MuStateDisplay), findsNothing);
  });

  testWidgets('Edit is off while a delete is on its way', (tester) async {
    // PR #222 review: the delete's pop would close Edit instead of the
    // detail, leaving it spinning.
    final adapter = _HeldDeletes(
      _listAdapter(
        extra: {
          'DELETE ${TeamPaths.broadcastDelete(_firstId)}': (_) =>
              FakeResponse(200, okEnvelope(null)),
        },
      ).routes,
    );
    await pumpTeam(tester, adapter, RoutePaths.adminAnnouncementPath(_firstId));
    await _settle(tester, 14);
    MuButton edit() =>
        tester.widget<MuButton>(find.widgetWithText(MuButton, 'Edit'));
    expect(edit().onPressed, isNotNull);

    await tester.tap(find.text('Delete'));
    await _settle(tester);
    await tester.tap(find.text('Delete').last);
    await _settle(tester);
    expect(edit().onPressed, isNull);

    adapter.release.complete();
    await _settle(tester, 12);
  });

  testWidgets(
    'an edit link to no announcement says not found after the last page',
    (tester) async {
      final adapter = twoPages();
      await pumpTeam(
        tester,
        adapter,
        RoutePaths.adminAnnouncementEditPath('missing'),
      );
      await _settle(tester, 14);

      expect(find.byType(MuStateDisplay), findsOneWidget);
      expect(find.text('Save'), findsNothing);
    },
  );
}
