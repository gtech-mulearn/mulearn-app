import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement.freezed.dart';

/// An achievement definition (the template, not a user's earned instance) —
/// pure-Dart domain entity (rules.md §2).
@freezed
abstract class Achievement with _$Achievement {
  const factory Achievement({
    required String id,
    required String achievementName,
    String? description,
    String? icon,
    String? iconUrl,
    String? levelId,
    @Default([]) List<String> tags,
    String? templateId,
  }) = _Achievement;

  const Achievement._();

  /// Whether this achievement is backed by a QSeverse credential template.
  bool get hasVcTemplate => (templateId ?? '').trim().isNotEmpty;

  /// Best available artwork URL/path from the API payload.
  String? get rawIconPath {
    final primary = iconUrl?.trim() ?? '';
    if (primary.isNotEmpty) return primary;
    final fallback = icon?.trim() ?? '';
    return fallback.isEmpty ? null : fallback;
  }
}
