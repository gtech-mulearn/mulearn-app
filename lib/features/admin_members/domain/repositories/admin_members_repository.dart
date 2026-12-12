import 'package:mulearn_app/features/admin_members/domain/entities/admin_member.dart';
import 'package:mulearn_app/features/admin_members/domain/member_sort.dart';

/// Members for the Admin workspace (`api/dashboard/user/` and
/// `api/dashboard/roles/`). Roles change one at a time through
/// `roles/user-role/`, never through `user/<id>/`. Throws `ApiException`.
abstract interface class AdminMembersRepository {
  /// One page of members in [sort] order, matching [search] (a name, muID,
  /// email or phone number) when it isn't empty.
  Future<AdminMemberPage> members({
    required int pageIndex,
    String search = '',
    MemberSort sort = MemberSort.newest,
  });

  /// One member, with their roles and which of them wait for approval.
  Future<AdminMember> member(String userId);

  /// The member's organisations and interest groups; null when the user
  /// search doesn't find them by [muid].
  Future<MemberLinks?> links({required String userId, required String muid});

  /// Every role on the platform.
  Future<List<AdminRole>> roles();

  /// Gives the member [roleId]; the role is verified at once.
  Future<void> addRole({required String userId, required String roleId});

  /// Takes [roleId] away from the member.
  Future<void> removeRole({required String userId, required String roleId});
}
