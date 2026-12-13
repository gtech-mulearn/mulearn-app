import 'package:dio/dio.dart';
import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/admin_approvals/data/admin_approvals_paths.dart';
import 'package:mulearn_app/features/admin_approvals/data/datasources/admin_approvals_remote_datasource.dart';
import 'package:mulearn_app/features/admin_approvals/data/dtos/approval_request_dtos.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:mulearn_app/features/admin_approvals/domain/repositories/admin_approvals_repository.dart';

class AdminApprovalsRepositoryImpl implements AdminApprovalsRepository {
  const AdminApprovalsRepositoryImpl(this._remote);

  final AdminApprovalsRemoteDataSource _remote;

  @override
  Future<ApprovalPage> page(
    ApprovalList list, {
    required int pageIndex,
    required int perPage,
    String search = '',
  }) => _guard(() async {
    final body = await _remote.fetch(list.path, {
      ...list.filter,
      if (search.isNotEmpty) 'search': search,
      ...PageIndexPaging.query(pageIndex, perPage: perPage),
      // Unsorted, interest groups come back in id order; newest first, as
      // the other lists are.
      if (list == ApprovalList.igRequests) 'sortBy': '-created_at',
    });
    final paging = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    final items = parseEachOrReport<ApprovalRequest>(
      body[list.rowsKey] as List<dynamic>? ?? const [],
      (json) => _parse(list, json),
      what: 'approval request (${list.name})',
    );
    return (items: items, hasNext: paging.hasNext, count: paging.count);
  });

  static ApprovalRequest _parse(ApprovalList list, Map<String, dynamic> json) =>
      switch (list.queue) {
        ApprovalQueue.roles => RoleRequestDto.fromJson(json).toDomain(),
        ApprovalQueue.mentors => MentorRequestDto.fromJson(
          json,
        ).toDomain(isChange: list == ApprovalList.mentorChanges),
        ApprovalQueue.tasks => TaskRequestDto.fromJson(json).toDomain(),
        ApprovalQueue.organisations => OrganisationRequestDto.fromJson(
          json,
        ).toDomain(),
        ApprovalQueue.igRequests => IgRequestDto.fromJson(json).toDomain(),
      };

  @override
  Future<void> decide(ApprovalRequest request, ApprovalDecision decision) =>
      _guard(() async {
        switch ((request, decision)) {
          case (RoleRequest(:final id), Approve()):
            await _remote.patch(AdminApprovalsPaths.roleRequest(id), {
              'verified': true,
            });
          case (RoleRequest(:final id), Reject()):
            await _remote.delete(AdminApprovalsPaths.roleRequest(id));
          case (MentorRequest(:final id), Approve()):
            await _remote.patch(AdminApprovalsPaths.mentorVerify(id), {
              'status': 'APPROVED',
            });
          case (MentorRequest(:final id), Reject(:final reason)):
            await _remote.patch(AdminApprovalsPaths.mentorVerify(id), {
              'status': 'REJECTED',
              'verification_note': reason,
            });
          case (TaskRequest(:final id), Approve()):
            await _remote.patch(AdminApprovalsPaths.taskReview(id), {
              'action': 'approve',
            });
          case (TaskRequest(:final id), Reject(:final reason)):
            await _remote.patch(AdminApprovalsPaths.taskReview(id), {
              'action': 'reject',
              'reason': reason,
            });
          case (TaskRequest(:final id), RequestChanges(:final reason)):
            await _remote.patch(AdminApprovalsPaths.taskReview(id), {
              'action': 'request_changes',
              'reason': reason,
            });
          case (OrganisationRequest(:final id), Approve(:final organisationId)):
            await _remote.post(AdminApprovalsPaths.organisationVerify(id), {
              'verified': true,
              'org_id': organisationId,
            });
          case (OrganisationRequest(:final id), Reject()):
            await _remote.post(AdminApprovalsPaths.organisationVerify(id), {
              'verified': false,
            });
          case (IgRequest(:final id), Approve()):
            await _remote.patch(AdminApprovalsPaths.igRequest(id), {
              'status': 'active',
            });
          case (IgRequest(:final id), Reject()):
            await _remote.patch(AdminApprovalsPaths.igRequest(id), {
              'status': 'rejected',
            });
          case (_, RequestChanges()):
            throw ArgumentError.value(
              decision,
              'decision',
              'Only a task can be sent back for changes.',
            );
        }
      });

  @override
  Future<List<OrganisationOption>> searchOrganisations(
    String orgType,
    String query,
  ) => _guard(() async {
    final body = await _remote.fetch(
      AdminApprovalsPaths.organisations(orgType),
      {'search': query.trim(), 'perPage': 20},
    );
    return parseEachOrReport(
      body['data'] as List<dynamic>? ?? const [],
      (json) => OrganisationOptionDto.fromJson(json).toDomain(),
      what: 'OrganisationOptionDto',
    );
  });

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      throw _apiError(e);
    }
  }

  /// [ApiException.fromDioException], except that `organisation/verify/`
  /// puts its serializer's errors in `message.general` as an object
  /// (`CustomResponse(general_message=serializer.errors)`), which would read
  /// as `{org_id: [...]}`; this keeps the messages and drops the shape.
  static ApiException _apiError(DioException e) {
    final error = ApiException.fromDioException(e);
    final data = e.response?.data;
    final message = data is Map<String, dynamic> ? data['message'] : null;
    final general = message is Map ? message['general'] : null;
    if (general is List && general.any((g) => g is Map)) {
      final lines = [for (final g in general) ..._leaves(g)];
      if (lines.isNotEmpty) {
        return ApiException(
          message: lines.join('\n'),
          statusCode: error.statusCode,
        );
      }
    }
    return error;
  }

  static Iterable<String> _leaves(Object? node) sync* {
    if (node is String && node.trim().isNotEmpty) yield node.trim();
    if (node is List) {
      for (final n in node) {
        yield* _leaves(n);
      }
    }
    if (node is Map) {
      for (final n in node.values) {
        yield* _leaves(n);
      }
    }
  }
}
