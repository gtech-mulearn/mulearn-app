import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/auth/presentation/screens/sign_in_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

/// #203: "Send a new code" on the code screen did nothing, because it
/// validated the request form, which is no longer on screen.
void main() {
  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  const requestOtp = 'POST /api/v1/auth/request-otp/';
  const sent = FakeResponse(200, {
    'hasError': false,
    'statusCode': 200,
    'message': {
      'general': ['OTP sent'],
    },
    'response': <String, dynamic>{},
  });

  /// Opens sign-in at 360 dp, asks for a code and lands on the code screen.
  Future<FakeHttpAdapter> openCodeScreen(
    WidgetTester tester, {
    FakeResponse Function(int call)? reply,
  }) async {
    var calls = 0;
    final adapter = FakeHttpAdapter({
      requestOtp: (_) => reply?.call(++calls) ?? sent,
    });
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(
          TokenStorage(FakeSecureStorage()),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const SignInScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Use a code instead'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'learner@example.com');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(find.text('Send a new code'), findsOneWidget);
    expect(adapter.requests, hasLength(1));
    return adapter;
  }

  MuButton resendButton(WidgetTester tester) => tester.widget<MuButton>(
    find.byWidgetPredicate(
      (w) => w is MuButton && w.label.startsWith('Send a new code'),
    ),
  );

  testWidgets('sends one new code, says so, then waits 30 seconds', (
    tester,
  ) async {
    final adapter = await openCodeScreen(tester);
    await tester.enterText(find.byType(EditableText), '12');
    await tester.pump();

    await tester.tap(find.text('Send a new code'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(adapter.requests, hasLength(2));
    expect(adapter.requests.last.data, {'emailOrMuid': 'learner@example.com'});
    expect(find.text('New code sent'), findsOneWidget);
    // The half-typed old code is cleared for the new one.
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      isEmpty,
    );

    // Cooling down: disabled, counting.
    expect(find.text('Send a new code in 30s'), findsOneWidget);
    expect(resendButton(tester).onPressed, isNull);
    await tester.tap(find.text('Send a new code in 30s'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Send a new code in 29s'), findsOneWidget);
    expect(adapter.requests, hasLength(2));

    await tester.pump(const Duration(seconds: 29));
    await tester.pumpAndSettle();
    expect(find.text('Send a new code'), findsOneWidget);
    expect(resendButton(tester).onPressed, isNotNull);
  });

  testWidgets('a failed resend says why under the code and can be retried', (
    tester,
  ) async {
    final adapter = await openCodeScreen(
      tester,
      reply: (call) => call == 1 ? sent : const FakeResponse(-1, null),
    );

    await tester.tap(find.text('Send a new code'));
    await tester.pumpAndSettle();

    expect(adapter.requests, hasLength(2));
    expect(find.text('New code sent'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(MuOtpField),
        matching: find.text(
          'Could not reach the server. Check your connection.',
        ),
      ),
      findsOneWidget,
    );
    // No cooldown after a failure.
    expect(find.text('Send a new code'), findsOneWidget);
    expect(resendButton(tester).onPressed, isNotNull);
    await tester.pump(const Duration(seconds: 10));
  });
}
