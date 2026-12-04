import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/app_update/app_update_controller.dart';
import 'package:mulearn_app/core/app_update/play_updates.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/fake_secure_storage.dart';
import 'app_update_test_support.dart';

/// #229: block below the minimum version, offer an update below the latest
/// (or when Google Play has one), and say nothing when unsure.
void main() {
  late FakeSecureStorage storage;
  late List<Uri> opened;

  setUp(() {
    storage = FakeSecureStorage();
    opened = [];
  });

  Future<(ProviderContainer, AppUpdateState)> start({
    required FakeResponse Function() reply,
    FakePlay? play,
    String installed = '1.3.0',
    String platform = 'android',
  }) async {
    final c = ProviderContainer(
      overrides: updateOverrides(
        adapter: FakeHttpAdapter({versionPath: (_) => reply()}),
        play: play ?? FakePlay(),
        storage: storage,
        opened: opened,
        installed: installed,
        platform: platform,
      ),
    );
    addTearDown(c.dispose);
    return (c, await c.read(appUpdateControllerProvider.future));
  }

  AppUpdateController controller(ProviderContainer c) =>
      c.read(appUpdateControllerProvider.notifier);

  test(
    'below the minimum, the app is blocked and Update opens the store',
    () async {
      final (c, s) = await start(
        platform: 'ios',
        reply: () => versions(
          ios: {
            'min_version': '1.4.0',
            'latest_version': '1.4.0',
            'store_url': 'https://apps.apple.com/app/id1',
          },
        ),
      );
      expect(s.required, isTrue);

      await controller(c).startUpdate();
      expect(opened, [Uri.parse('https://apps.apple.com/app/id1')]);
    },
  );

  test('below the minimum, Google Play updates in place when it can', () async {
    final play = FakePlay(
      const PlayUpdate(
        versionCode: 8,
        flexibleAllowed: true,
        immediateAllowed: true,
      ),
    );
    final (c, s) = await start(
      play: play,
      reply: () => versions(android: {'min_version': '1.4.0'}),
    );
    expect(s.required, isTrue);

    await controller(c).startUpdate();
    expect(play.immediateCalls, 1);
    expect(opened, isEmpty);
  });

  test(
    'on Android without a store link, Update opens the Play listing',
    () async {
      final (c, _) = await start(
        reply: () => versions(android: {'min_version': '1.4.0'}),
      );
      await controller(c).startUpdate();
      expect(
        opened.single.toString(),
        'https://play.google.com/store/apps/details?id=org.mulearn.app',
      );
    },
  );

  test('below the latest version, an update is offered', () async {
    final (_, s) = await start(
      platform: 'ios',
      reply: () => versions(
        ios: {
          'latest_version': '1.3.1',
          'store_url': 'https://apps.apple.com/app/id1',
        },
      ),
    );
    expect(s.required, isFalse);
    expect(s.available, isTrue);
  });

  test('a dismissed update stays hidden until the next one', () async {
    var latest = '1.3.1';
    final (c, _) = await start(
      platform: 'ios',
      reply: () => versions(
        ios: {
          'latest_version': latest,
          'store_url': 'https://apps.apple.com/app/id1',
        },
      ),
    );
    await controller(c).dismiss();
    expect(c.read(appUpdateControllerProvider).value!.available, isFalse);

    // Next launch, same version: still hidden.
    final (_, again) = await start(
      platform: 'ios',
      reply: () => versions(
        ios: {
          'latest_version': latest,
          'store_url': 'https://apps.apple.com/app/id1',
        },
      ),
    );
    expect(again.available, isFalse);

    // A newer one: shown again.
    latest = '1.3.2';
    final (_, next) = await start(
      platform: 'ios',
      reply: () => versions(
        ios: {
          'latest_version': latest,
          'store_url': 'https://apps.apple.com/app/id1',
        },
      ),
    );
    expect(next.available, isTrue);
  });

  test(
    "Play's update downloads in the background, then Restart installs it",
    () async {
      final play = FakePlay(
        const PlayUpdate(
          versionCode: 8,
          flexibleAllowed: true,
          immediateAllowed: true,
        ),
      );
      final (c, s) = await start(play: play, reply: versions);
      expect(s.available, isTrue);

      await controller(c).startUpdate();
      expect(play.flexibleCalls, 1);
      expect(c.read(appUpdateControllerProvider).value!.readyToInstall, isTrue);

      await controller(c).install();
      expect(play.completeCalls, 1);
      expect(opened, isEmpty);
    },
  );

  test('an update Play already downloaded only needs a restart', () async {
    final (_, s) = await start(
      play: FakePlay(
        const PlayUpdate(
          versionCode: 8,
          flexibleAllowed: true,
          immediateAllowed: true,
          downloaded: true,
        ),
      ),
      reply: versions,
    );
    expect(s.readyToInstall, isTrue);
  });

  test('with no way to update, no update is offered', () async {
    // PR #234 review: an iOS latest version without a store link offered
    // an Update button that did nothing.
    final (_, s) = await start(
      platform: 'ios',
      reply: () => versions(ios: {'latest_version': '1.4.0'}),
    );
    expect(s.available, isFalse);
  });

  test('a store link without a scheme is not a way to update', () async {
    // PR #234 review: `apps.apple.com/app/id1` parses as a relative path,
    // which blocked the app behind a button that could not open the store.
    final (_, s) = await start(
      platform: 'ios',
      reply: () => versions(
        ios: {
          'min_version': '2.0.0',
          'latest_version': '2.0.0',
          'store_url': 'apps.apple.com/app/id1',
        },
      ),
    );
    expect(s.required, isFalse);
    expect(s.available, isFalse);
  });

  test(
    'on Android, a broken store link falls back to the Play listing',
    () async {
      final (c, s) = await start(
        reply: () => versions(
          android: {'min_version': '1.4.0', 'store_url': 'not a link'},
        ),
      );
      expect(s.required, isTrue);
      await controller(c).startUpdate();
      expect(
        opened.single.toString(),
        'https://play.google.com/store/apps/details?id=org.mulearn.app',
      );
    },
  );

  test('with no way to update, a minimum never blocks the app', () async {
    // PR #230 review: an iOS minimum without a store link blocked the app
    // behind a button that did nothing.
    final (_, s) = await start(
      platform: 'ios',
      reply: () => versions(ios: {'min_version': '2.0.0'}),
    );
    expect(s.required, isFalse);
  });

  test(
    'a raised minimum applies even while an update waits to install',
    () async {
      // PR #230 review: checks stopped once a download was ready.
      var reply = versions();
      final play = FakePlay(
        const PlayUpdate(
          versionCode: 8,
          flexibleAllowed: true,
          immediateAllowed: true,
        ),
      );
      final (c, _) = await start(play: play, reply: () => reply);
      await controller(c).startUpdate();
      expect(c.read(appUpdateControllerProvider).value!.readyToInstall, isTrue);

      reply = versions(android: {'min_version': '2.0.0'});
      await controller(c).recheck();
      expect(c.read(appUpdateControllerProvider).value!.required, isTrue);
    },
  );

  test("an older check's late answer never replaces a newer one", () async {
    // PR #230 review: overlapping checks published out of order.
    var reply = versions();
    final play = FakePlay();
    final (c, _) = await start(play: play, reply: () => reply);

    play.holdCheck = Completer<void>();
    final older = controller(c).recheck();
    await pumpEventQueue();
    final held = play.holdCheck!;
    play.holdCheck = null;
    reply = versions(android: {'min_version': '2.0.0'});
    await controller(c).recheck();
    expect(c.read(appUpdateControllerProvider).value!.required, isTrue);

    held.complete();
    await older;
    expect(c.read(appUpdateControllerProvider).value!.required, isTrue);
  });

  test(
    'a download that fails after a dismissal keeps the bar hidden',
    () async {
      // PR #230 review: the failure restored the bar and opened the store.
      final play = FakePlay(
        const PlayUpdate(
          versionCode: 8,
          flexibleAllowed: true,
          immediateAllowed: true,
        ),
      )..holdDownload = Completer<bool>();
      final (c, _) = await start(play: play, reply: versions);
      final update = controller(c).startUpdate();
      await pumpEventQueue();
      await controller(c).dismiss();
      play.holdDownload!.complete(false);
      await update;

      final s = c.read(appUpdateControllerProvider).value!;
      expect(s.available || s.readyToInstall || s.downloading, isFalse);
      expect(opened, isEmpty);
    },
  );

  test('a download Play already finished survives a failed check', () async {
    // PR #230 review: Restart vanished when the next Play check failed.
    final play = FakePlay(
      const PlayUpdate(
        versionCode: 8,
        flexibleAllowed: true,
        immediateAllowed: true,
        downloaded: true,
      ),
    );
    final (c, s) = await start(play: play, reply: versions);
    expect(s.readyToInstall, isTrue);

    play.failCheck = true;
    await controller(c).recheck();
    expect(c.read(appUpdateControllerProvider).value!.readyToInstall, isTrue);
  });

  test(
    'an interrupted full-screen update is resumed, not sent to the store',
    () async {
      // PR #230 review: with no minimum set, Update opened the store.
      final play = FakePlay(
        const PlayUpdate(
          versionCode: 8,
          flexibleAllowed: false,
          immediateAllowed: true,
          interrupted: true,
        ),
      );
      final (c, _) = await start(play: play, reply: versions);
      await controller(c).startUpdate();
      expect(play.immediateCalls, 1);
      expect(opened, isEmpty);
    },
  );

  test('up to date, or no answer from the server: nothing is shown', () async {
    final (_, current) = await start(
      reply: () => versions(
        android: {'min_version': '1.2.0', 'latest_version': '1.3.0'},
      ),
    );
    expect(current.required || current.available, isFalse);

    final (_, offline) = await start(reply: () => const FakeResponse(-1, null));
    expect(offline.required || offline.available, isFalse);
  });
}
