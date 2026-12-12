import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';

/// The icon for a kind of organisation; a plain building while the kind is
/// unknown.
IconData orgTypeIcon(AdminOrgType? type) => switch (type) {
  AdminOrgType.college => LucideIcons.graduationCap,
  AdminOrgType.school => LucideIcons.school,
  AdminOrgType.company => LucideIcons.briefcase,
  AdminOrgType.community => LucideIcons.users,
  null => LucideIcons.building2,
};
