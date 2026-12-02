import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/auth/current_user_claims.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/learning_circles/presentation/screens/learning_circle_detail_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

const _id = '463e9e4a-7255-431d-95f9-5bd181a48d12';
const _base = '/api/v1/dashboard/learningcircle';
const _refusal = 'Only circle members can RSVP to this meeting';

/// The circle's next-meeting card offers RSVP only when the server would
/// take it (LearningCircleRSVPAPI: members, before the start), and says why
/// when it doesn't.
void main() {
  late FakeHttpAdapter adapter;

  Future<void> pump(
    WidgetTester tester, {
    required String myMuid,
    bool started = false,
    bool refuse = false,
  }) async {
    final list = loadFixture('dev/meeting_list_page1');
    final response = Map<String, dynamic>.of(
      list['response'] as Map<String, dynamic>,
    );
    final meeting = Map<String, dynamic>.of(
      (response['data'] as List<dynamic>).first as Map<String, dynamic>,
    )..addAll({'is_rsvp': false, 'is_started': started, 'is_ended': false});
    response['data'] = [meeting];
    adapter = FakeHttpAdapter({
      'GET $_base/info/$_id/': (_) =>
          FakeResponse(200, loadFixture('dev/circle_detail')),
      'GET $_base/members/$_id/': (_) =>
          FakeResponse(200, loadFixture('dev/circle_members')),
      'GET $_base/meeting/list/$_id/': (_) =>
          FakeResponse(200, {...list, 'response': response}),
      'POST $_base/meeting/rsvp/${meeting['id']}/': (_) =>
          FakeResponse(refuse ? 400 : 200, {
            'hasError': refuse,
            'statusCode': refuse ? 400 : 200,
            'message': {
              'general': [if (refuse) _refusal],
            },
            'response': <String, dynamic>{},
          }),
    });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
        currentUserMuidProvider.overrideWith((_) async => myMuid),
      ],
    );
    addTearDown(container.dispose);
    tester.view.physicalSize = const Size(1080, 12000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const LearningCircleDetailScreen(circleId: _id),
        ),
      ),
    );
    await settle(tester);
  }

  Finder rsvp() => find.widgetWithText(MuButton, "I'll be there");

  testWidgets('a member can RSVP, and a refusal is shown', (tester) async {
    await pump(tester, myMuid: 'qastudentone@mulearn', refuse: true);

    await tester.tap(rsvp());
    await settle(tester);

    expect(find.text(_refusal), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a visitor is told to join instead', (tester) async {
    await pump(tester, myMuid: 'someone-else@mulearn');

    expect(rsvp(), findsNothing);
    expect(find.text('Join the circle to RSVP.'), findsOneWidget);
  });

  testWidgets('once it has started there is no RSVP', (tester) async {
    await pump(tester, myMuid: 'qastudentone@mulearn', started: true);

    expect(find.text('Live now'), findsWidgets);
    expect(rsvp(), findsNothing);
    expect(find.text('Open it to join with the meeting code.'), findsOneWidget);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
