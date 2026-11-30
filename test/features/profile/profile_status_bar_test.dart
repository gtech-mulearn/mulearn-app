import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/dio_provider.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:mulearn_app/features/profile/presentation/widgets/profile_header.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import '../../support/fixtures.dart';

/// Faults seen on a simulator (2026-11-30): the name ran under the clock, and
/// a theme change left the pinned Karma | Achievements band in the old colour.
void main() {
  final theme = ValueNotifier<ThemeData>(MuThemeData.light());

  Future<void> pump(WidgetTester tester, {double height = 2532}) async {
    theme.value = MuThemeData.light();
    final adapter = FakeHttpAdapter({
      'GET /api/v1/dashboard/user/info/': (_) =>
          FakeResponse(200, loadFixture('dev/user_info')),
      'GET /api/v1/dashboard/profile/user-profile/': (_) =>
          FakeResponse(200, loadFixture('dev/user_profile')),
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
    tester.view.physicalSize = Size(1170, height);
    tester.view.padding = const FakeViewPadding(top: 141); // 47 logical
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: ValueListenableBuilder(
          valueListenable: theme,
          builder: (_, data, _) =>
              MaterialApp(theme: data, home: const ProfileScreen()),
        ),
      ),
    );
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  double backdrop(WidgetTester tester) => tester
      .widget<AnimatedOpacity>(find.byKey(const Key('profile-status-backdrop')))
      .opacity;

  testWidgets('the backdrop comes in before the name reaches the clock', (
    tester,
  ) async {
    await pump(tester);
    expect(backdrop(tester), 0);
    final nameTop = tester.getTopLeft(find.byType(PosterName)).dy;

    tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position
        .jumpTo(nameTop - 47 + 12);
    await tester.pump(const Duration(milliseconds: 300));

    expect(backdrop(tester), 1);
  });

  testWidgets('switching to dark repaints the Karma | Achievements band', (
    tester,
  ) async {
    // Tall enough to build the band below the header and sheet.
    await pump(tester, height: 6000);
    Color band() => tester
        .widget<ColoredBox>(
          find
              .ancestor(
                of: find.text('Achievements'),
                matching: find.byType(ColoredBox),
              )
              .first,
        )
        .color;
    final light = band();

    theme.value = MuThemeData.dark();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final dark = tester.element(find.byType(PosterName)).mu.colors.chalk;
    expect(dark, isNot(light));
    expect(band(), dark);
  });
}
