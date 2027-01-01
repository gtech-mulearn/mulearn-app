import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/india_today.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  /// Sends the app to the background and back.
  void comeBack() {
    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(binding.handleAppLifecycleStateChanged);
  }

  test(
    'is India’s day, and follows when the app comes back on another',
    () async {
      // 23:50 in India.
      var now = DateTime.utc(2026, 12, 30, 18, 20);
      final container = ProviderContainer(
        overrides: [clockProvider.overrideWithValue(() => now)],
      );
      addTearDown(container.dispose);
      final days = <DateTime>[];
      container.listen(
        indiaTodayProvider,
        (_, day) => days.add(day),
        fireImmediately: true,
      );
      expect(days, [DateTime(2026, 12, 30)]);

      // Back on the same day: nobody is told.
      comeBack();
      await container.pump();
      expect(days, [DateTime(2026, 12, 30)]);

      now = now.add(const Duration(minutes: 10));
      expect(container.read(indiaTodayProvider), DateTime(2026, 12, 30));
      comeBack();
      await container.pump();
      expect(days, [DateTime(2026, 12, 30), DateTime(2026, 12, 31)]);
    },
  );
}
