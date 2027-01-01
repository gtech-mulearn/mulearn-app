import 'dart:async';
import 'dart:collection';

import 'package:flutter_riverpod/misc.dart' show KeepAliveLink;
import 'package:mulearn_app/core/auth/app_auth_controller.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recent_results.g.dart';

/// How long a kept result counts as fresh.
const recentResultsTtl = Duration(minutes: 2);

/// The last few search results kept in memory, so backspacing to an
/// earlier query or switching back to a tab shows them at once instead of
/// asking the server again. Only the newest [max] are kept; older ones are
/// released (and disposed once nothing shows them).
class RecentResults {
  /// Keeps up to [max] results.
  RecentResults({this.max = 12});

  /// How many results stay in memory.
  final int max;

  final _links = Queue<KeepAliveLink>();

  void _add(KeepAliveLink link) {
    _links.addLast(link);
    while (_links.length > max) {
      _links.removeFirst().close();
    }
  }

  void _remove(KeepAliveLink link) => _links.remove(link);

  void _releaseAll() {
    while (_links.isNotEmpty) {
      _links.removeFirst().close();
    }
  }
}

/// The app-wide [RecentResults]. Signing in or out empties it, so nothing
/// kept for one account shows up for the next.
@Riverpod(keepAlive: true)
RecentResults recentResults(Ref ref) {
  final recent = RecentResults();
  ref.listen(appAuthControllerProvider, (before, now) {
    // Null while the app still finds out, at launch, who is signed in.
    final was = before?.value;
    if (was != null && was != now.value) recent._releaseAll();
  });
  return recent;
}

/// Keeps a search provider's result in memory for a while; see [RecentResults].
extension KeepRecentResults on Ref {
  /// Call first in a query-keyed provider's build. A kept result that was
  /// off screen for longer than [ttl] refetches when a screen shows it
  /// again. Coming straight back, from a detail page say, keeps it as it
  /// was, with every page already loaded, however long it was on screen.
  void keepRecent({Duration ttl = recentResultsTtl}) {
    final link = keepAlive();
    final recent = read(recentResultsProvider).._add(link);
    final now = read(clockProvider);
    var left = now();
    onDispose(() => recent._remove(link));
    onCancel(() => left = now());
    onResume(() {
      if (now().difference(left) <= ttl) return;
      // Not from inside the life-cycle: Riverpod forbids using the ref there
      // (an assert in debug builds, so the reload only ran in release ones).
      scheduleMicrotask(() {
        if (mounted) invalidateSelf();
      });
    });
  }
}
