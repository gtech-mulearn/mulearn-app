/// The members list's order; [query] is the `sortBy` that `dashboard/user/`
/// takes.
enum MemberSort {
  newest('Newest', '-created_at'),
  karma('Karma', '-karma'),
  name('Name', 'full_name');

  const MemberSort(this.label, this.query);
  final String label;
  final String query;
}

/// Roles the add-role sheet never offers: each needs more than a role link
/// (a mentor tier, an intern team, a company profile), which their own flows
/// collect. Suspended is left out as well: the role on its own suspends no
/// one (mulearnbackend#3513).
const Set<String> rolesAddedElsewhere = {
  'Mentor',
  'Company',
  'Intern',
  'Intern Lead',
  'Suspended',
};

/// Whether the add-role sheet offers [title]: not one of
/// [rolesAddedElsewhere], and not a role tied to one interest group
/// (`<code> IGLead`, `<code> CampusIGLead`, `<code> CampusIGCoLead`), which
/// comes with a place in that group that the group's own flows give. The
/// platform-wide `IG Lead` role is offered.
bool offeredInAddRole(String title) =>
    !rolesAddedElsewhere.contains(title) && !_interestGroupRole.hasMatch(title);

final _interestGroupRole = RegExp(r'\S (IGLead|CampusIGLead|CampusIGCoLead)$');
