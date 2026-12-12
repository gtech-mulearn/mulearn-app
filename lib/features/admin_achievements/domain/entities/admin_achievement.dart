import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_achievement.freezed.dart';

/// An achievement in the catalogue, as admins award it. Names are unique.
@freezed
abstract class AdminAchievement with _$AdminAchievement {
  const factory AdminAchievement({
    required String id,
    required String name,
    @Default('') String description,

    /// "Badge", "Certificate"…
    @Default('') String type,
    @Default(<String>[]) List<String> tags,

    /// Whether the member can claim a verifiable credential for it.
    @Default(false) bool hasVc,
  }) = _AdminAchievement;
}
