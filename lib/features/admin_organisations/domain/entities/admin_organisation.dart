import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_organisation.freezed.dart';

/// A kind of organisation; [value] is the backend's `org_type`.
enum AdminOrgType {
  college('College', 'Colleges'),
  company('Company', 'Companies'),
  community('Community', 'Communities'),
  school('School', 'Schools');

  const AdminOrgType(this.value, this.plural);
  final String value;
  final String plural;

  /// The kinds the Organisations list shows. Schools open only from a link
  /// (a member's page).
  static const List<AdminOrgType> listed = [college, company, community];
}

/// One organisation in a list (`organisation/institutes/<type>/`,
/// `InstitutionSerializer`): names, not ids.
@freezed
abstract class AdminOrgRow with _$AdminOrgRow {
  const factory AdminOrgRow({
    required String id,
    required String title,
    required String code,
    required AdminOrgType type,
    required int members,
    required int karma,
    String? affiliation,
    String? district,
    String? state,
  }) = _AdminOrgRow;

  const AdminOrgRow._();

  /// "Kottayam, Kerala", or null when neither is known.
  String? get place {
    final parts = [?district, ?state];
    return parts.isEmpty ? null : parts.join(', ');
  }
}

/// One page of an organisation list and how many match in all.
typedef AdminOrgPage = ({List<AdminOrgRow> items, bool hasNext, int count});

/// One organisation as its Admin page shows it
/// (`organisation/institutes/info/<code>/`), with the ids an edit sends
/// back. The backend doesn't say its type: that comes from the list.
@freezed
abstract class AdminOrganisation with _$AdminOrganisation {
  const factory AdminOrganisation({
    required String id,
    required String title,
    required String code,
    required int members,
    required int karma,
    String? affiliationId,
    String? affiliationName,
    String? districtId,
    String? districtName,
    String? zoneName,
    String? stateName,
    String? countryName,
  }) = _AdminOrganisation;

  const AdminOrganisation._();

  /// "Kottayam, Kerala, India", or null when the district isn't set.
  String? get location {
    final parts = [?districtName, ?stateName, ?countryName];
    return parts.isEmpty ? null : parts.join(', ');
  }
}

/// Something to pick in the edit sheet: an affiliation or a district.
typedef OrgChoice = ({String id, String label});
