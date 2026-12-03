import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'secure_storage_provider.g.dart';

/// Secure key/value store — tokens only (rules.md §1). Never put tokens in
/// SharedPreferences.
///
/// Android uses the package's default cipher storage (AES-GCM keys wrapped by
/// RSA-OAEP in the Android Keystore); the old Jetpack `EncryptedSharedPreferences`
/// option was deprecated and then removed upstream (flutter_secure_storage 11).
///
/// `usesDataProtectionKeychain: false` on macOS: the default (`true`) uses the
/// newer per-app "Data Protection Keychain", which requires a
/// `keychain-access-groups` entitlement tied to a real Apple Developer Team
/// signing identity — regardless of App Sandbox state. This project has no
/// real Team configured for local "Sign to Run Locally" builds, so writes
/// failed with `PlatformException(..., -34018 errSecMissingEntitlement, ...)`
/// even after disabling the sandbox (confirmed by reproducing the exact
/// failure live). Falling back to the legacy keychain avoids that entitlement
/// requirement entirely.
@Riverpod(keepAlive: true)
FlutterSecureStorage secureStorage(Ref ref) => const FlutterSecureStorage(
  iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  mOptions: MacOsOptions(usesDataProtectionKeychain: false),
);

/// Well-known secure-storage keys. Centralized so a rename touches one place.
abstract final class TokenKeys {
  const TokenKeys._();

  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
}

/// Thin wrapper over [FlutterSecureStorage] for the JWT access/refresh pair.
///
/// This is the ONE place tokens are read/written. The auth interceptor and
/// repository talk to this rather than [FlutterSecureStorage] directly.
class TokenStorage {
  TokenStorage(this._storage);

  final FlutterSecureStorage _storage;

  /// Writes and clears run one at a time, so a check-then-write (a refresh
  /// landing as sign-out clears) can never interleave with a clear.
  Future<void> _last = Future<void>.value();

  Future<T> _serial<T>(Future<T> Function() op) {
    final run = _last.then((_) => op());
    _last = run.then<void>((_) {}, onError: (Object _) {});
    return run;
  }

  Future<String?> readAccessToken() =>
      _storage.read(key: TokenKeys.accessToken);

  Future<String?> readRefreshToken() =>
      _storage.read(key: TokenKeys.refreshToken);

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) => _serial(() async {
    await _storage.write(key: TokenKeys.accessToken, value: accessToken);
    await _storage.write(key: TokenKeys.refreshToken, value: refreshToken);
  });

  /// Persist only a rotated access token (refresh token unchanged).
  Future<void> saveAccessToken(String accessToken) => _serial(
    () => _storage.write(key: TokenKeys.accessToken, value: accessToken),
  );

  /// Stores a refreshed access token only while the session it was
  /// refreshed for ([refreshToken]) is still the stored one. Checked and
  /// written as one step, so a sign-out's clear (or another sign-in) always
  /// wins. Returns whether it was stored.
  Future<bool> saveRefreshedAccessToken(
    String accessToken, {
    required String refreshToken,
  }) => _serial(() async {
    final stored = await _storage.read(key: TokenKeys.refreshToken);
    if (stored != refreshToken) return false;
    await _storage.write(key: TokenKeys.accessToken, value: accessToken);
    return true;
  });

  Future<bool> hasSession() async =>
      (await readAccessToken())?.isNotEmpty ?? false;

  /// Clears the session only while [refreshToken] is still the stored
  /// one (none stored counts as `null`), checked and cleared as one step:
  /// a refusal for an earlier session never signs out a newer one.
  /// Returns whether it cleared.
  Future<bool> clearIfRefreshToken(String? refreshToken) => _serial(() async {
    final stored = await _storage.read(key: TokenKeys.refreshToken);
    if ((stored ?? '') != (refreshToken ?? '')) return false;
    await _storage.delete(key: TokenKeys.accessToken);
    await _storage.delete(key: TokenKeys.refreshToken);
    return true;
  });

  Future<void> clear() => _serial(() async {
    await _storage.delete(key: TokenKeys.accessToken);
    await _storage.delete(key: TokenKeys.refreshToken);
  });
}

@Riverpod(keepAlive: true)
TokenStorage tokenStorage(Ref ref) =>
    TokenStorage(ref.watch(secureStorageProvider));
