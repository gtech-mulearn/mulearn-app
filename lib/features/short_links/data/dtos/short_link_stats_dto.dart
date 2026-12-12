import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link_stats.dart';

part 'short_link_stats_dto.freezed.dart';
part 'short_link_stats_dto.g.dart';

String? _text(String? v) => (v ?? '').trim().isEmpty ? null : v!.trim();

/// `{name: clicks}` most clicks first (then by name), each name passed
/// through [nameOf]. The backend counts clicks it couldn't place under
/// `None`, which JSON turns into the key "null"; those, and blank names,
/// read as unknown (null) and sort last among equals.
List<ShortLinkTally> _tallies(
  Map<String, int> counts, {
  String Function(String name)? nameOf,
}) {
  final merged = <String?, int>{};
  for (final MapEntry(:key, :value) in counts.entries) {
    final raw = key.trim();
    final name = raw.isEmpty || raw == 'null' ? null : (nameOf ?? _same)(raw);
    merged[name] = (merged[name] ?? 0) + value;
  }
  return [
    for (final MapEntry(:key, :value) in merged.entries)
      if (value > 0) (name: key, clicks: value),
  ]..sort((a, b) {
    final byClicks = b.clicks.compareTo(a.clicks);
    if (byClicks != 0) return byClicks;
    if (a.name == null) return b.name == null ? 0 : 1;
    if (b.name == null) return -1;
    return a.name!.compareTo(b.name!);
  });
}

String _same(String name) => name;

/// A referrer as the site it came from: "https://l.instagram.com/?u=…"
/// counts as "l.instagram.com", so one site's pages add up to one row (and
/// a long address doesn't have to fit a phone). Anything that isn't a web
/// address stays as it is.
String _site(String referrer) {
  final uri = Uri.tryParse(referrer);
  if (uri == null || !uri.hasScheme || uri.host.isEmpty) return referrer;
  final host = uri.host.toLowerCase();
  return host.startsWith('www.') ? host.substring(4) : host;
}

/// `url-shortener/get-analytics/<id>/` (`UrlAnalyticsAPI`). Two of its
/// fields are left unread on purpose:
/// - `ip_address`: every visitor's IP address with its clicks. Personal
///   data, and no use on a phone; it never enters the app's models.
/// - `created_on`: with clicks it is the date of one arbitrary click (the
///   lowest id), not the link's creation date, so it can't be shown as one.
@freezed
abstract class ShortLinkStatsDto with _$ShortLinkStatsDto {
  const factory ShortLinkStatsDto({
    @Default(0) int totalClicks,
    @Default(<String, int>{}) Map<String, int> browsers,
    @Default(<String, int>{}) Map<String, int> platforms,
    @Default(<String, int>{}) Map<String, int> devices,
    @Default(<String, int>{}) Map<String, int> sources,
    @Default(<String, int>{}) Map<String, int> countries,
    @Default(<String, int>{}) Map<String, int> region,
    @Default(<String, int>{}) Map<String, int> city,

    /// `{all_time: [[ISO time, 1], …]}`: one pair per click.
    @Default(<String, dynamic>{}) Map<String, dynamic> timeBasedData,
    @Default('') String longUrl,
    @Default('') String shortUrl,
    @Default('') String title,
    String? createdBy,
    String? updatedBy,
  }) = _ShortLinkStatsDto;

  const ShortLinkStatsDto._();

  factory ShortLinkStatsDto.fromJson(Map<String, dynamic> json) =>
      _$ShortLinkStatsDtoFromJson(json);

  /// The stats of link [id] (the response doesn't repeat it).
  ShortLinkStats toDomain(String id) {
    final pairs = timeBasedData['all_time'];
    final clicks = <DateTime>[
      if (pairs is List)
        for (final pair in pairs)
          if (pair is List && pair.isNotEmpty && pair.first is String)
            if (DateTime.tryParse(pair.first as String) case final t?)
              t.toUtc(),
    ]..sort((a, b) => b.compareTo(a));
    return ShortLinkStats(
      link: ShortLink(
        id: id,
        title: title.trim(),
        code: shortUrl.trim(),
        longUrl: longUrl.trim(),
        createdBy: _text(createdBy),
        updatedBy: _text(updatedBy),
      ),
      totalClicks: totalClicks,
      clicks: clicks,
      sources: _tallies(sources, nameOf: _site),
      countries: _tallies(countries),
      regions: _tallies(region),
      cities: _tallies(city),
      devices: _tallies(devices),
      platforms: _tallies(platforms),
      browsers: _tallies(browsers),
    );
  }
}
