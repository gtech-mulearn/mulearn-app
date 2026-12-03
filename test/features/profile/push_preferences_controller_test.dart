import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/auth/app_auth_controller.dart';
import 'package:mulearn_app/core/notifications/push/push_controller.dart';
import 'package:mulearn_app/core/notifications/push/push_preferences.dart';
import 'package:mulearn_app/core/notifications/push/push_remote_datasource.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';
import 'package:mulearn_app/features/profile/presentation/providers/push_preferences_controller.dart';

import '../../support/fake_secure_storage.dart';

/// PR #220 review: quick successive changes in Settings → Notifications
/// must not undo each other, whatever order the replies come back in.
void main() {
  late _HeldRemote remote;
  late ProviderContainer container;

  /// The Settings screen listening; closing it is leaving Settings.
  late ProviderSubscription<Object?> screen;

  setUp(() async {
    remote = _HeldRemote();
    final tokens = TokenStorage(FakeSecureStorage());
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    container = ProviderContainer(
      overrides: [
        pushRemoteDataSourceProvider.overrideWithValue(remote),
        tokenStorageProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(container.dispose);
    screen = container.listen(pushPreferencesControllerProvider, (_, __) {});
    addTearDown(screen.close);
    await container.read(pushPreferencesControllerProvider.future);
  });

  PushPreferences shown() =>
      container.read(pushPreferencesControllerProvider).value!;

  PushPreferencesController controller() =>
      container.read(pushPreferencesControllerProvider.notifier);

  test('saves go one at a time, each with only its change', () async {
    final first = controller().save(shown().copyWith(pushEnabled: false), {
      'push_enabled': false,
    });
    final second = controller().save(
      shown().copyWith(engagementEnabled: false),
      {'engagement_enabled': false},
    );
    await pumpEventQueue();
    expect(remote.patches, [
      {'push_enabled': false},
    ]);

    remote.replies
        .removeAt(0)
        .complete(const PushPreferences(pushEnabled: false));
    await first;
    await pumpEventQueue();
    // The first reply doesn't replace the second, newer choice.
    expect(shown().engagementEnabled, isFalse);
    expect(remote.patches.last, {'engagement_enabled': false});

    remote.replies
        .removeAt(0)
        .complete(
          const PushPreferences(pushEnabled: false, engagementEnabled: false),
        );
    await second;
    expect(shown().pushEnabled, isFalse);
    expect(shown().engagementEnabled, isFalse);
  });

  test('an earlier failure does not bring back old values', () async {
    final first = controller().save(shown().copyWith(pushEnabled: false), {
      'push_enabled': false,
    });
    final second = controller().save(
      shown().copyWith(engagementEnabled: false),
      {'engagement_enabled': false},
    );
    await pumpEventQueue();
    remote.replies.removeAt(0).completeError(StateError('offline'));
    await expectLater(first, throwsStateError);
    await pumpEventQueue();
    // Still showing the newest choice while it saves.
    expect(shown().engagementEnabled, isFalse);

    // The server's answer to the newest save is the truth: push stayed on.
    remote.replies
        .removeAt(0)
        .complete(const PushPreferences(engagementEnabled: false));
    await second;
    expect(shown().pushEnabled, isTrue);
    expect(shown().engagementEnabled, isFalse);
  });

  test('when the newest save fails, the value before it comes back', () async {
    final save = controller().save(shown().copyWith(pushEnabled: false), {
      'push_enabled': false,
    });
    await pumpEventQueue();
    remote.replies.removeAt(0).completeError(StateError('offline'));
    await expectLater(save, throwsStateError);
    expect(shown().pushEnabled, isTrue);
  });

  test(
    'when every queued save fails, the confirmed value comes back',
    () async {
      // Off, then on again before the first save finishes; both fail. The
      // server still has notifications on, so on is what must show.
      final off = controller().save(shown().copyWith(pushEnabled: false), {
        'push_enabled': false,
      });
      final on = controller().save(shown().copyWith(pushEnabled: true), {
        'push_enabled': true,
      });
      await pumpEventQueue();
      remote.replies.removeAt(0).completeError(StateError('offline'));
      await expectLater(off, throwsStateError);
      await pumpEventQueue();
      remote.replies.removeAt(0).completeError(StateError('offline'));
      await expectLater(on, throwsStateError);
      expect(shown().pushEnabled, isTrue);
    },
  );

  test('leaving Settings does not drop a queued save', () async {
    final first = controller().save(shown().copyWith(pushEnabled: false), {
      'push_enabled': false,
    });
    final second = controller().save(
      shown().copyWith(engagementEnabled: false),
      {'engagement_enabled': false},
    );
    screen.close();
    await pumpEventQueue();
    remote.replies
        .removeAt(0)
        .complete(const PushPreferences(pushEnabled: false));
    await first;
    await pumpEventQueue();
    expect(remote.patches, [
      {'push_enabled': false},
      {'engagement_enabled': false},
    ]);
    remote.replies
        .removeAt(0)
        .complete(
          const PushPreferences(pushEnabled: false, engagementEnabled: false),
        );
    await second;
  });

  test(
    'a save queued before sign-out never goes out for the next account',
    () async {
      // PR #221 review: requests read the stored token when they start, so a
      // queued save sent after someone else signs in would change their
      // settings.
      final first = controller().save(shown().copyWith(pushEnabled: false), {
        'push_enabled': false,
      });
      final second = controller().save(
        shown().copyWith(engagementEnabled: false),
        {'engagement_enabled': false},
      );
      await pumpEventQueue();
      screen.close();
      container.read(appAuthControllerProvider.notifier)
        ..setSignedOut()
        ..setSignedIn();
      remote.replies
          .removeAt(0)
          .complete(const PushPreferences(pushEnabled: false));
      await first;
      await second;
      await pumpEventQueue();

      expect(remote.patches, [
        {'push_enabled': false},
      ]);
    },
  );

  test("the next account's save never waits behind the last one's", () async {
    // PR #221 review: an account change used to leave the queue waiting on
    // the last account's request.
    final mine = controller().save(shown().copyWith(pushEnabled: false), {
      'push_enabled': false,
    });
    await pumpEventQueue();
    container.read(appAuthControllerProvider.notifier)
      ..setSignedOut()
      ..setSignedIn();
    await container.read(pushPreferencesControllerProvider.future);
    final theirs = controller().save(
      shown().copyWith(engagementEnabled: false),
      {'engagement_enabled': false},
    );
    await pumpEventQueue();

    // The last account's request is still out; the new one is sent anyway.
    expect(remote.patches, [
      {'push_enabled': false},
      {'engagement_enabled': false},
    ]);
    remote.replies.removeAt(1).complete(const PushPreferences());
    await theirs;
    remote.replies.removeAt(0).complete(const PushPreferences());
    await mine;
  });

  test('a load from the last account never becomes the fallback', () async {
    // PR #221 review: with Settings open across an account change, the
    // last account's load can finish after the new one's.
    remote.holdLoads = true;
    container
      ..invalidate(pushPreferencesControllerProvider)
      ..read(pushPreferencesControllerProvider);
    await pumpEventQueue();
    container.read(appAuthControllerProvider.notifier)
      ..setSignedOut()
      ..setSignedIn();
    container.read(pushPreferencesControllerProvider);
    await pumpEventQueue();
    expect(remote.loads, hasLength(2));

    remote.loads[1].complete(const PushPreferences(pushEnabled: false));
    await pumpEventQueue();
    remote.loads[0].complete(const PushPreferences());
    await pumpEventQueue();
    expect(shown().pushEnabled, isFalse);

    final save = controller().save(shown().copyWith(engagementEnabled: false), {
      'engagement_enabled': false,
    });
    await pumpEventQueue();
    remote.replies.removeAt(0).completeError(StateError('offline'));
    await expectLater(save, throwsStateError);
    expect(shown().pushEnabled, isFalse);
    expect(shown().engagementEnabled, isTrue);
  });
}

class _HeldRemote implements PushRemoteDataSource {
  final patches = <Map<String, Object?>>[];
  final replies = <Completer<PushPreferences>>[];

  /// Once set, each load waits in [loads] until the test completes it.
  bool holdLoads = false;
  final loads = <Completer<PushPreferences>>[];

  @override
  Future<PushPreferences> fetchPreferences() {
    if (!holdLoads) return Future.value(const PushPreferences());
    final load = Completer<PushPreferences>();
    loads.add(load);
    return load.future;
  }

  @override
  Future<PushPreferences> updatePreferences(Map<String, Object?> patch) {
    patches.add(patch);
    final reply = Completer<PushPreferences>();
    replies.add(reply);
    return reply.future;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
