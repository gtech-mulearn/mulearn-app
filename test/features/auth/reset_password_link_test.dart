import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/auth/presentation/screens/reset_password_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';

/// The reset email carries a button linking to `/reset-password?token=…`
/// (templates/mails/forgot_password.html), so what people can paste is that
/// link. A bare code works too.
void main() {
  // Made up, and plainly so: only the fake server below ever sees it.
  const code = 'example-reset-code';

  Future<List<String>> verify(WidgetTester tester, String pasted) async {
    final adapter = FakeHttpAdapter({
      'POST /api/v1/dashboard/user/reset-password/verify-token/$code/': (_) =>
          const FakeResponse(200, {
            'hasError': false,
            'statusCode': 200,
            'message': {'general': <String>[]},
            'response': <String, dynamic>{'muid': 'a@mulearn'},
          }),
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
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const ResetPasswordScreen(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining('copy the link'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), pasted);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final paths = [for (final r in adapter.requests) r.uri.path];
    await tester.pump(const Duration(seconds: 10));
    await tester.pump(const Duration(seconds: 1));
    return paths;
  }

  for (final (name, pasted) in [
    ('the whole link', 'https://mulearn.org/reset-password?token=$code'),
    (
      'a link with more in it',
      ' https://app.mulearn.org/reset-password?utm=x&token=$code \n',
    ),
    ('just the code', '  $code '),
  ]) {
    testWidgets('pasting $name verifies the code', (tester) async {
      final paths = await verify(tester, pasted);

      expect(paths, [
        '/api/v1/dashboard/user/reset-password/verify-token/$code/',
      ]);
    });
  }
}
