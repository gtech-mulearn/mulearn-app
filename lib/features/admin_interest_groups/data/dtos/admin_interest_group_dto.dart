import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';

part 'admin_interest_group_dto.freezed.dart';
part 'admin_interest_group_dto.g.dart';

String? _text(Object? value) {
  if (value == null) return null;
  final text = '$value'.trim();
  return text.isEmpty ? null : text;
}

int? _count(Object? value) =>
    value is num ? value.toInt() : int.tryParse('${value ?? ''}');

/// A person in `leads` or `mentors`: `{muid, full_name, …}` once the backend
/// has looked them up, or a bare muID when it couldn't.
String? _personName(Object? person) => person is Map
    ? _text(person['full_name']) ?? _text(person['muid'])
    : _text(person);

/// `leads` and `mentors` are lists of people; anything else (the backend
/// leaves unparseable stored text as it is) reads as nobody.
List<String> _people(Object? value) => [
  if (value is List)
    for (final person in value)
      if (_personName(person) case final name?) name,
];

/// One row of `GET dashboard/ig/` and the `interestGroup` of
/// `GET dashboard/ig/get/<id>/`: both `InterestGroupSerializer`
/// (`api/dashboard/ig/dash_ig_serializer.py` on `dev`). Only `id` and `name`
/// are required, so one odd row can't take down the list.
@freezed
abstract class AdminInterestGroupDto with _$AdminInterestGroupDto {
  const factory AdminInterestGroupDto({
    required String id,
    required String name,
    String? code,
    String? category,
    String? status,
    @JsonKey(fromJson: _count) int? members,
    String? about,
    String? resource,
    String? officeHours,
    @JsonKey(fromJson: _people) @Default(<String>[]) List<String> leads,
    @JsonKey(fromJson: _people) @Default(<String>[]) List<String> mentors,
    String? createdBy,
    String? createdAt,
    String? updatedBy,
    String? updatedAt,
  }) = _AdminInterestGroupDto;

  const AdminInterestGroupDto._();

  factory AdminInterestGroupDto.fromJson(Map<String, dynamic> json) =>
      _$AdminInterestGroupDtoFromJson(json);

  AdminInterestGroup toDomain() {
    final kind = category?.trim().toLowerCase();
    return AdminInterestGroup(
      id: id,
      name: name.trim(),
      code: code?.trim() ?? '',
      category: igCategories.contains(kind) ? kind! : 'others',
      status: IgStatus.parse(status),
      members: members,
      about: _text(about),
      resource: _text(resource),
      officeHours: _text(officeHours),
      leads: leads,
      mentors: mentors,
      createdBy: _text(createdBy),
      createdAt: DateTime.tryParse(createdAt ?? ''),
      updatedBy: _text(updatedBy),
      updatedAt: DateTime.tryParse(updatedAt ?? ''),
    );
  }
}
