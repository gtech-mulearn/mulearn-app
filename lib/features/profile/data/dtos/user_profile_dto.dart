import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/profile/data/dtos/interest_group_dto.dart';
import 'package:mulearn_app/features/profile/data/dtos/karma_distribution_entry_dto.dart';
import 'package:mulearn_app/features/profile/data/dtos/role_verification_dto.dart';
import 'package:mulearn_app/features/profile/domain/entities/user_profile.dart';

part 'user_profile_dto.freezed.dart';
part 'user_profile_dto.g.dart';

/// Raw API shape of the `response` payload from
/// `GET /api/v1/dashboard/profile/user-profile/`.
///
/// Field types confirmed directly against a real response (rules.md §3/§9) —
/// `roles`/`interest_groups`/`role_verification` are arrays
/// (`interest_groups` is an array of objects), and `karma`/`rank` are
/// numeric, not the nullable `String` guesses this project originally
/// shipped with (which crashed parsing for any account with an actual role
/// assigned). `karma`/`rank`/`percentile` are typed `num` — the reference
/// dashboard's own schema coerces these defensively (`z.coerce.number()`),
/// suggesting the backend isn't always strictly consistent about int vs
/// double. `karma_distribution` is an object, see [_karmaSources].
@freezed
abstract class UserProfileDto with _$UserProfileDto {
  // Field names are auto-mapped to snake_case (see build.yaml).
  const factory UserProfileDto({
    required String id,
    required String fullName,
    required String muid,
    required String joined,
    String? gender,
    String? level,
    String? profilePic,
    String? coverPic,
    String? collegeCode,
    String? collegeId,
    String? companyId,
    String? companyName,
    String? orgDistrictId,
    bool? isPublic,
    num? karma,
    num? rank,
    num? percentile,
    @Default([]) List<String> roles,
    @Default([]) List<RoleVerificationDto> roleVerification,
    bool? leadEnablerVerified,
    @Default([]) List<InterestGroupDto> interestGroups,
    @Default([]) List<KarmaDistributionEntryDto> karmaDistribution,
  }) = _UserProfileDto;

  const UserProfileDto._();

  factory UserProfileDto.fromJson(Map<String, dynamic> json) =>
      _$UserProfileDtoFromJson({
        ...json,
        'karma_distribution': _karmaSources(json['karma_distribution']),
      });

  /// The backend sends the karma in groups: per event, per interest group,
  /// of interns' tasks, and the rest per kind of task. One list out of them.
  /// Its `level` group stays out: that is all of the same karma again, per
  /// level of the task.
  static List<Map<String, dynamic>> _karmaSources(Object? groups) {
    if (groups is! Map<String, dynamic>) return const [];
    List<Map<String, dynamic>> named(String group, String name) => [
      if (groups[group] case final List<dynamic> entries)
        for (final entry in entries.whereType<Map<String, dynamic>>())
          if ((entry[name], entry['karma']) case (
            final String source,
            final num karma,
          ))
            {'source': source, 'karma': karma},
    ];
    return [
      ...named('events', 'event_title'),
      ...named('ig', 'ig_name'),
      if (groups['intern'] case {'karma': final num karma})
        // Not "Internship": anyone can do a task that an intern made.
        {'source': 'Intern tasks', 'karma': karma},
      ...named('general', 'category'),
    ];
  }

  /// Maps to the domain entity. This mapper is the single place a backend
  /// field rename must be handled (rules.md §2) — the UI never sees this DTO.
  UserProfile toDomain() => UserProfile(
    id: id,
    fullName: fullName,
    muid: muid,
    joined: joined,
    gender: gender,
    karma: karma?.toInt() ?? 0,
    isPublic: isPublic ?? false,
    level: level,
    profilePicUrl: profilePic,
    coverPicUrl: coverPic,
    // Until the backend's college_* stops meaning "the company" for
    // mentors, an id with no code isn't a campus: keep it out.
    collegeCode: collegeCode,
    collegeId: (collegeCode ?? '').isEmpty ? null : collegeId,
    companyId: companyId,
    companyName: companyName,
    orgDistrictId: orgDistrictId,
    rank: rank?.toInt(),
    percentile: percentile?.toDouble(),
    roles: roles,
    roleVerification: roleVerification.map((r) => r.toDomain()).toList(),
    leadEnablerVerified: leadEnablerVerified,
    interestGroups: interestGroups
        .where((g) => g.selected ?? true)
        .map((g) => g.toDomain())
        .toList(),
    karmaDistribution: karmaDistribution.map((k) => k.toDomain()).toList(),
  );
}
