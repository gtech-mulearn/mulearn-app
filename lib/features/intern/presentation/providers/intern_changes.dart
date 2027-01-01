import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_changes.g.dart';

/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened, also if it
/// opens only later.
@Riverpod(keepAlive: true)
class InternChanges extends _$InternChanges {
  /// What a page has shown loaded since the last one.
  final _loaded = <Object>{};

  @override
  int build() => 0;

  /// One more. Whatever it changes is being loaded again by now.
  void add() {
    _loaded.clear();
    state++;
  }

  /// A page shows what [provider] has loaded.
  void markLoaded(Object provider) => _loaded.add(provider);

  /// Whether [provider] can still hold what was there before a change.
  bool canBeOutdated(Object provider) =>
      state > 0 && !_loaded.contains(provider);
}
