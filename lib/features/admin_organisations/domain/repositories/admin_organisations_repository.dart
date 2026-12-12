import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';

/// Organisations for the Admin workspace (`api/dashboard/organisation/`).
/// Edits only: no create, delete, merge or transfer. Throws `ApiException`.
abstract interface class AdminOrganisationsRepository {
  /// One page of [type] organisations, most karma first, matching [search]
  /// (a name, code, affiliation or place) when it isn't empty.
  Future<AdminOrgPage> organisations(
    AdminOrgType type, {
    required int pageIndex,
    String search = '',
  });

  /// One organisation by code; null when no organisation has it.
  Future<AdminOrganisation?> organisation(String code);

  /// The organisation with [code] as its list shows it, which says its type:
  /// searched in each kind's list (within [districtId] when known). Null
  /// when none has it.
  Future<AdminOrgRow?> find(String code, {String? districtId});

  /// The universities a college can be affiliated to.
  Future<List<OrgChoice>> affiliations();

  /// Districts matching [query] ("District, State, Country"), at most seven.
  Future<List<OrgChoice>> locations(String query);

  /// Saves an organisation's name, district and (for a college) affiliation.
  /// Its code and type are sent unchanged, as the backend needs them.
  Future<void> update({
    required String code,
    required AdminOrgType type,
    required String title,
    required String districtId,
    String? affiliationId,
  });
}
