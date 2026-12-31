import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/profile/data/dtos/user_profile_dto.dart';
import 'package:mulearn_app/features/profile/domain/entities/badges_data.dart';
import 'package:mulearn_app/features/profile/domain/entities/karma_distribution_entry.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';
import 'package:mulearn_app/features/profile/presentation/providers/badges_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/user_log_controller.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_karma_tab.dart';

import '../../support/fixtures.dart';

/// "Where it comes from" on the profile's Karma tab.
void main() {
  UserProfile profileOf(String fixture) => UserProfileDto.fromJson(
    loadFixtureResponse('serializer/$fixture')! as Map<String, dynamic>,
  ).toDomain();

  Future<void> show(WidgetTester tester, UserProfile profile) async {
    await tester.binding.setSurfaceSize(const Size(360, 3000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          userLogProvider.overrideWith((ref) async => const []),
          badgesProvider.overrideWith(
            (ref, muid) async => BadgesData(fullName: profile.fullName),
          ),
        ],
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: ProfileKarmaTab(profile: profile),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final rows = find.byWidgetPredicate(
    (w) => w is Semantics && (w.properties.label?.endsWith(' karma') ?? false),
  );

  /// What a screen reader says for each row, from the top.
  List<String> spoken(WidgetTester tester) => [
    for (final row in tester.widgetList<Semantics>(rows)) row.properties.label!,
  ];

  testWidgets('lists every source of karma, the largest first', (tester) async {
    await show(tester, profileOf('user_profile_karma'));

    expect(find.text('Where it comes from'), findsOneWidget);
    // Not the 30 taken away again, nor the levels of the same tasks.
    expect(spoken(tester), [
      'Campus Hackathon, 500 karma',
      'Web Development, 300 karma',
      'Intern tasks, 208 karma',
      'Artificial Intelligence, 150 karma',
      'Foundation, 120 karma',
      'Open Source Evening, 50 karma',
      'Community, 20 karma',
    ]);
    expect(find.textContaining('Show all'), findsNothing);
  });

  testWidgets('each bar is as long as its share of the largest', (
    tester,
  ) async {
    await show(tester, profileOf('user_profile_karma'));

    final cobalt = tester
        .element(find.byType(ProfileKarmaTab))
        .mu
        .colors
        .cobalt;
    final bars = [
      for (final box in tester.renderObjectList<RenderBox>(
        find.descendant(
          of: rows,
          matching: find.byWidgetPredicate(
            (w) => w is ColoredBox && w.color == cobalt,
          ),
        ),
      ))
        box.size,
    ];
    expect(bars, hasLength(7));
    expect({for (final bar in bars) bar.height}, {8});
    expect(bars[1].width, moreOrLessEquals(bars[0].width * 300 / 500));
    expect(bars[6].width, moreOrLessEquals(bars[0].width * 20 / 500));
  });

  testWidgets('a long list starts with its eight largest', (tester) async {
    UserProfile withSources(int count) =>
        profileOf('user_profile_intern').copyWith(
          karmaDistribution: [
            for (var i = 1; i <= count; i++)
              KarmaDistributionEntry(source: 'Event $i', karma: i * 10),
            // Isn't shown, so it doesn't count.
            const KarmaDistributionEntry(source: 'Correction', karma: -30),
          ],
        );

    await show(tester, withSources(8));
    expect(spoken(tester), hasLength(8));
    expect(find.textContaining('Show all'), findsNothing);

    await show(tester, withSources(10));
    expect(spoken(tester), hasLength(8));
    expect(spoken(tester).last, 'Event 3, 30 karma');

    await tester.tap(find.widgetWithText(MuButton, 'Show all 10'));
    await tester.pumpAndSettle();
    expect(spoken(tester), hasLength(10));
    expect(spoken(tester).last, 'Event 1, 10 karma');
    expect(find.textContaining('Show all'), findsNothing);
  });

  testWidgets('without karma there is no such card', (tester) async {
    await show(tester, profileOf('user_profile_intern'));

    expect(find.text('Karma history'), findsOneWidget);
    expect(find.text('Where it comes from'), findsNothing);
    expect(
      find.text('No karma yet. Finish a task to earn some.'),
      findsOneWidget,
    );
  });

  testWidgets('an internship’s karma isn’t missing without a word', (
    tester,
  ) async {
    await show(
      tester,
      profileOf('user_profile_intern').copyWith(
        karmaDistribution: const [
          KarmaDistributionEntry(source: 'Intern tasks', karma: 208),
        ],
      ),
    );
    expect(spoken(tester), ['Intern tasks, 208 karma']);
    expect(find.textContaining('No karma yet'), findsNothing);
    expect(
      find.text('Karma from an internship isn’t listed here.'),
      findsOneWidget,
    );
  });
}
