import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/auth/app_auth_controller.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/recent_results.dart';

class _Auth extends AppAuthController {
  _Auth(this.signedInAtLaunch);

  final Future<bool> signedInAtLaunch;

  @override
  Future<bool> build() => signedInAtLaunch;
}

void main() {
  late DateTime now;
  late Completer<bool> signedInAtLaunch;
  late ProviderContainer container;
  late Map<String, int> builds;

  // A query-keyed result, as the search and paged-list providers keep them.
  final result = FutureProvider.autoDispose.family<String, String>((
    ref,
    query,
  ) async {
    ref.keepRecent();
    builds[query] = (builds[query] ?? 0) + 1;
    return query;
  });

  ProviderContainer containerWith({RecentResults? recent}) {
    final c = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        appAuthControllerProvider.overrideWith(
          () => _Auth(signedInAtLaunch.future),
        ),
        if (recent != null) recentResultsProvider.overrideWithValue(recent),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  setUp(() {
    now = DateTime(2026, 12, 22, 10);
    signedInAtLaunch = Completer();
    builds = {};
    container = containerWith();
  });

  /// Shows [query]'s result until the returned subscription is closed.
  Future<ProviderSubscription<AsyncValue<String>>> show(String query) async {
    final sub = container.listen(result(query), (_, __) {});
    await container.read(result(query).future);
    return sub;
  }

  test('back on screen within the ttl, however old, it is kept', () async {
    final sub = await show('ana');
    now = now.add(const Duration(minutes: 30));
    sub.close();

    now = now.add(const Duration(minutes: 1));
    await show('ana');
    await container.pump();
    await container.read(result('ana').future);

    expect(builds['ana'], 1, reason: 'a detail page and back is not a reload');
  });

  test('off screen longer than the ttl, it loads again', () async {
    (await show('ana')).close();

    now = now.add(recentResultsTtl + const Duration(seconds: 1));
    await show('ana');
    await container.pump();
    await container.read(result('ana').future);

    expect(builds['ana'], 2);
  });

  test('only the newest few are kept once off screen', () async {
    container = containerWith(recent: RecentResults(max: 1));

    (await show('ana')).close();
    (await show('anas')).close();
    await container.pump();

    expect(container.read(result('ana').exists), isFalse);
    expect(container.read(result('anas').exists), isTrue);
  });

  group('another account', () {
    Future<AppAuthController> launched({required bool signedIn}) async {
      signedInAtLaunch.complete(signedIn);
      await container.read(appAuthControllerProvider.future);
      return container.read(appAuthControllerProvider.notifier);
    }

    test('never gets what was kept for the one that signed out', () async {
      final auth = await launched(signedIn: true);
      final screen = await show('ana');
      (await show('anas')).close();

      auth.setSignedOut();
      await container.pump();
      expect(container.read(result('anas').exists), isFalse);
      expect(
        container.read(result('ana').exists),
        isTrue,
        reason: 'its screen is still closing',
      );

      screen.close();
      await container.pump();
      expect(container.read(result('ana').exists), isFalse);
    });

    test('nor what was loaded while nobody was signed in', () async {
      final auth = await launched(signedIn: false);
      (await show('ana')).close();

      auth.setSignedIn();
      await container.pump();
      expect(container.read(result('ana').exists), isFalse);
    });

    test('finding out at launch who is signed in lets go of nothing', () async {
      (await show('ana')).close();

      await launched(signedIn: true);
      await container.pump();
      expect(container.read(result('ana').exists), isTrue);
    });
  });
}
