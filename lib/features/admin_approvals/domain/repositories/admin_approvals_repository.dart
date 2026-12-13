import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';

/// The Approvals inbox's reads and decisions.
abstract interface class AdminApprovalsRepository {
  /// Page [pageIndex] of [list] ([perPage] rows), with the backend's total.
  /// A [search] keeps only the requests matching it: a person's name,
  /// email, muID or phone, or a task's, organisation's or group's name.
  Future<ApprovalPage> page(
    ApprovalList list, {
    required int pageIndex,
    required int perPage,
    String search = '',
  });

  /// Records [decision] on [request]. Throws when the backend refuses, for
  /// example because someone else decided it first.
  Future<void> decide(ApprovalRequest request, ApprovalDecision decision);

  /// Organisations of [orgType] in the directory matching [query].
  Future<List<OrganisationOption>> searchOrganisations(
    String orgType,
    String query,
  );
}
