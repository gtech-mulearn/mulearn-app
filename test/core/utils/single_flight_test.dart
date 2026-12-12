import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/utils/single_flight.dart';

void main() {
  test('calls while a request is on its way share it', () async {
    final flight = SingleFlight();
    final done = Completer<void>();
    var started = 0;
    Future<void> request() {
      started++;
      return done.future;
    }

    final first = flight.run(request);
    final second = flight.run(request);
    expect(started, 1);
    expect(identical(first, second), isTrue);

    done.complete();
    await first;
    await flight.run(() async => started++);
    expect(started, 2);
  });

  test(
    'a request left behind by a reset does not free the newer one',
    () async {
      final flight = SingleFlight();
      final old = Completer<void>();
      final fresh = Completer<void>();
      var started = 0;

      final left = flight.run(() {
        started++;
        return old.future;
      });
      flight.reset();
      final newer = flight.run(() {
        started++;
        return fresh.future;
      });
      expect(started, 2);

      old.complete();
      await left;
      expect(identical(flight.run(() async => started++), newer), isTrue);
      expect(started, 2);

      fresh.complete();
      await newer;
    },
  );
}
