import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/config/flavor_config.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/auth/data/datasources/google_native_signin_datasource.dart';
import 'package:mulearn_app/features/auth/presentation/providers/auth_controller.dart';
import 'package:mulearn_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:mulearn_app/features/auth/presentation/widgets/social_marks.dart';

import '../../support/fake_secure_storage.dart';

/// "Continue with Google" showed the Chrome icon and "Continue with Apple"
/// an outline of an apple: each now carries its brand's own mark.
void main() {
  setUpAll(() => FlavorConfig.initialize(Flavor.dev));

  Finder button(String label) =>
      find.byWidgetPredicate((w) => w is MuButton && w.label == label);

  testWidgets('the Google and Apple buttons carry their brand marks', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          googleNativeSignInDataSourceProvider.overrideWithValue(
            GoogleNativeSignInDataSource(platform: TargetPlatform.iOS),
          ),
          tokenStorageProvider.overrideWithValue(
            TokenStorage(FakeSecureStorage()),
          ),
        ],
        child: MaterialApp(
          theme: MuThemeData.light(),
          home: const SignInScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final google = button('Continue with Google');
    final apple = button('Continue with Apple');
    // The old glyphs stay passed (never drawn) so release builds keep them
    // in the icon font and it matches the 1.4.0+11 release for patches.
    expect(tester.widget<MuButton>(google).icon, LucideIcons.chrome);
    expect(tester.widget<MuButton>(apple).icon, LucideIcons.apple);
    expect(
      find.descendant(of: google, matching: find.byType(GoogleMark)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: apple, matching: find.byType(AppleMark)),
      findsOneWidget,
    );
    // Drawn as pictures, not icon-font glyphs.
    expect(
      find.descendant(of: google, matching: find.byType(SvgPicture)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: google, matching: find.byType(Icon)),
      findsNothing,
    );
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  for (final (name, theme) in [
    ('light', MuThemeData.light()),
    ('dark', MuThemeData.dark()),
  ]) {
    testWidgets('the Apple mark is drawn in the button text colour ($name)', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            // An ambient icon colour unlike the button's, so the test sees
            // the button's own colour reach the mark.
            body: IconTheme(
              data: const IconThemeData(color: Color(0xFFFF00FF)),
              child: MuButton(
                label: 'Continue with Apple',
                leading: const AppleMark(),
                variant: MuButtonVariant.outline,
                onPressed: () {},
              ),
            ),
          ),
        ),
      );
      final ink = tester.element(find.byType(AppleMark)).mu.colors.ink;
      final picture = tester.widget<SvgPicture>(
        find.descendant(
          of: find.byType(AppleMark),
          matching: find.byType(SvgPicture),
        ),
      );
      expect(picture.colorFilter, ColorFilter.mode(ink, BlendMode.srcIn));
    });
  }
}
