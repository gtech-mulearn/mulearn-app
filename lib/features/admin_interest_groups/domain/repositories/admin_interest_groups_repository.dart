import 'package:mulearn_app/features/admin_interest_groups/domain/entities/admin_interest_group.dart';
import 'package:mulearn_app/features/admin_interest_groups/domain/entities/interest_group_changes.dart';

/// Interest Groups for the Admin tool. Admins and IG Leads have the same
/// rights on every call here (the backend's checks on `dev`).
abstract class AdminInterestGroupsRepository {
  /// Every Interest Group, any status, by name. [search] matches the name,
  /// and who created or last changed it.
  Future<AdminIgPage> list({required int pageIndex, String search = ''});

  Future<AdminInterestGroup> get(String id);

  /// Saves only what [changes] holds.
  Future<void> update(String id, InterestGroupChanges changes);

  /// Opens it to new members and lists it again; returns what happened.
  Future<String> activate(String id);

  /// Closes it to new members and takes it off the list; members stay.
  Future<String> deactivate(String id);
}
