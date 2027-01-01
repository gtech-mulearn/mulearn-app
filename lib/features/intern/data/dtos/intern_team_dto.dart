import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/intern/data/dtos/intern_json.dart';
import 'package:mulearn_app/features/intern/domain/entities/intern_team.dart';

part 'intern_team_dto.freezed.dart';
part 'intern_team_dto.g.dart';

/// `{id, name, code}`, as every intern endpoint sends a team.
@freezed
abstract class InternTeamDto with _$InternTeamDto {
  const factory InternTeamDto({
    required String id,
    @JsonKey(fromJson: textOrNull) String? name,
    @JsonKey(fromJson: textOrNull) String? code,
  }) = _InternTeamDto;

  const InternTeamDto._();

  factory InternTeamDto.fromJson(Map<String, dynamic> json) =>
      _$InternTeamDtoFromJson(json);

  InternTeam toDomain() => InternTeam(
    id: id,
    name: name ?? code ?? 'Unnamed team',
    code: code ?? '',
  );
}
