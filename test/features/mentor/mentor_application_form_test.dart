import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/session/mentor_application.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/features/mentor/domain/entities/mentor_application_form.dart';
import 'package:mulearn_app/features/mentor/domain/repositories/mentor_applications_repository.dart';
import 'package:mulearn_app/features/mentor/presentation/providers/mentor_applications_providers.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_application_form_screen.dart';

class _FakeRepo implements MentorApplicationsRepository {
  _FakeRepo({
    this.igs = const [
      (id: 'ig1', name: 'Web Development'),
      (id: 'ig2', name: 'Robotics'),
    ],
  });

  final List<MentorChoice> igs;
  final sent = <MentorApplicationDraft>[];

  @override
  Future<String> submit(MentorApplicationDraft draft) async {
    sent.add(draft);
    return 'Mentor registration submitted successfully.';
  }

  @override
  Future<String> update(String id, MentorApplicationDraft draft) async {
    sent.add(draft);
    return 'Updated';
  }

  @override
  Future<MentorProfileSnapshot?> snapshot() async => null;

  @override
  Future<List<MentorChoice>> interestGroups() async => igs;

  @override
  Future<List<MentorChoice>> companies() async => const [
    (id: 'acme', name: 'Acme Labs'),
  ];

  @override
  Future<List<MentorChoice>> searchColleges(String query) async => const [];
}

void main() {
  Future<_FakeRepo> pump(
    WidgetTester tester, {
    List<MentorApplication> apps = const [],
    MentorProfileSnapshot? snapshot,
    String? editId,
    List<MentorChoice>? igs,
  }) async {
    final repo = igs == null ? _FakeRepo() : _FakeRepo(igs: igs);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => MentorApplicationFormScreen(editId: editId),
        ),
        // Where a sent form goes when there's nothing to pop back to.
        GoRoute(
          path: RoutePaths.mentorApplications,
          builder: (_, __) => const Text('Your applications'),
        ),
      ],
    );
    await tester.binding.setSurfaceSize(const Size(420, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mentorApplicationsRepositoryProvider.overrideWithValue(repo),
          mentorProfileSnapshotProvider.overrideWith((ref) async => snapshot),
          mentorApplicationsProvider.overrideWith((ref) async => apps),
        ],
        child: MaterialApp.router(
          theme: MuThemeData.light(),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return repo;
  }

  testWidgets('missing answers are pointed out and nothing is sent', (
    tester,
  ) async {
    final repo = await pump(tester);
    await tester.tap(find.text('Send application'));
    await tester.pumpAndSettle();
    expect(repo.sent, isEmpty);
    expect(find.text('Pick at least one Interest Group.'), findsWidgets);
    expect(
      find.text(
        'Add at least ${MentorApplicationDraft.expertiseMin} areas of expertise.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('with $maxPreferredIgs groups picked, the rest fade', (
    tester,
  ) async {
    await pump(
      tester,
      igs: [for (var i = 1; i <= 7; i++) (id: 'ig$i', name: 'Group $i')],
    );
    double opacityOf(String name) => tester
        .widget<AnimatedOpacity>(
          find.ancestor(
            of: find.text(name),
            matching: find.byType(AnimatedOpacity),
          ),
        )
        .opacity;

    for (var i = 1; i <= maxPreferredIgs; i++) {
      await tester.tap(find.text('Group $i'));
      await tester.pumpAndSettle();
    }
    expect(find.text('$maxPreferredIgs of $maxPreferredIgs'), findsOneWidget);
    expect(opacityOf('Group 1'), 1);
    expect(opacityOf('Group 6'), MuOpacity.disabled);
    expect(opacityOf('Group 7'), MuOpacity.disabled);

    // Dropping one makes room again.
    await tester.tap(find.text('Group 1'));
    await tester.pumpAndSettle();
    expect(opacityOf('Group 6'), 1);
  });

  testWidgets('with an IG Mentor application open, that tier is locked', (
    tester,
  ) async {
    await pump(
      tester,
      apps: const [
        MentorApplication(id: 'a1', status: 'PENDING', mentorTier: 'IG_MENTOR'),
      ],
    );
    expect(
      find.text('You already have an IG Mentor application.'),
      findsOneWidget,
    );
  });

  testWidgets('an edit keeps its tier and organisation fixed', (tester) async {
    await pump(
      tester,
      editId: 'a1',
      apps: const [
        MentorApplication(
          id: 'a1',
          status: 'PENDING',
          mentorTier: 'COMPANY_MENTOR',
        ),
      ],
      snapshot: const MentorProfileSnapshot(
        applications: [
          MentorApplicationAnswers(
            id: 'a1',
            tier: MentorTier.company,
            organization: (id: 'acme', name: 'Acme Labs'),
          ),
        ],
      ),
    );
    expect(find.text('Edit your application'), findsOneWidget);
    expect(find.text('Acme Labs'), findsOneWidget);
    expect(find.text('How you’ll mentor'), findsNothing);
    expect(find.text('Save changes'), findsOneWidget);
  });

  /// #274: the counter counted saved groups that had no chip on screen, so
  /// they could be neither seen nor removed ("6 of 5", then "2 of 5" with
  /// nothing selected).
  group('saved Interest Groups', () {
    const igApplication = [
      MentorApplication(id: 'a1', status: 'PENDING', mentorTier: 'IG_MENTOR'),
    ];
    final groups = [
      for (var i = 1; i <= 7; i++) (id: 'ig$i', name: 'Group $i'),
    ];

    /// An IG Mentor application in review that saved [ids], with the rest
    /// of the form already valid.
    MentorProfileSnapshot saved(List<String> ids) => MentorProfileSnapshot(
      about:
          'I build Flutter apps and run weekend workshops where students '
          'ship their first one.',
      expertise: const ['Flutter', 'Dart', 'Firebase'],
      applications: [
        MentorApplicationAnswers(
          id: 'a1',
          tier: MentorTier.ig,
          reason: 'I want to help students ship their first apps.',
          preferredIgIds: ids,
        ),
      ],
    );

    /// The Interest Group chips that are on, in order.
    List<String> onChips(WidgetTester tester) => [
      for (final c in tester.widgetList<MuFilterChip>(
        find.byType(MuFilterChip),
      ))
        if (c.selected &&
            (c.label.startsWith('Group ') || c.label == 'No longer offered'))
          c.label,
    ];

    test('take the list’s spelling, once each; unknown ones stay', () {
      expect(
        matchIgIds(
          ['IG1', 'ig1', 'Ig2', 'gone'],
          const [
            (id: 'ig1', name: 'Web Development'),
            (id: 'ig2', name: 'Robotics'),
          ],
        ),
        ['ig1', 'ig2', 'gone'],
      );
    });

    testWidgets('in another letter case, each shows on its chip once', (
      tester,
    ) async {
      final repo = await pump(
        tester,
        editId: 'a1',
        apps: igApplication,
        igs: groups,
        snapshot: saved(['IG1', 'ig1', 'Ig2']),
      );
      expect(find.text('2 of $maxPreferredIgs'), findsOneWidget);
      expect(onChips(tester), ['Group 1', 'Group 2']);

      await tester.tap(find.text('Group 1'));
      await tester.pumpAndSettle();
      expect(find.text('1 of $maxPreferredIgs'), findsOneWidget);
      expect(onChips(tester), ['Group 2']);

      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(repo.sent.single.preferredIgIds, ['ig2']);
    });

    testWidgets('one the list no longer offers has a chip that removes it', (
      tester,
    ) async {
      final repo = await pump(
        tester,
        editId: 'a1',
        apps: igApplication,
        igs: groups,
        snapshot: saved(['ig1', 'ig-gone']),
      );
      expect(find.text('2 of $maxPreferredIgs'), findsOneWidget);
      expect(onChips(tester), ['Group 1', 'No longer offered']);
      expect(
        find.text('A saved group is no longer offered. Tap it to remove it.'),
        findsOneWidget,
      );

      await tester.tap(find.text('No longer offered'));
      await tester.pumpAndSettle();
      expect(find.text('1 of $maxPreferredIgs'), findsOneWidget);
      expect(onChips(tester), ['Group 1']);
      expect(find.textContaining('no longer offered'), findsNothing);

      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(repo.sent.single.preferredIgIds, ['ig1']);
    });

    testWidgets('six saved: all six show, and each one can be removed', (
      tester,
    ) async {
      final repo = await pump(
        tester,
        editId: 'a1',
        apps: igApplication,
        igs: groups,
        snapshot: saved(['ig1', 'IG2', 'ig-gone', 'ig3', 'ig4', 'ig5']),
      );
      expect(find.text('6 of $maxPreferredIgs'), findsOneWidget);
      expect(onChips(tester), hasLength(6));

      // Over the limit nothing is sent until one goes.
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(repo.sent, isEmpty);
      expect(find.text('Pick at most $maxPreferredIgs.'), findsWidgets);

      for (final chip in [
        'Group 1',
        'Group 2',
        'No longer offered',
        'Group 3',
        'Group 4',
        'Group 5',
      ]) {
        await tester.tap(find.text(chip));
        await tester.pumpAndSettle();
      }
      expect(find.text('0 of $maxPreferredIgs'), findsOneWidget);
      expect(onChips(tester), isEmpty);
    });
  });
}
