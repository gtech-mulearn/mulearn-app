import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';

part 'short_link_stats.freezed.dart';

/// How many clicks one browser, country, source… brought. [name] is null
/// when the backend didn't know it.
typedef ShortLinkTally = ({String? name, int clicks});

/// Clicks on one local day.
typedef ShortLinkDay = ({DateTime day, int clicks});

/// A short link and who opened it (`get-analytics/<id>/`), counted by
/// source, place, device, platform and browser, most clicks first.
///
/// Only counts and click times: the backend also returns each visitor's IP
/// address, which is personal data and never read into the app.
@freezed
abstract class ShortLinkStats with _$ShortLinkStats {
  const factory ShortLinkStats({
    required ShortLink link,
    required int totalClicks,

    /// When each click happened (UTC), newest first.
    required List<DateTime> clicks,
    required List<ShortLinkTally> sources,
    required List<ShortLinkTally> countries,
    required List<ShortLinkTally> regions,
    required List<ShortLinkTally> cities,
    required List<ShortLinkTally> devices,
    required List<ShortLinkTally> platforms,
    required List<ShortLinkTally> browsers,
  }) = _ShortLinkStats;

  const ShortLinkStats._();

  /// The newest click, if any.
  DateTime? get lastClick => clicks.isEmpty ? null : clicks.first;

  /// Clicks at or after [since].
  int clicksSince(DateTime since) {
    var n = 0;
    for (final c in clicks) {
      if (c.isBefore(since)) break;
      n++;
    }
    return n;
  }

  /// Clicks on each of the [days] local days up to and including [now]'s,
  /// newest first; days without clicks count 0.
  List<ShortLinkDay> clicksByDay(DateTime now, {int days = 7}) {
    final local = now.toLocal();
    final today = DateTime(local.year, local.month, local.day);
    final first = DateTime(today.year, today.month, today.day - (days - 1));
    final counts = <DateTime, int>{};
    for (final c in clicks) {
      final t = c.toLocal();
      final day = DateTime(t.year, t.month, t.day);
      if (day.isBefore(first)) break;
      counts[day] = (counts[day] ?? 0) + 1;
    }
    return [
      for (var i = 0; i < days; i++)
        (
          day: DateTime(today.year, today.month, today.day - i),
          clicks: counts[DateTime(today.year, today.month, today.day - i)] ?? 0,
        ),
    ];
  }
}
