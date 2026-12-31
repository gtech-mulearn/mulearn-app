import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/team_member.dart';

part 'team_member_dto.freezed.dart';
part 'team_member_dto.g.dart';

/// A row of `GET intern/team/members/` (`InternTeamMembersAPI`).
@freezed
abstract class TeamMemberDto with _$TeamMemberDto {
  const factory TeamMemberDto({
    required String muid,
    @JsonKey(fromJson: textOrNull) String? fullName,
    @JsonKey(fromJson: textOrNull) String? profilePic,
    @JsonKey(fromJson: isTrue) @Default(false) bool isLead,
  }) = _TeamMemberDto;

  const TeamMemberDto._();

  factory TeamMemberDto.fromJson(Map<String, dynamic> json) =>
      _$TeamMemberDtoFromJson(json);

  TeamMember toDomain() => TeamMember(
    muid: muid,
    name: fullName ?? muid,
    photoUrl: profilePic,
    isLead: isLead,
  );
}
