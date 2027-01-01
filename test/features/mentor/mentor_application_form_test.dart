import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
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
    this.saved,
    this.profileRefused = false,
    this.profileError,
    this.ownError,
    this.sendError,
  });

  final List<MentorChoice> igs;

  /// What both the profile and an own application answer with.
  final MentorProfileSnapshot? saved;

  /// The profile answers nothing: the Mentor role isn't verified yet.
  final bool profileRefused;

  /// Thrown by the profile instead of answering.
  final Exception? profileError;

  /// Thrown by an own application instead of answering.
  Exception? ownError;

  /// Holds an own application's answer back until it completes.
  Completer<void>? ownHold;

  /// Thrown by every send.
  final Exception? sendError;

  final sent = <MentorApplicationDraft>[];

  /// Each send: null for a new application, else the application id and
  /// whether it was sent again.
  final sends = <(String, bool)?>[];
  final ownRequested = <String>[];
  int profileRequests = 0;

  @override
  Future<String> submit(MentorApplicationDraft draft) async {
    if (sendError case final e?) throw e;
    sent.add(draft);
    sends.add(null);
    return 'Mentor registration submitted successfully.';
  }

  @override
  Future<String> update(
    String id,
    MentorApplicationDraft draft, {
    bool resubmit = false,
  }) async {
    if (sendError case final e?) throw e;
    sent.add(draft);
    sends.add((id, resubmit));
    return 'Updated';
  }

  @override
  Future<MentorProfileSnapshot?> ownApplication(String id) async {
    ownRequested.add(id);
    if (ownHold case final hold?) await hold.future;
    if (ownError case final e?) throw e;
    return saved;
  }

  @override
  Future<MentorProfileSnapshot?> snapshot() async {
    profileRequests++;
    if (profileError case final e?) throw e;
    return profileRefused ? null : saved;
  }

  @override
  Future<List<MentorChoice>> interestGroups() async => igs;

  @override
  Future<List<MentorChoice>> companies() async => const [
    (id: 'acme', name: 'Acme Labs'),
  ];

  @override
  Future<List<MentorChoice>> searchColleges(String query) async => const [];
}

/// A profile and application [tier] whose answers are already valid.
MentorProfileSnapshot _complete(
  MentorTier tier, {
  String id = 'a1',
  MentorChoice? org,
}) => MentorProfileSnapshot(
  about:
      'I build Flutter apps and run weekend workshops where students '
      'ship their first one.',
  expertise: const ['Flutter', 'Dart', 'Firebase'],
  applications: [
    MentorApplicationAnswers(
      id: id,
      tier: tier,
      organization: org,
      reason: 'I want to help students ship their first apps.',
      preferredIgIds: const ['ig1'],
    ),
  ],
);

/// The tier the form has chosen.
MentorTier _chosenTier(WidgetTester tester) => tester
    .widget<MuRadioCard<MentorTier>>(find.byType(MuRadioCard<MentorTier>).first)
    .groupValue!;

void main() {
  Future<_FakeRepo> pump(
    WidgetTester tester, {
    List<MentorApplication> apps = const [],
    MentorProfileSnapshot? snapshot,
    String? editId,
    String? fromId,
    String? tier,
    List<MentorChoice>? igs,
    bool profileRefused = false,
    Exception? profileError,
    Exception? ownError,
    Exception? sendError,
  }) async {
    final repo = igs == null
        ? _FakeRepo(
            saved: snapshot,
            profileRefused: profileRefused,
            profileError: profileError,
            ownError: ownError,
            sendError: sendError,
          )
        : _FakeRepo(
            igs: igs,
            saved: snapshot,
            profileRefused: profileRefused,
            profileError: profileError,
            ownError: ownError,
            sendError: sendError,
          );
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => MentorApplicationFormScreen(
            editId: editId,
            fromId: fromId,
            tier: tier,
          ),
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

  testWidgets('a text about you that is too long is refused, not cut', (
    tester,
  ) async {
    final repo = await pump(tester, snapshot: _complete(MentorTier.ig));
    final about = find.widgetWithText(MuTextField, 'About you');
    const max = MentorApplicationDraft.aboutMax;
    await tester.enterText(about, 'a' * (max + 1));
    await tester.tap(find.text('Send application'));
    await tester.pumpAndSettle();
    final field = tester.widget<MuTextField>(about);
    expect(field.error, 'Keep it under $max characters.');
    expect(field.controller!.text, hasLength(max + 1));
    expect(repo.sent, isEmpty);

    // An emoji is one character, as the backend counts.
    await tester.enterText(about, '🎉' * max);
    await tester.tap(find.text('Send application'));
    await tester.pumpAndSettle();
    expect(tester.widget<MuTextField>(about).error, isNull);
  });

  for (final (label, wrong, stillWrong, error) in [
    (
      'About you',
      'a' * (MentorApplicationDraft.aboutMax + 2),
      'a' * (MentorApplicationDraft.aboutMax + 1),
      'Keep it under ${MentorApplicationDraft.aboutMax} characters.',
    ),
    (
      'Why you want to mentor',
      'To help',
      'To help.',
      'Write at least ${MentorApplicationDraft.reasonMin} characters on why.',
    ),
    (
      'LinkedIn (optional)',
      'me',
      'my profile',
      'Use your profile link, like https://www.linkedin.com/in/you',
    ),
  ]) {
    testWidgets('“$label” says what is wrong each time', (tester) async {
      final repo = await pump(tester, snapshot: _complete(MentorTier.ig));
      final field = find.widgetWithText(MuTextField, label);
      final says = find.descendant(of: field, matching: find.text(error));
      for (final text in [wrong, stillWrong]) {
        await tester.enterText(field, text);
        await tester.pump();
        expect(says, findsNothing);
        await tester.tap(find.text('Send application'));
        await tester.pumpAndSettle();
        expect(says, findsOneWidget);
      }
      expect(repo.sent, isEmpty);
    });
  }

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

  // Backend 7a3dbf50: /mentor/profile/ refuses applicants, so an
  // application's answers come from GET /mentor/register/?id=.
  testWidgets('an edit loads its answers from the application itself', (
    tester,
  ) async {
    final repo = await pump(
      tester,
      editId: 'a1',
      apps: const [
        MentorApplication(id: 'a1', status: 'PENDING', mentorTier: 'IG_MENTOR'),
      ],
      snapshot: _complete(MentorTier.ig),
    );
    expect(repo.ownRequested, ['a1']);
    expect(repo.profileRequests, 0);
    expect(
      find.text('I want to help students ship their first apps.'),
      findsOneWidget,
    );
  });

  testWidgets("an application the backend doesn't find says so", (
    tester,
  ) async {
    await pump(tester, editId: 'a9');
    expect(find.text('Application not found'), findsOneWidget);
    expect(find.text('Save changes'), findsNothing);
  });

  testWidgets("an application that can't be read offers Retry", (tester) async {
    final repo = await pump(
      tester,
      fromId: 'a1',
      ownError: const ApiException(message: 'Server error.'),
    );
    expect(find.text('Server error.'), findsOneWidget);
    expect(find.text('Send application'), findsNothing);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(repo.ownRequested, ['a1', 'a1']);
  });

  group('a new application', () {
    testWidgets('offers IG and Company Mentor, and says who names Campus', (
      tester,
    ) async {
      await pump(tester);
      expect(find.text(MentorTier.ig.label), findsOneWidget);
      expect(find.text(MentorTier.company.label), findsOneWidget);
      expect(find.text(MentorTier.campus.label), findsNothing);
      expect(
        find.text(
          'Campus Mentors are nominated by their college’s Campus Lead.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('with IG Mentor taken, it starts as Company Mentor', (
      tester,
    ) async {
      await pump(
        tester,
        apps: const [
          MentorApplication(
            id: 'a0',
            status: 'APPROVED',
            mentorTier: 'IG_MENTOR',
          ),
        ],
      );
      expect(_chosenTier(tester), MentorTier.company);
    });

    testWidgets('a Campus tier from the route starts as IG Mentor', (
      tester,
    ) async {
      await pump(tester, tier: MentorTier.campus.value);
      expect(_chosenTier(tester), MentorTier.ig);
    });

    // Opened blank, what an approved mentor types would replace their
    // profile's answers.
    testWidgets("doesn't open blank when the profile can't be read", (
      tester,
    ) async {
      final repo = await pump(
        tester,
        profileError: const ApiException(message: 'Server error.'),
      );
      expect(repo.profileRequests, 1);
      expect(find.text('Server error.'), findsOneWidget);
      expect(find.text('Send application'), findsNothing);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(repo.profileRequests, 2);
    });

    // An approved mentor whose Mentor role isn't verified yet: the profile
    // is refused, and a blank form would overwrite the shared answers.
    testWidgets('with the profile refused, starts from their application', (
      tester,
    ) async {
      final repo = await pump(
        tester,
        profileRefused: true,
        apps: const [
          MentorApplication(
            id: 'a0',
            status: 'APPROVED',
            mentorTier: 'IG_MENTOR',
          ),
        ],
        snapshot: _complete(MentorTier.ig, id: 'a0'),
      );

      expect(repo.ownRequested, ['a0']);
      expect(
        find.textContaining('I build Flutter apps'),
        findsOneWidget,
        reason: 'the shared about',
      );
      expect(find.text('Flutter'), findsWidgets, reason: 'the shared skills');
      expect(
        find.text('I want to help students ship their first apps.'),
        findsNothing,
        reason: "that application's reason is its own",
      );
    });

    testWidgets('with the profile refused and their own unread, offers Retry', (
      tester,
    ) async {
      final repo = await pump(
        tester,
        profileRefused: true,
        apps: const [
          MentorApplication(
            id: 'a0',
            status: 'APPROVED',
            mentorTier: 'IG_MENTOR',
          ),
        ],
        ownError: const ApiException(message: 'Server error.'),
      );

      expect(find.text('Server error.'), findsOneWidget);
      expect(find.text('Send application'), findsNothing);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(repo.ownRequested, ['a0', 'a0']);
    });

    testWidgets('with no application yet, it starts blank', (tester) async {
      final repo = await pump(
        tester,
        profileRefused: true,
        snapshot: _complete(MentorTier.ig),
      );

      expect(repo.ownRequested, isEmpty);
      expect(find.textContaining('I build Flutter apps'), findsNothing);
      expect(find.text('Send application'), findsOneWidget);
    });

    group('from their application, a refused send', () {
      Future<_FakeRepo> refused(WidgetTester tester) async {
        final repo = await pump(
          tester,
          profileRefused: true,
          // An approved Company Mentor applying to be an IG Mentor too.
          apps: const [
            MentorApplication(
              id: 'a0',
              status: 'APPROVED',
              mentorTier: 'COMPANY_MENTOR',
            ),
          ],
          snapshot: _complete(MentorTier.company, id: 'a0'),
          sendError: const ApiException(
            message: 'Tell us a little more.',
            fieldErrors: {
              'reason': ['Tell us a little more.'],
            },
          ),
        );
        await tester.tap(find.text('Web Development'));
        await tester.enterText(
          find.widgetWithText(MuTextField, 'Why you want to mentor'),
          'I want to help students ship apps.',
        );
        return repo;
      }

      Future<void> send(WidgetTester tester) async {
        await tester.tap(find.text('Send application'));
        await tester.pumpAndSettle();
      }

      void keepsTheDraft() {
        expect(
          find.text('I want to help students ship apps.'),
          findsOneWidget,
          reason: 'what was typed',
        );
        expect(
          find.text('Tell us a little more.'),
          findsNWidgets(2),
          reason: 'in the toast, and under the field',
        );
        expect(find.text('Send application'), findsOneWidget);
      }

      testWidgets('keeps what was typed as the start reloads', (tester) async {
        final repo = await refused(tester);
        expect(_chosenTier(tester), MentorTier.ig);
        await send(tester);
        expect(repo.ownRequested, [
          'a0',
          'a0',
        ], reason: 'the send reloaded the applications the start reads');
        keepsTheDraft();
      });

      testWidgets('keeps it while a slow reload is on its way', (tester) async {
        final repo = await refused(tester);
        final hold = repo.ownHold = Completer();
        await tester.tap(find.text('Send application'));
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(repo.ownRequested, ['a0', 'a0'], reason: 'the reload is out');
        keepsTheDraft();

        hold.complete();
        await tester.pumpAndSettle();
        keepsTheDraft();
      });

      testWidgets('keeps it when that reload fails', (tester) async {
        final repo = await refused(tester);
        repo.ownError = const ApiException(message: 'Server error.');
        await send(tester);
        expect(repo.ownRequested, ['a0', 'a0']);
        expect(find.text('Server error.'), findsNothing);
        keepsTheDraft();
      });
    });

    testWidgets("the backend's tier refusal shows under the tiers", (
      tester,
    ) async {
      final repo = await pump(
        tester,
        snapshot: _complete(MentorTier.ig, id: 'other'),
        sendError: const ApiException(
          message: 'Campus Mentor is assigned by your Campus Lead.',
          fieldErrors: {
            'mentor_tier': ['Campus Mentor is assigned by your Campus Lead.'],
          },
        ),
      );
      await tester.tap(find.text('Web Development'));
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Why you want to mentor'),
        'I want to help students ship their first apps.',
      );
      await tester.tap(find.text('Send application'));
      await tester.pumpAndSettle();
      expect(repo.sent, isEmpty);
      expect(
        find.text('Campus Mentor is assigned by your Campus Lead.'),
        findsNWidgets(2),
        reason: 'in the toast, and under the tiers',
      );
    });
  });

  // Backend a5640a43 + f33a9918: a rejected application is sent again with
  // PATCH, and turns PENDING.
  group('apply again', () {
    testWidgets(
      'sends the rejected application back with its tier and organisation',
      (tester) async {
        final repo = await pump(
          tester,
          fromId: 'a1',
          apps: const [
            MentorApplication(
              id: 'a1',
              status: 'REJECTED',
              mentorTier: 'COMPANY_MENTOR',
              rejectionReason: 'Tell us more.',
            ),
          ],
          snapshot: _complete(
            MentorTier.company,
            org: (id: 'acme', name: 'Acme Labs'),
          ),
        );
        expect(repo.ownRequested, ['a1']);
        expect(find.text('Tell us more.'), findsOneWidget);
        await tester.tap(find.text('Send application'));
        await tester.pumpAndSettle();
        expect(repo.sends, [('a1', true)]);
        expect(repo.sent.single.tier, MentorTier.company);
        expect(repo.sent.single.organization?.id, 'acme');
      },
    );

    testWidgets("an approved IG Mentor doesn't block a rejected IG change", (
      tester,
    ) async {
      await pump(
        tester,
        fromId: 'a1',
        apps: const [
          MentorApplication(
            id: 'a0',
            status: 'APPROVED',
            mentorTier: 'IG_MENTOR',
          ),
          MentorApplication(
            id: 'a1',
            status: 'REJECTED',
            mentorTier: 'IG_MENTOR',
          ),
        ],
        snapshot: _complete(MentorTier.ig),
      );
      expect(
        find.text('You already have an IG Mentor application.'),
        findsNothing,
      );
      expect(_chosenTier(tester), MentorTier.ig);
    });

    testWidgets('another IG Mentor application in review does block it', (
      tester,
    ) async {
      await pump(
        tester,
        fromId: 'a1',
        apps: const [
          MentorApplication(
            id: 'a0',
            status: 'PENDING',
            mentorTier: 'IG_MENTOR',
          ),
          MentorApplication(
            id: 'a1',
            status: 'REJECTED',
            mentorTier: 'COMPANY_MENTOR',
          ),
        ],
        snapshot: _complete(
          MentorTier.company,
          org: (id: 'acme', name: 'Acme Labs'),
        ),
      );
      expect(
        find.text('You already have an IG Mentor application.'),
        findsOneWidget,
      );
    });

    // The app can't tell a nomination from an old self-applied Campus
    // application (the backend refuses the latter), so the other tiers stay
    // on offer.
    testWidgets("a Campus Lead's nomination keeps Campus on offer", (
      tester,
    ) async {
      final repo = await pump(
        tester,
        fromId: 'a1',
        apps: const [
          MentorApplication(
            id: 'a1',
            status: 'REJECTED',
            mentorTier: 'CAMPUS_MENTOR',
          ),
        ],
        snapshot: _complete(MentorTier.campus, org: (id: 'cet', name: 'CET')),
      );
      expect(_chosenTier(tester), MentorTier.campus);
      expect(find.text(MentorTier.ig.label), findsOneWidget);
      expect(find.text(MentorTier.company.label), findsOneWidget);
      await tester.tap(find.text('Send application'));
      await tester.pumpAndSettle();
      expect(repo.sends, [('a1', true)]);
      expect(repo.sent.single.tier, MentorTier.campus);
      expect(repo.sent.single.organization?.id, 'cet');
    });

    testWidgets('a rejected Company one sent as IG Mentor drops the company', (
      tester,
    ) async {
      final repo = await pump(
        tester,
        fromId: 'a1',
        apps: const [
          MentorApplication(
            id: 'a1',
            status: 'REJECTED',
            mentorTier: 'COMPANY_MENTOR',
          ),
        ],
        snapshot: _complete(
          MentorTier.company,
          org: (id: 'acme', name: 'Acme Labs'),
        ),
      );
      await tester.tap(find.text(MentorTier.ig.label));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send application'));
      await tester.pumpAndSettle();
      expect(repo.sends, [('a1', true)]);
      expect(repo.sent.single.tier, MentorTier.ig);
      expect(repo.sent.single.organization, isNull);
      expect(
        repo.sent.single.toBody(applicationId: 'a1', resubmit: true)['org'],
        isNull,
      );
    });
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
