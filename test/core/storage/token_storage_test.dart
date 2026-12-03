import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/storage/secure_storage_provider.dart';

import '../../support/fake_secure_storage.dart';

/// Deleting the refresh token waits for [gate], so a test can act between
/// a clear's two deletes.
class _GatedStorage extends FakeSecureStorage {
  Completer<void>? gate;

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (key == TokenKeys.refreshToken) await gate?.future;
    return super.delete(key: key);
  }
}

void main() {
  test('a refreshed token never lands in the middle of a clear', () async {
    // PR #221 review: clear() deletes the access token, then the refresh
    // token; a refresh checking in between saw the old refresh token and
    // wrote its access token back, reopening the session on restart.
    final storage = _GatedStorage();
    final tokens = TokenStorage(storage);
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');
    storage.gate = Completer<void>();

    final clearing = tokens.clear();
    await pumpEventQueue();
    final saved = tokens.saveRefreshedAccessToken('a2', refreshToken: 'r');
    await pumpEventQueue();
    storage.gate!.complete();
    await clearing;

    expect(await saved, isFalse);
    expect(storage.values, isEmpty);
  });

  test('a refreshed token for the stored session is saved', () async {
    final storage = FakeSecureStorage();
    final tokens = TokenStorage(storage);
    await tokens.saveTokens(accessToken: 'a', refreshToken: 'r');

    expect(
      await tokens.saveRefreshedAccessToken('a2', refreshToken: 'r'),
      isTrue,
    );
    expect(await tokens.readAccessToken(), 'a2');
    expect(await tokens.readRefreshToken(), 'r');
  });
}
