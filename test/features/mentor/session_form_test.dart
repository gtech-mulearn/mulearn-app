import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/mentor/domain/entities/session_enums.dart';
import 'package:mulearn_app/features/mentor/presentation/screens/mentor_session_detail_screen.dart';
import 'package:mulearn_app/features/mentor/presentation/widgets/no_scope_card.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fixtures.dart';
import 'mentor_test_support.dart';

const _create = '$mentorBase/session/create/';
const _sessionId = '282426eb-7650-45da-bbf1-905fe1835115';

/// Plan 4, Task 3 (M2): creating and editing a session.
void main() {
  late FakeHttpAdapter adapter;

  setUp(() {
    adapter = mentorAdapter();
    adapter.routes['POST $_create'] = (_) => FakeResponse(
      200,
      okEnvelope({
        'id': 'new-session',
      }, message: 'Session created successfully.'),
    );
    adapter.routes['GET $mentorBase/session/list/new-session/'] = (_) =>
        FakeResponse(
          200,
          okEnvelope(
            recordedSession({'id': 'new-session', 'title': 'Career clinic'}),
          ),
        );
    adapter.routes['GET $mentorBase/session/participant/list/new-session/'] =
        (_) => FakeResponse(200, pagedEnvelope(const []));
  });

  Map<String, dynamic> bodyOf(String method, String path) {
    final r = adapter.requests.lastWhere(
      (RequestOptions r) => r.method == method && r.uri.path == path,
    );
    return (r.data is String ? jsonDecode(r.data as String) : r.data)
        as Map<String, dynamic>;
  }

  testWidgets(
    'a new session posts its scope, mode and UTC times, then opens it',
    (tester) async {
      final router = await pumpMentor(tester, adapter, '/mentor/sessions');
      // push() completes only when the route pops; don't wait on it.
      unawaited(router.push('/mentor/sessions/new'));
      await settleMentor(tester);

      await tester.enterText(
        find.widgetWithText(MuTextField, 'Title'),
        'Career clinic',
      );
      await tester.enterText(
        find.widgetWithText(MuTextField, 'Meeting link'),
        'https://meet.example/c',
      );
      await tester.tap(find.text('Create session'));
      await settleMentor(tester);

      final body = bodyOf('POST', _create);
      expect(body['session_type'], 'IG_SESSION');
      expect(body['entity_id'], '4ff0a5e5-d1ef-44dd-ac13-9a2f9e7717e3');
      expect(body['title'], 'Career clinic');
      expect(body['mode'], 'ONLINE');
      expect(body['venue'], '');
      expect(body['meeting_link'], 'https://meet.example/c');
      expect(DateTime.parse(body['starts_at'] as String).isUtc, isTrue);
      await tester.pump(
        const Duration(milliseconds: 600),
      ); // the form's route finishes leaving
      expect(find.byType(MentorSessionDetailScreen), findsOneWidget);
      expect(find.text('Career clinic'), findsOneWidget);
      expect(
        find.text('New session'),
        findsNothing,
        reason: 'the form was replaced, not stacked',
      );
      await tester.pump(const Duration(seconds: 4)); // let the toast go
    },
  );

  testWidgets('a copied meeting link can be pasted in one tap', (tester) async {
    final copied = captureClipboard(tester)..add('https://meet.example/pasted');
    await pumpMentor(tester, adapter, '/mentor/sessions/new');

    await tester.tap(find.byTooltip('Paste link'));
    await settleMentor(tester);
    expect(find.text('https://meet.example/pasted'), findsOneWidget);
    expect(copied, hasLength(1));
  });

  testWidgets('a venue typed after switching to In person is the one sent', (
    tester,
  ) async {
    final router = await pumpMentor(tester, adapter, '/mentor/sessions');
    unawaited(router.push('/mentor/sessions/new'));
    await settleMentor(tester);

    await tester.enterText(
      find.widgetWithText(MuTextField, 'Title'),
      'Career clinic',
    );
    // The link field leaves and the venue field takes its place.
    final inPerson = find.descendant(
      of: find.byType(MuSegmented<SessionMode>),
      matching: find.text('In person'),
    );
    await tester.ensureVisible(inPerson);
    await tester.tap(inPerson);
    await settleMentor(tester);
    await tester.enterText(find.widgetWithText(MuTextField, 'Venue'), 'Room 1');
    await tester.tap(find.text('Create session'));
    await settleMentor(tester);

    final body = bodyOf('POST', _create);
    expect(body['mode'], 'OFFLINE');
    expect(body['venue'], 'Room 1');
    expect(body['meeting_link'], '');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(seconds: 4)); // let the toast go
  });

  testWidgets('a date field opens its picker from the keyboard', (
    tester,
  ) async {
    final strategy = FocusManager.instance.highlightStrategy;
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    addTearDown(() => FocusManager.instance.highlightStrategy = strategy);
    await pumpMentor(tester, adapter, '/mentor/sessions/new');

    Focus.of(tester.element(find.text('Starts'))).requestFocus();
    await settleMentor(tester); // the ring follows a frame after the focus
    expect(
      tester.widget<MuFieldChrome>(
        find.widgetWithText(MuFieldChrome, 'Starts'),
      ),
      isA<MuFieldChrome>().having((f) => f.focused, 'focused', isTrue),
      reason: 'ringed like a focused field',
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await settleMentor(tester);

    expect(find.text('Select date'), findsOneWidget);
  });

  testWidgets("the backend's field error shows under its field", (
    tester,
  ) async {
    // Recorded on dev: {general: [], meeting_link: [...]}.
    adapter.routes['POST $_create'] = (_) =>
        FakeResponse(400, loadFixture('dev/mentor_session_create_bad_mode'));
    await pumpMentor(tester, adapter, '/mentor/sessions/new');

    await tester.enterText(
      find.widgetWithText(MuTextField, 'Title'),
      'Career clinic',
    );
    await tester.enterText(
      find.widgetWithText(MuTextField, 'Meeting link'),
      'https://meet.example/x',
    );
    await tester.tap(find.text('Create session'));
    await settleMentor(tester);

    expect(
      find.text('Meeting link must not be provided for an offline session.'),
      findsOneWidget,
    );
  });

  // Final review, Important 3: errors keyed to fields the form doesn't show
  // (recurrence_*, non_field_errors, …) were set aside and never rendered.
  testWidgets("a backend error for a field the form doesn't show is still shown", (
    tester,
  ) async {
    adapter.routes['POST $_create'] = (_) => const FakeResponse(400, {
      'hasError': true,
      'statusCode': 400,
      'message': {
        'general': <String>[],
        'recurrence_interval': [
          'recurrence_interval must be a positive integer when is_recurring is true.',
        ],
      },
      'response': <String, dynamic>{},
    });
    await pumpMentor(tester, adapter, '/mentor/sessions/new');

    await tester.enterText(
      find.widgetWithText(MuTextField, 'Title'),
      'Career clinic',
    );
    await tester.tap(find.text('Create session'));
    await settleMentor(tester);

    expect(
      find.text(
        'recurrence_interval must be a positive integer when is_recurring is true.',
      ),
      findsOneWidget,
    );
  });

  testWidgets(
    'a shown and a hidden field error both reach the mentor, once each',
    (tester) async {
      adapter.routes['POST $_create'] = (_) => const FakeResponse(400, {
        'hasError': true,
        'statusCode': 400,
        'message': {
          'general': <String>[],
          'title': [
            'A session with this exact title and start time already exists.',
          ],
          'non_field_errors': [
            'You do not have an active mentor grant for this scope.',
          ],
        },
        'response': <String, dynamic>{},
      });
      await pumpMentor(tester, adapter, '/mentor/sessions/new');

      await tester.enterText(
        find.widgetWithText(MuTextField, 'Title'),
        'Career clinic',
      );
      await tester.tap(find.text('Create session'));
      await settleMentor(tester);

      expect(
        find.text(
          'A session with this exact title and start time already exists.',
        ),
        findsOneWidget,
      );
      expect(
        find.text('You do not have an active mentor grant for this scope.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('a missing title is refused before any request', (tester) async {
    await pumpMentor(tester, adapter, '/mentor/sessions/new');

    await tester.tap(find.text('Create session'));
    await settleMentor(tester);

    expect(find.text('Title is required.'), findsOneWidget);
    expect(
      adapter.requests.where((RequestOptions r) => r.method == 'POST'),
      isEmpty,
    );
  });

  testWidgets('a mentor with nowhere to create is told why', (tester) async {
    adapter.routes['GET $mentorBase/overview/'] = (_) =>
        FakeResponse(200, okEnvelope({'scopes': <Object>[]}));
    await pumpMentor(tester, adapter, '/mentor/sessions/new');

    expect(find.byType(NoScopeCard), findsOneWidget);
    expect(
      tester
          .widget<MuButton>(find.widgetWithText(MuButton, 'Create session'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('a global mentor picks one of their interest groups', (
    tester,
  ) async {
    adapter.routes['GET $mentorBase/overview/'] = (_) => FakeResponse(
      200,
      okEnvelope({
        'scopes': [
          {
            'scope_type': 'MENTOR',
            'scope_id': '',
            'scope_name': 'Global',
            'metrics': <String, dynamic>{},
          },
        ],
      }),
    );
    await pumpMentor(tester, adapter, '/mentor/sessions/new');

    expect(
      find.text('Web Development'),
      findsOneWidget,
      reason: 'the IG from tasks/ig-dropdown is the target',
    );
    await tester.enterText(find.widgetWithText(MuTextField, 'Title'), 'AMA');
    await tester.enterText(
      find.widgetWithText(MuTextField, 'Meeting link'),
      'https://meet.example/a',
    );
    await tester.tap(find.text('Create session'));
    await settleMentor(tester);

    expect(
      bodyOf('POST', _create)['entity_id'],
      '4ff0a5e5-d1ef-44dd-ac13-9a2f9e7717e3',
    );
    expect(bodyOf('POST', _create)['session_type'], 'IG_SESSION');
    await tester.pump(const Duration(seconds: 4)); // let the toast go
  });

  testWidgets('editing prefills the session and patches only editable fields', (
    tester,
  ) async {
    adapter.routes['PATCH $mentorBase/session/update/$_sessionId/'] = (_) =>
        FakeResponse(
          200,
          okEnvelope(<String, dynamic>{}, message: 'Session updated'),
        );
    await pumpMentor(tester, adapter, '/mentor/sessions/$_sessionId/edit');

    expect(
      find.text('Office hours: debugging your first Flutter app'),
      findsOneWidget,
    );
    await tester.enterText(
      find.widgetWithText(MuTextField, 'Title'),
      'Office hours (moved)',
    );
    await tester.tap(find.text('Save changes'));
    await settleMentor(tester);

    final body = bodyOf('PATCH', '$mentorBase/session/update/$_sessionId/');
    expect(body['title'], 'Office hours (moved)');
    expect(body.containsKey('session_type'), isFalse);
    expect(body.containsKey('is_recurring'), isFalse);
    await tester.pump(const Duration(seconds: 4)); // let the toast go
  });

  testWidgets('the hub opens New session only when there is a scope', (
    tester,
  ) async {
    adapter.routes['GET $mentorBase/overview/'] = (_) =>
        FakeResponse(200, okEnvelope({'scopes': <Object>[]}));
    await pumpMentor(tester, adapter, '/mentor');

    expect(
      tester
          .widget<MuButton>(find.widgetWithText(MuButton, 'New session'))
          .onPressed,
      isNull,
    );
  });
}
