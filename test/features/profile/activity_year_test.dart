import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/profile/domain/entities/badges_data.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_log_entry.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';
import 'package:mulearn_app/features/profile/presentation/providers/badges_controller.dart';
import 'package:mulearn_app/features/profile/presentation/providers/user_log_controller.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_karma_tab.dart';

/// The Activity card shows recent weeks. Someone active in past years but
/// quiet this year looked inactive, so year chips open any past year with
/// karma.
void main() {
  final thisYear = DateTime.now().year;

  /// [karma] on June 15 of [year], at noon local time.
  UserLogEntry entry(int year, int karma) => UserLogEntry(
    taskName: 'Task $year',
    karma: karma,
    createdDate: DateTime(year, 6, 15, 12).toIso8601String(),
  );

  Future<void> show(WidgetTester tester, List<UserLogEntry> log) async {
    await tester.binding.setSurfaceSize(const Size(420, 4000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          userLogProvider.overrideWith((ref) async => log),
          badgesProvider.overrideWith(
            (ref, muid) async => const BadgesData(fullName: 'Asha'),
          ),
        ],
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const Scaffold(
            body: SingleChildScrollView(
              child: ProfileKarmaTab(
                profile: UserProfile(
                  id: 'u1',
                  fullName: 'Asha',
                  muid: 'asha@mulearn',
                  karma: 1000,
                  isPublic: true,
                  joined: '2023-01-01',
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder chip(String label) => find.widgetWithText(MuFilterChip, label);

  /// The Activity card's caption, e.g. "karma in 2025".
  Finder caption(String text) => find.textContaining(text, findRichText: true);

  testWidgets('no year chips when all the karma is from this year', (
    tester,
  ) async {
    await show(tester, [entry(thisYear, 50)]);

    expect(find.byType(MuFilterChip), findsNothing);
    expect(caption('karma in the last'), findsOneWidget);
  });

  testWidgets('a past year opens from its chip, with its own total', (
    tester,
  ) async {
    await show(tester, [
      entry(thisYear - 1, 120),
      entry(thisYear - 1, 30),
      entry(thisYear - 3, 40),
      // Dated after the phone's clock, as at New Year with the clock behind.
      entry(thisYear + 1, 5),
    ]);

    // Recent first, then the years with karma, newest first; no chip for
    // the quiet years in between.
    expect(chip('Recent'), findsOneWidget);
    expect(chip('${thisYear - 1}'), findsOneWidget);
    expect(chip('${thisYear - 3}'), findsOneWidget);
    expect(chip('${thisYear - 2}'), findsNothing);
    expect(chip('${thisYear + 1}'), findsNothing);
    expect(
      tester.getTopLeft(chip('${thisYear - 1}')).dx,
      lessThan(tester.getTopLeft(chip('${thisYear - 3}')).dx),
    );
    expect(caption('karma in the last'), findsOneWidget);

    await tester.tap(chip('${thisYear - 1}'));
    await tester.pumpAndSettle();
    expect(caption('150  karma in ${thisYear - 1}'), findsOneWidget);
    expect(
      tester.widget<MuFilterChip>(chip('${thisYear - 1}')).selected,
      isTrue,
    );

    // A year's first week often starts in December; January still gets
    // its label, ahead of February's.
    expect(find.text('Jan'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Jan')).dx,
      lessThan(tester.getTopLeft(find.text('Feb')).dx),
    );

    await tester.tap(chip('${thisYear - 3}'));
    await tester.pumpAndSettle();
    expect(caption('40  karma in ${thisYear - 3}'), findsOneWidget);

    await tester.tap(chip('Recent'));
    await tester.pumpAndSettle();
    expect(caption('karma in the last'), findsOneWidget);
  });

  testWidgets("this year's chip counts up to today, this week included", (
    tester,
  ) async {
    final now = DateTime.now();
    await show(tester, [
      entry(thisYear - 1, 10),
      UserLogEntry(
        taskName: 'Today',
        karma: 7,
        createdDate: DateTime(
          now.year,
          now.month,
          now.day,
          12,
        ).toIso8601String(),
      ),
    ]);

    await tester.tap(chip('$thisYear'));
    await tester.pumpAndSettle();
    expect(caption('7  karma in $thisYear'), findsOneWidget);
  });
}
