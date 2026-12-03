import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/features/push_admin/domain/entities/push_admin.dart';
import 'package:mulearn_app/features/push_admin/domain/repositories/push_admin_repository.dart';
import 'package:mulearn_app/features/push_admin/presentation/providers/push_admin_providers.dart';
import 'package:mulearn_app/features/push_admin/presentation/widgets/push_compose_sheet.dart';

/// A repository whose campaign save waits until the test is done.
class _SlowSave implements PushAdminRepository {
  final saved = Completer<PushCampaign>();

  @override
  Future<PushCampaign> createCampaign(PushCampaignInput input) => saved.future;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('while a campaign saves, nothing opens over the composer', (
    tester,
  ) async {
    // PR #222 review: a picker opened during the save was what the success
    // pop closed, leaving the composer open.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [pushAdminRepositoryProvider.overrideWithValue(_SlowSave())],
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showPushComposeSheet(context),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Hackathon');
    await tester.enterText(find.byType(TextField).at(1), 'Closes tonight');

    await tester.tap(find.widgetWithText(MuButton, 'Save draft'));
    await tester.pump();

    final pick = tester.widget<MuButton>(
      find.widgetWithText(MuButton, 'Pick time'),
    );
    expect(pick.onPressed, isNull);
    final selects = tester.widgetList<MuSelectField>(
      find.byType(MuSelectField),
    );
    expect(selects.every((s) => !s.enabled), isTrue);
  });
}
