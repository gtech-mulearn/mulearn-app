import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'intern_changes.g.dart';

/// How often the intern has logged, sent, submitted or taken back something,
/// or tried to: the backend can have done it before its answer got lost. For
/// a page that shows what this changes, wherever it happened, also if it
/// opens only later.
@Riverpod(keepAlive: true)
class InternChanges extends _$InternChanges {
  @override
  int build() => 0;

  /// One more. Whatever it changes is being loaded again by now.
  void add() => state++;
}
