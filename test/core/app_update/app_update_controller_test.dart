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
      reply: () => versions(ios: {'latest_version': '1.3.1'}),
    );
    expect(s.required, isFalse);
    expect(s.available, isTrue);
  });

  test('a dismissed update stays hidden until the next one', () async {
    var latest = '1.3.1';
    final (c, _) = await start(
      platform: 'ios',
      reply: () => versions(ios: {'latest_version': latest}),
    );
    await controller(c).dismiss();
    expect(c.read(appUpdateControllerProvider).value!.available, isFalse);

    // Next launch, same version: still hidden.
    final (_, again) = await start(
      platform: 'ios',
      reply: () => versions(ios: {'latest_version': latest}),
    );
    expect(again.available, isFalse);

    // A newer one: shown again.
    latest = '1.3.2';
    final (_, next) = await start(
      platform: 'ios',
      reply: () => versions(ios: {'latest_version': latest}),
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
