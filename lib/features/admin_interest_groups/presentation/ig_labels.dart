import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';

/// "Coder" for `coder`.
String igCategoryLabel(String category) => switch (category) {
  'coder' => 'Coder',
  'maker' => 'Maker',
  'creative' => 'Creative',
  'manager' => 'Manager',
  _ => 'Others',
};

/// "Inactive" for [IgStatus.inactive].
String igStatusLabel(IgStatus status) => switch (status) {
  IgStatus.active => 'Active',
  IgStatus.inactive => 'Inactive',
  IgStatus.requested => 'Requested',
  IgStatus.cancelled => 'Cancelled',
  IgStatus.rejected => 'Rejected',
};

/// A row's second line: "WEB · Coder · 1,204 members".
String igSummary(AdminInterestGroup group) => [
  if (group.code.isNotEmpty) group.code,
  igCategoryLabel(group.category),
  if (group.members case final count?) countOf(count, 'member'),
].join(' · ');
