import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/session/reload_in_workspace.dart';
import 'package:mulearn_app/core/session/session_providers.dart';

void main() {
  late Map<String, int> loads;

  setUp(() => loads = {'roles': 0, 'verified': 0});

  /// A page that keeps the account's roles loaded, like the gate does.
  Future<WidgetRef> pump(WidgetTester tester) async {
    late WidgetRef page;
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          currentUserProvider.overrideWith((ref) async {
            loads['roles'] = loads['roles']! + 1;
            return null;
          }),
          myProfilePayloadProvider.overrideWith((ref) async {
            loads['verified'] = loads['verified']! + 1;
            return const {};
          }),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            page = ref;
            ref
              ..watch(currentUserProvider)
              ..watch(myProfilePayloadProvider);
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pump();
    expect(loads, {'roles': 1, 'verified': 1});
    return page;
  }

  ApiException refusal(ApiErrorKind kind) =>
      ApiException(message: 'No.', kind: kind);

  testWidgets('waits for what it reloads', (tester) async {
    final page = await pump(tester);
    final reply = Completer<void>();
    var done = false;
    unawaited(
      reloadInWorkspace(page, () => reply.future).then((_) => done = true),
    );
    await tester.pump();
    expect(done, isFalse);
    reply.complete();
    await tester.pump();
    expect(done, isTrue);
    expect(loads, {'roles': 1, 'verified': 1});
  });

  testWidgets('a role that is gone: the account is loaded again', (
    tester,
  ) async {
    final page = await pump(tester);
    final error = refusal(ApiErrorKind.forbidden);
    await expectLater(
      reloadInWorkspace(page, () async => throw error),
      throwsA(same(error)),
    );
    await tester.pump();
    expect(loads, {'roles': 2, 'verified': 2});
  });

  for (final other
      in ApiErrorKind.values.toSet()..remove(ApiErrorKind.forbidden)) {
    testWidgets('not when it fails because of “${other.name}”', (tester) async {
      final page = await pump(tester);
      await expectLater(
        reloadInWorkspace(page, () async => throw refusal(other)),
        throwsA(isA<ApiException>()),
      );
      await tester.pump();
      expect(loads, {'roles': 1, 'verified': 1});
    });
  }

  testWidgets('a page that closed meanwhile only gets the error', (
    tester,
  ) async {
    final page = await pump(tester);
    final reply = Completer<void>();
    final reloading = reloadInWorkspace(page, () => reply.future);
    await tester.pumpWidget(const SizedBox());
    reply.completeError(refusal(ApiErrorKind.forbidden));
    await expectLater(reloading, throwsA(isA<ApiException>()));
  });
}
