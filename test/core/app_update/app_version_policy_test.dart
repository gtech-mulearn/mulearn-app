import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/app_update/app_version_policy.dart';

void main() {
  test('versions compare by number, ignoring a dev suffix', () {
    final dev = VersionNumber.tryParse('1.3.0-dev.84')!;
    expect(dev.compareTo(VersionNumber.tryParse('1.3.0')!), 0);
    expect(
      VersionNumber.tryParse('1.2.9')! < VersionNumber.tryParse('1.3.0')!,
      isTrue,
    );
    expect(
      VersionNumber.tryParse('1.10.0')! < VersionNumber.tryParse('1.9.0')!,
      isFalse,
    );
    expect(
      VersionNumber.tryParse('2.0.0')! < VersionNumber.tryParse('1.99.99')!,
      isFalse,
    );
  });

  test('anything that is not a version reads as unset', () {
    expect(VersionNumber.tryParse(''), isNull);
    expect(VersionNumber.tryParse(null), isNull);
    expect(VersionNumber.tryParse('latest'), isNull);
    expect(VersionNumber.tryParse('1.3'), isNull);
  });

  test("a platform's settings are read from its own entry", () {
    final json = {
      'android': {
        'min_version': '1.2.0',
        'latest_version': '1.3.0',
        'store_url': '',
      },
      'ios': {
        'min_version': '',
        'latest_version': '1.3.0',
        'store_url': 'https://apps.apple.com/app/id1',
      },
    };
    final android = AppVersionPolicy.fromJson(json, 'android');
    expect(android.minVersion.toString(), '1.2.0');
    expect(android.storeUrl, isNull);
    final ios = AppVersionPolicy.fromJson(json, 'ios');
    expect(ios.minVersion, isNull);
    expect(ios.storeUrl, 'https://apps.apple.com/app/id1');
    expect(AppVersionPolicy.fromJson(const {}, 'ios').latestVersion, isNull);
  });
}
