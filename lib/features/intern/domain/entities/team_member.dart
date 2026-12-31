import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_member.freezed.dart';

/// Someone who works in the intern's team.
@freezed
abstract class TeamMember with _$TeamMember {
  const factory TeamMember({
    required String muid,
    required String name,
    String? photoUrl,

    /// One of the team's Leads.
    @Default(false) bool isLead,
  }) = _TeamMember;
}
