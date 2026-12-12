import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';

part 'admin_organisation_dtos.freezed.dart';
part 'admin_organisation_dtos.g.dart';

String? _text(String? v) {
  final t = v?.trim() ?? '';
  return t.isEmpty ? null : t;
}

/// One row of `organisation/institutes/<type>/` (`InstitutionSerializer`).
/// The place fields are names; `user_count` and `total_karma` are the
/// backend's cached totals (verified members).
@freezed
abstract class AdminOrgRowDto with _$AdminOrgRowDto {
  const factory AdminOrgRowDto({
    required String id,
    @Default('') String title,
    @Default('') String code,
    String? affiliation,
    String? district,
    String? state,
    int? userCount,
    int? totalKarma,
  }) = _AdminOrgRowDto;

  const AdminOrgRowDto._();

  factory AdminOrgRowDto.fromJson(Map<String, dynamic> json) =>
      _$AdminOrgRowDtoFromJson(json);

  AdminOrgRow toDomain(AdminOrgType type) => AdminOrgRow(
    id: id,
    title: title.trim(),
    code: code.trim(),
    type: type,
    members: userCount ?? 0,
    karma: totalKarma ?? 0,
    affiliation: _text(affiliation),
    district: _text(district),
    state: _text(state),
  );
}

/// One item of `organisation/institutes/info/<code>/`
/// (`InstitutionDetailsAPI`, a `.values()` row).
@freezed
abstract class AdminOrganisationDto with _$AdminOrganisationDto {
  const factory AdminOrganisationDto({
    required String id,
    @Default('') String title,
    @Default('') String code,
    String? affiliationUuid,
    String? affiliationName,
    String? districtUuid,
    String? districtName,
    String? zoneName,
    String? stateName,
    String? countryName,
    int? karma,
    int? userCount,
  }) = _AdminOrganisationDto;

  const AdminOrganisationDto._();

  factory AdminOrganisationDto.fromJson(Map<String, dynamic> json) =>
      _$AdminOrganisationDtoFromJson(json);

  AdminOrganisation toDomain() => AdminOrganisation(
    id: id,
    title: title.trim(),
    code: code.trim(),
    members: userCount ?? 0,
    karma: karma ?? 0,
    affiliationId: _text(affiliationUuid),
    affiliationName: _text(affiliationName),
    districtId: _text(districtUuid),
    districtName: _text(districtName),
    zoneName: _text(zoneName),
    stateName: _text(stateName),
    countryName: _text(countryName),
  );
}

/// One item of `organisation/affiliation/list/` (`{id, title}`).
@freezed
abstract class AffiliationDto with _$AffiliationDto {
  const factory AffiliationDto({
    required String id,
    @Default('') String title,
  }) = _AffiliationDto;

  const AffiliationDto._();

  factory AffiliationDto.fromJson(Map<String, dynamic> json) =>
      _$AffiliationDtoFromJson(json);

  OrgChoice toDomain() => (id: id, label: title.trim());
}

/// One item of `register/location/` (`LocationSerializer`): a district with
/// "District, State, Country".
@freezed
abstract class LocationDto with _$LocationDto {
  const factory LocationDto({
    required String id,
    @Default('') String location,
  }) = _LocationDto;

  const LocationDto._();

  factory LocationDto.fromJson(Map<String, dynamic> json) =>
      _$LocationDtoFromJson(json);

  OrgChoice toDomain() => (id: id, label: location.trim());
}
