import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// Status-bar icons for every screen that doesn't choose its own: dark on
/// light chalk, light on dark chalk. The system keeps the last style it was
/// given, so without this a screen inherits the one before it (the splash's
/// white icons stayed on the light sign-in screen). An `AnnotatedRegion` or
/// `AppBar` further down still wins.
class DefaultStatusBar extends StatelessWidget {
  const DefaultStatusBar({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = context.mu.colors.chalk.computeLuminance() < 0.5;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Status-bar fields only: the Android navigation bar is left as it is.
      value: SystemUiOverlayStyle(
        statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
        // iOS reads the brightness of what's behind the bar instead.
        statusBarBrightness: dark ? Brightness.dark : Brightness.light,
      ),
      child: child,
    );
  }
}
