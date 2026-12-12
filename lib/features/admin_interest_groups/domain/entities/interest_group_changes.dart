import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';

/// What an edit changes. A null field stays as it is; an empty [about],
/// [resource] or [officeHours] clears it.
class InterestGroupChanges {
  const InterestGroupChanges({
    this.name,
    this.code,
    this.category,
    this.about,
    this.resource,
    this.officeHours,
  });

  /// The fields of a form that differ from [original], trimmed. Text that
  /// only gained or lost spaces at its ends counts as unchanged.
  factory InterestGroupChanges.diff(
    AdminInterestGroup original, {
    required String name,
    required String code,
    required String category,
    required String about,
    required String resource,
    required String officeHours,
  }) {
    String? changed(String value, String? before) {
      final now = value.trim();
      return now == (before ?? '').trim() ? null : now;
    }

    return InterestGroupChanges(
      name: changed(name, original.name),
      code: changed(code, original.code),
      category: category == original.category ? null : category,
      about: changed(about, original.about),
      resource: changed(resource, original.resource),
      officeHours: changed(officeHours, original.officeHours),
    );
  }

  final String? name;
  final String? code;

  /// One of [igCategories].
  final String? category;
  final String? about;
  final String? resource;
  final String? officeHours;

  /// Nothing to save.
  bool get isEmpty =>
      name == null &&
      code == null &&
      category == null &&
      about == null &&
      resource == null &&
      officeHours == null;
}
