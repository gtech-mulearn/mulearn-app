import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/profile_screen.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// Seen on a phone (2026-12-02): the profile photo sat inside a pale ring,
/// inset from the circle, instead of filling it.
void main() {
  testWidgets('the profile photo fills its circle, with no ring around it', (
    tester,
  ) async {
    final profile = loadFixture('dev/user_profile');
    profile['response'] = {
      ...profile['response'] as Map<String, dynamic>,
      // Not loaded in tests; only where the photo sits matters.
      'profile_pic': 'https://example.com/photo.png',
    };
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture('dev/user_info')),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, profile),
      'GET /api/v1/dashboard/profile/': (_) =>
          FakeResponse(200, loadFixture('dev/editable_profile')),
      'GET /api/v1/dashboard/profile/ig-edit/': (_) => const FakeResponse(200, {
        'hasError': false,
        'statusCode': 200,
        'message': {'general': <String>[]},
        'response': <Object>[],
      }),
    });
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        dioProvider.overrideWithValue(fakeDio(adapter)),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    tester.view.physicalSize = const Size(1170, 2532);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const ProfileScreen(),
        ),
      ),
    );
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    final image = find.byWidgetPredicate(
      (w) =>
          w is CachedNetworkImage &&
          w.imageUrl == 'https://example.com/photo.png',
    );
    expect(image, findsOneWidget);
    // The photo is as big as the 116 dp circle that holds it.
    expect(tester.getSize(image), const Size(116, 116));
    // Nothing draws a border around it.
    final borders = tester
        .widgetList<Container>(
          find.ancestor(of: image, matching: find.byType(Container)),
        )
        .map((c) => c.decoration)
        .whereType<BoxDecoration>()
        .where((d) => d.border != null);
    expect(borders, isEmpty);
  });
}
