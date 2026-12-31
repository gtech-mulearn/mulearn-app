import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:mulearn_app/core/utils/calendar_day.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'india_today.g.dart';

/// The day it is in India, for whatever depends on it: what is due today,
/// which days can be logged. Someone who comes back to the app on another day
/// finds everything that watches this up to date. Who has it open at midnight
/// does after a pull (`reloadInWorkspace`): nothing here loads by a timer.
@riverpod
DateTime indiaToday(Ref ref) {
  final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(lifecycle.dispose);
  return indiaDay(ref.watch(clockProvider)());
}
