import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_header.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_sheet.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_view.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// Faults seen on a simulator (2026-11-30): the name ran under the clock, and
/// a theme change left the pinned Karma | Achievements band in the old colour.
/// And #217: in light theme the sheet was night, with light cards and dark
/// chips on it.
void main() {
  final theme = ValueNotifier<ThemeData>(MuThemeData.light());

  Future<void> pump(
    WidgetTester tester, {
    double height = 2532,
    List<String>? roles,
    Map<String, String> socials = const {'github': 'ana'},
    Future<void>? socialsHeld,
  }) async {
    theme.value = MuThemeData.light();
    final profile = loadFixture('dev/user_profile');
    if (roles != null) (profile['response'] as Map)['roles'] = roles;
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture('dev/user_info')),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, profile),
      'GET /api/v1/dashboard/profile/': (_) =>
          FakeResponse(200, loadFixture('dev/editable_profile')),
      'GET /api/v1/dashboard/profile/ig-edit/': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': <Object>[],
      }),
      'GET /api/v1/dashboard/profile/socials/': (_) => FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': socials,
      }),
    });
    if (socialsHeld != null) {
      adapter.holds['GET /api/v1/dashboard/profile/socials/'] = socialsHeld;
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
    tester.view.physicalSize = Size(1170, height);
    tester.view.padding = const FakeViewPadding(top: 141); // 47 logical
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: ValueListenableBuilder(
          valueListenable: theme,
          builder: (_, data, _) =>
              MaterialApp(theme: data, home: const ProfileScreen()),
        ),
      ),
    );
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  double backdrop(WidgetTester tester) => tester
      .widget<FadeTransition>(find.byKey(const Key('profile-status-backdrop')))
      .opacity
      .value;

  testWidgets('the backdrop comes in before the name reaches the clock', (
    tester,
  ) async {
    await pump(tester);
    expect(backdrop(tester), 0);
    final nameTop = tester.getTopLeft(find.byType(PosterName)).dy;

    tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position
        .jumpTo(nameTop - 47 + 12);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(backdrop(tester), 1);
  });

  testWidgets('switching to dark repaints the Karma | Achievements band', (
    tester,
  ) async {
    // Tall enough to build the band below the header and sheet.
    await pump(tester, height: 6000);
    Color band() => tester
        .widget<ColoredBox>(
          find
              .ancestor(
                of: find.text('Achievements'),
                matching: find.byType(ColoredBox),
              )
              .first,
        )
        .color;
    final light = band();

    theme.value = MuThemeData.dark();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final dark = tester.element(find.byType(PosterName)).mu.colors.chalk;
    expect(dark, isNot(light));
    expect(band(), dark);
  });

  /// The status-bar style the profile asks for.
  SystemUiOverlayStyle statusBar(WidgetTester tester) => tester
      .widget<AnnotatedRegion<SystemUiOverlayStyle>>(
        find
            .descendant(
              of: find.byType(ProfileView),
              matching: find.byWidgetPredicate(
                (w) => w is AnnotatedRegion<SystemUiOverlayStyle>,
              ),
            )
            .first,
      )
      .value;

  void scrollPastName(WidgetTester tester) {
    final nameTop = tester.getTopLeft(find.byType(PosterName)).dy;
    tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position
        .jumpTo(nameTop - 47 + 12);
  }

  Color textColor(WidgetTester tester, String text) =>
      tester.widget<Text>(find.text(text)).style!.color!;

  /// The colour of the nearest box behind [text].
  Color groundOf(WidgetTester tester, String text) => tester
      .widgetList<Container>(
        find.ancestor(of: find.text(text), matching: find.byType(Container)),
      )
      .map((c) => (c.decoration as BoxDecoration?)?.color ?? c.color)
      .whereType<Color>()
      .first;

  /// The colour the sheet itself is painted in.
  Color sheetGround(WidgetTester tester) => tester
      .widgetList<Container>(
        find.descendant(
          of: find.byType(ProfileSheet),
          matching: find.byType(Container),
        ),
      )
      .map((c) => (c.decoration as BoxDecoration?)?.color ?? c.color)
      .whereType<Color>()
      .first;

  /// The rounded top the sheet draws up into the hero.
  Color capGround(WidgetTester tester) =>
      (tester
                  .widget<DecoratedBox>(
                    find
                        .descendant(
                          of: find.byType(Positioned),
                          matching: find.byWidgetPredicate(
                            (w) =>
                                w is DecoratedBox &&
                                (w.decoration as BoxDecoration).borderRadius !=
                                    null,
                          ),
                        )
                        .first,
                  )
                  .decoration
              as BoxDecoration)
          .color!;

  /// The backdrop behind the status bar.
  Color backdropGround(WidgetTester tester) => tester
      .widget<ColoredBox>(
        find.descendant(
          of: find.byKey(const Key('profile-status-backdrop')),
          matching: find.byType(ColoredBox),
        ),
      )
      .color;

  /// How far down the page the sheet ends, at the top of the scroll.
  double sheetEnd(WidgetTester tester) =>
      tester.getRect(find.byType(ProfileSheet)).bottom;

  /// Where the hero ends, at the top of the scroll: past it, only the sheet
  /// is under the clock.
  double heroEnd(WidgetTester tester) =>
      tester.getRect(find.byType(ProfileHeader)).bottom;

  void jumpTo(WidgetTester tester, double y) => tester
      .state<ScrollableState>(find.byType(Scrollable).first)
      .position
      .jumpTo(y);

  testWidgets('in light theme the sheet is the light page', (tester) async {
    await pump(tester, height: 6000);
    final c = tester.element(find.byType(ProfileSheet)).mu.colors;

    expect(sheetGround(tester), c.chalk);
    expect(capGround(tester), c.chalk, reason: 'the rounded top');
    expect(backdropGround(tester), c.chalk);
    expect(groundOf(tester, 'Badges'), c.surface, reason: 'a stat card');
    expect(textColor(tester, 'SOCIALS'), c.ink3);
    expect(textColor(tester, 'GitHub'), c.ink);
    expect(groundOf(tester, 'GitHub'), c.surface, reason: 'a light chip');
    final edits = tester.widgetList<Text>(find.text('Edit'));
    expect(edits, hasLength(2), reason: 'interests and socials');
    expect(
      edits.map((t) => t.style!.color),
      everyElement(c.cobaltText),
      reason: 'volt text is unreadable on a light page',
    );
  });

  testWidgets('a role not yet asked for shows on a pill that stands out', (
    tester,
  ) async {
    await pump(tester, height: 6000, roles: ['Student', 'Mentor']);

    final pill = tester.widget<MuPill>(find.widgetWithText(MuPill, 'Mentor'));
    expect(pill.tone, MuPillTone.cobalt, reason: 'a sunk pill vanishes');
  });

  testWidgets('in dark theme the sheet stays the dark page', (tester) async {
    await pump(tester, height: 6000);
    theme.value = MuThemeData.dark();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final c = tester.element(find.byType(ProfileSheet)).mu.colors;

    expect(sheetGround(tester), MuPalette.dark.chalk);
    expect(capGround(tester), MuPalette.dark.chalk);
    expect(groundOf(tester, 'GitHub'), c.surface);
    expect(textColor(tester, 'GitHub'), MuPalette.dark.ink);
  });

  testWidgets('status-bar icons turn dark over the light sheet', (
    tester,
  ) async {
    await pump(tester);
    expect(statusBar(tester), SystemUiOverlayStyle.light, reason: 'hero');

    scrollPastName(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(statusBar(tester), SystemUiOverlayStyle.dark);
  });

  testWidgets('they turn with the backdrop, halfway through its fade', (
    tester,
  ) async {
    await pump(tester);

    scrollPastName(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(backdrop(tester), lessThan(0.5));
    expect(statusBar(tester), SystemUiOverlayStyle.light, reason: 'on cobalt');
    await tester.pump(const Duration(milliseconds: 60));
    expect(backdrop(tester), greaterThan(0.5));
    expect(statusBar(tester), SystemUiOverlayStyle.dark);
    await tester.pump(const Duration(milliseconds: 300));

    jumpTo(tester, 0);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(
      statusBar(tester),
      SystemUiOverlayStyle.dark,
      reason: 'the light backdrop is still mostly there',
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(statusBar(tester), SystemUiOverlayStyle.light);
  });

  testWidgets('past the sheet they stay dark over the pinned band', (
    tester,
  ) async {
    await pump(tester, height: 1500);
    final end = sheetEnd(tester);

    jumpTo(tester, end - 47 + 40);
    await tester.pump(const Duration(milliseconds: 300));

    expect(backdrop(tester), 0, reason: 'the band paints the status bar');
    expect(statusBar(tester), SystemUiOverlayStyle.dark);
  });

  testWidgets('a scroll straight onto the sheet turns them dark at once', (
    tester,
  ) async {
    await pump(tester, height: 1500);
    final y = heroEnd(tester) + 10;
    expect(y, lessThan(sheetEnd(tester) - 47), reason: 'still on the sheet');

    jumpTo(tester, y);
    await tester.pump();

    expect(backdrop(tester), 1);
    expect(statusBar(tester), SystemUiOverlayStyle.dark);
  });

  testWidgets('back up from the pinned band they never turn white', (
    tester,
  ) async {
    await pump(tester, height: 1500);
    final end = sheetEnd(tester);
    expect(end - 47 - 40, greaterThan(heroEnd(tester)), reason: 'the sheet');
    jumpTo(tester, end - 47 + 40);
    await tester.pump(const Duration(milliseconds: 300));
    expect(backdrop(tester), 0, reason: 'faded out over the band');

    jumpTo(tester, end - 47 - 40);
    await tester.pump();
    expect(statusBar(tester), SystemUiOverlayStyle.dark);
    await tester.pump(const Duration(milliseconds: 60));
    expect(statusBar(tester), SystemUiOverlayStyle.dark);
    expect(backdrop(tester), 1);
  });

  testWidgets('the backdrop follows the sheet growing under a still scroll', (
    tester,
  ) async {
    final socials = Completer<void>();
    await pump(
      tester,
      // Short, so the jump below stays inside the page: no bounce.
      height: 900,
      socials: {
        for (final site in [
          'github',
          'facebook',
          'instagram',
          'linkedin',
          'dribble',
          'behance',
          'stackoverflow',
          'medium',
          'hackerrank',
        ])
          site: 'ana',
      },
      socialsHeld: socials.future,
    );
    // Past the sheet, on the pinned band: no backdrop.
    jumpTo(tester, sheetEnd(tester) - 47 + 10);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(backdrop(tester), 0);
    final position = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    expect(position.pixels, lessThan(position.maxScrollExtent));

    // The socials come in, rows of them: the sheet runs under the clock
    // again, with no scroll to say so.
    socials.complete();
    // The reply, the rebuild, the page telling of its new size, the fade.
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(backdrop(tester), 1);
    expect(statusBar(tester), SystemUiOverlayStyle.dark);
  });

  testWidgets('in dark theme they stay light past the hero', (tester) async {
    await pump(tester);
    theme.value = MuThemeData.dark();
    await tester.pump(const Duration(milliseconds: 300));

    scrollPastName(tester);
    await tester.pump(const Duration(milliseconds: 300));

    expect(statusBar(tester), SystemUiOverlayStyle.light);
  });
}
