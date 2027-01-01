import 'package:freezed_annotation/freezed_annotation.dart';

part 'pending_karma.freezed.dart';

/// A task of the intern that the Lead verified and an Appraiser still has to
/// look at: its karma isn't decided yet.
@freezed
abstract class PendingKarma with _$PendingKarma {
  const factory PendingKarma({
    required String taskId,
    required String title,

    /// About what it brings if the Appraiser agrees with the Lead.
    int? karma,
    DateTime? submittedAt,
  }) = _PendingKarma;
}
