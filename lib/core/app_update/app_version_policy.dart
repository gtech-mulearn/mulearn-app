/// A `MAJOR.MINOR.PATCH` version. Anything after the patch (`-dev.84`) is
/// ignored, so a dev build compares by its numbers.
class VersionNumber implements Comparable<VersionNumber> {
  const VersionNumber(this.major, this.minor, this.patch);

  final int major;
  final int minor;
  final int patch;

  static final _pattern = RegExp(r'^\s*(\d+)\.(\d+)\.(\d+)');

  /// `null` when [text] doesn't start with a version.
  static VersionNumber? tryParse(String? text) {
    final m = _pattern.firstMatch(text ?? '');
    if (m == null) return null;
    return VersionNumber(
      int.parse(m.group(1)!),
      int.parse(m.group(2)!),
      int.parse(m.group(3)!),
    );
  }

  @override
  int compareTo(VersionNumber other) {
    if (major != other.major) return major.compareTo(other.major);
    if (minor != other.minor) return minor.compareTo(other.minor);
    return patch.compareTo(other.patch);
  }

  bool operator <(VersionNumber other) => compareTo(other) < 0;

  @override
  String toString() => '$major.$minor.$patch';
}

/// One platform's versions as admins set them (`GET /api/v1/app/version/`,
/// edited on the dashboard's System → Features page). Unset values are null.
class AppVersionPolicy {
  const AppVersionPolicy({this.minVersion, this.latestVersion, this.storeUrl});

  /// Reads the [platform] entry (`android` or `ios`) of the response.
  factory AppVersionPolicy.fromJson(
    Map<String, dynamic> json,
    String platform,
  ) {
    final entry = json[platform];
    if (entry is! Map) return const AppVersionPolicy();
    final url = entry['store_url'];
    return AppVersionPolicy(
      minVersion: VersionNumber.tryParse(entry['min_version'] as String?),
      latestVersion: VersionNumber.tryParse(entry['latest_version'] as String?),
      storeUrl: url is String && url.trim().isNotEmpty ? url.trim() : null,
    );
  }

  /// Below this the app can't be used until it is updated.
  final VersionNumber? minVersion;

  /// Below this the app offers an update.
  final VersionNumber? latestVersion;

  /// Where Update opens (the store listing).
  final String? storeUrl;
}
