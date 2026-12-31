import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/domain/entities/karma_source.dart';

part 'karma_entry.freezed.dart';

/// Something that counted for the intern's karma. A timesheet counts with 0.
@freezed
abstract class KarmaEntry with _$KarmaEntry {
  const factory KarmaEntry({
    required String id,

    /// The task's title, or what was done, in the backend's words.
    required String title,
    required int karma,

    /// Null for one the app doesn't know.
    KarmaSource? source,

    /// The task's. It also tells a task that went to someone else, whose
    /// title the intern doesn't get any more.
    String? hashtag,
    DateTime? at,
  }) = _KarmaEntry;
}
