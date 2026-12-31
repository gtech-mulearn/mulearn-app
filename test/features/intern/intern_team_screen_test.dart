import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'intern_test_support.dart';

const _members = 'GET $internBase/team/members/';
const _status = 'GET $internBase/overview/status/';

/// The team the intern works in.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = internAdapter());

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(360, 900),
    double textScale = 1,
  }) => pumpIntern(
    tester,
    adapter,
    '/intern/team',
    size: size,
    textScale: textScale,
  );

  /// Who is shown.
  List<String> names(WidgetTester tester) => [
    for (final row in tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)))
      row.subject,
  ];

  Map<String, dynamic> member(String name) => {
    'full_name': name,
    'muid': '${name.toLowerCase().replaceAll(' ', '.')}@mulearn',
    'profile_pic': null,
    'is_lead': false,
  };

  /// Makes the backend say that the internship is over.
  void endInternship() =>
      adapter.routes[_members] = (_) =>
          FakeResponse(400, loadFixture('serializer/intern_team_ended'));

  testWidgets('the home leads to it', (tester) async {
    await pumpIntern(tester, adapter, '/intern', size: const Size(360, 2000));
    await tester.tap(find.text('Who you work with'));
    await settleIntern(tester);
    expect(find.text('4 members'), findsOneWidget);
  });

  testWidgets('names the team, everyone in it, and who leads it', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('Pixel Pioneers'), findsOneWidget);
    expect(find.widgetWithText(MuPill, 'PIX'), findsOneWidget);
    expect(find.text('4 members'), findsOneWidget);
    expect(
      [
        for (final row in tester.widgetList<MuFeedRow>(find.byType(MuFeedRow)))
          (row.subject, row.time, row.trailing != null, row.divider),
      ],
      [
        ('Arjun Menon', 'arjun@mulearn', false, true),
        ('Diya Joseph', 'diya@mulearn', false, true),
        ('Meera Nair', 'meera@mulearn', true, true),
        ('Sana Rahman', 'sana@mulearn', false, false),
      ],
    );
    expect(find.widgetWithText(MuPill, 'Lead'), findsOneWidget);
  });

  testWidgets('a screen reader hears a row as one', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    expect(
      find.bySemanticsLabel('Meera Nair, meera@mulearn, Lead'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Diya Joseph, diya@mulearn'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('a photo is shown', (tester) async {
    const photo = 'https://dev.mulearn.org/media/user/profile/diya.png';
    adapter.routes[_members] = (_) => FakeResponse(
      200,
      internPageOf([
        {...member('Diya Joseph'), 'profile_pic': photo},
      ]),
    );
    await pump(tester);
    expect(tester.widget<MuAvatar>(find.byType(MuAvatar)).url, photo);
  });

  testWidgets('a row opens the person’s profile', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Diya Joseph', findRichText: true));
    await settleIntern(tester);
    expect(find.text('profile of diya@mulearn'), findsOneWidget);

    await goBack(tester);
    expect(find.text('4 members'), findsOneWidget);
    expect(sentTo(adapter, _members), hasLength(1));
  });

  testWidgets('the team is there also when its name isn’t', (tester) async {
    adapter.routes[_status] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.text('4 members'), findsOneWidget);
    expect(names(tester), hasLength(4));
    expect(find.text('Down.'), findsNothing);
  });

  testWidgets('without a short name there is no empty label', (tester) async {
    adapter.routes[_status] = (_) => FakeResponse(
      200,
      internFixture('intern_status', {
        'team': {'id': 'team-pix', 'name': 'Pixel Pioneers', 'code': null},
      }),
    );
    await pump(tester);
    expect(find.text('Pixel Pioneers'), findsOneWidget);
    // Only the Lead's.
    expect(find.byType(MuPill), findsOneWidget);
  });

  group('a search', () {
    setUp(
      () => adapter.routes[_members] = (request) =>
          switch (request.uri.queryParameters['search']) {
            null => FakeResponse(200, loadFixture('serializer/intern_team')),
            'diya' => FakeResponse(200, internPageOf([member('Diya Joseph')])),
            _ => FakeResponse(200, internPageOf(const [])),
          },
    );

    testWidgets('waits for a pause, and says how many it found', (
      tester,
    ) async {
      await pump(tester);
      await tester.enterText(find.byType(TextField), 'di');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'diya ');
      await settleIntern(tester);
      expect(
        [
          for (final uri in sentTo(adapter, _members))
            uri.queryParameters['search'],
        ],
        [null, 'diya'],
      );
      expect(find.text('1 member found'), findsOneWidget);
      expect(names(tester), ['Diya Joseph']);

      await tester.enterText(find.byType(TextField), '');
      await settleIntern(tester);
      expect(find.text('4 members'), findsOneWidget);
    });

    testWidgets('that finds nobody says so', (tester) async {
      await pump(tester);
      await tester.enterText(find.byType(TextField), 'zz');
      await settleIntern(tester);
      expect(find.text('0 members found'), findsOneWidget);
      expect(find.text('No one matches'), findsOneWidget);
      expect(find.text('Try another name or μID.'), findsOneWidget);
    });

    testWidgets('is still there after a pull', (tester) async {
      await pump(tester);
      await tester.enterText(find.byType(TextField), 'diya');
      await settleIntern(tester);
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(names(tester), ['Diya Joseph']);
      expect(sentTo(adapter, _members).last.queryParameters['search'], 'diya');
    });
  });

  testWidgets('more of a big team come as the end comes into view', (
    tester,
  ) async {
    adapter.routes[_members] = (request) {
      final first = request.uri.queryParameters['pageIndex'] == '1';
      return FakeResponse(
        200,
        internPageOf(
          [
            for (var i = first ? 0 : 20; i < (first ? 20 : 25); i++)
              member('Intern ${i + 10}'),
          ],
          hasNext: first,
          count: 25,
        ),
      );
    };
    await pump(tester);
    expect(find.text('25 members'), findsOneWidget);
    expect(sentTo(adapter, _members), hasLength(1));

    await tester.scrollUntilVisible(
      find.text('Intern 34', findRichText: true),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await settleIntern(tester);
    expect(sentTo(adapter, _members), hasLength(2));
    expect(find.byType(MuFeedRow).evaluate(), isNotEmpty);
  });

  group('someone who isn’t working in a team', () {
    testWidgets('reads why, and that isn’t an error', (tester) async {
      endInternship();
      await pump(tester);
      expect(find.text('No team right now'), findsOneWidget);
      expect(
        find.text('Your internship ended on 05 Jan 2027.'),
        findsOneWidget,
      );
      expect(find.byType(ErrorRetryView), findsNothing);
      expect(find.byType(MuSearchField), findsNothing);
    });

    testWidgets('sees it on a pull once they do', (tester) async {
      final works = adapter.routes[_members]!;
      endInternship();
      await pump(tester);

      adapter.routes[_members] = works;
      await pullToRefresh(tester, find.byType(ListView));
      expect(find.text('No team right now'), findsNothing);
      expect(names(tester), hasLength(4));
    });

    testWidgets('no longer sees the others, once it is over', (tester) async {
      await pump(tester);
      endInternship();
      await pullToRefresh(tester, find.byType(CustomScrollView));
      expect(find.text('No team right now'), findsOneWidget);
      expect(find.byType(MuFeedRow), findsNothing);
      await letToastLeave(tester);
    });
  });

  testWidgets('a failed load says so, and Retry shows that it loads', (
    tester,
  ) async {
    final works = adapter.routes[_members]!;
    adapter.routes[_members] = (_) => internRefusal('Down.', status: 500);
    await pump(tester);
    expect(find.byType(ErrorRetryView), findsOneWidget);

    final reply = Completer<void>();
    adapter
      ..routes[_members] = works
      ..holds[_members] = reply.future;
    await tester.tap(find.text('Retry'));
    await settleIntern(tester);
    expect(find.text('Loading the team…'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);

    reply.complete();
    await settleIntern(tester);
    expect(names(tester), hasLength(4));
  });

  testWidgets('a pull loads the team and its name again', (tester) async {
    await pump(tester);
    adapter
      ..routes[_status] = ((_) => FakeResponse(
        200,
        internFixture('intern_status', {
          'team': {'id': 'team-be', 'name': 'Backend Builders', 'code': 'BE'},
        }),
      ))
      ..routes[_members] = (_) =>
          FakeResponse(200, internPageOf([member('Ravi Kumar')]));
    await pullToRefresh(tester, find.byType(CustomScrollView));
    expect(find.text('Backend Builders'), findsOneWidget);
    expect(find.text('1 member'), findsOneWidget);
    expect(names(tester), ['Ravi Kumar']);
  });

  testWidgets('a pull that fails keeps everyone and says so', (tester) async {
    await pump(tester);
    adapter.routes[_members] = (_) => internRefusal('Down.', status: 500);
    await pullToRefresh(tester, find.byType(CustomScrollView));
    expect(names(tester), hasLength(4));
    expect(find.byIcon(LucideIcons.alertTriangle), findsOneWidget);
    await letToastLeave(tester);
  });

  testWidgets('fits a narrow phone with large text', (tester) async {
    adapter
      ..routes[_status] = ((_) => FakeResponse(
        200,
        internFixture('intern_status', {
          'team': {
            'id': 'team-pix',
            'name': 'Pixel Pioneers of the Design Community',
            'code': 'PIXELS',
          },
        }),
      ))
      ..routes[_members] = (_) => FakeResponse(
        200,
        internPageOf([
          {...member('Meenakshi Venkataraman'), 'is_lead': true},
        ]),
      );
    await pump(tester, textScale: 2);
    expect(tester.takeException(), isNull);
    expect(names(tester), ['Meenakshi Venkataraman']);
  });
}
