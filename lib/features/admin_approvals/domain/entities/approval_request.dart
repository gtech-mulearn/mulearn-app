/// One request waiting in the Admin workspace's Approvals inbox.
sealed class ApprovalRequest {
  const ApprovalRequest({required this.id, this.requestedAt});

  /// The id its decision endpoint takes.
  final String id;

  /// When it was asked for.
  final DateTime? requestedAt;
}

/// A member asking for a role only an Admin can grant (Campus Lead,
/// Enabler, Lead Enabler, Zonal or District Campus Lead): an unverified role
/// link. [id] is the link's.
final class RoleRequest extends ApprovalRequest {
  const RoleRequest({
    required super.id,
    required this.fullName,
    required this.muid,
    required this.role,
    super.requestedAt,
    this.email,
    this.mobile,
    this.organisations = const [],
    this.district,
  });

  final String fullName;
  final String muid;

  /// The role title asked for.
  final String role;
  final String? email;
  final String? mobile;

  /// The colleges or companies they are linked to.
  final List<String> organisations;
  final String? district;
}

/// A mentor application: a new one, or an approved mentor asking to change
/// their affiliation ([isChange]).
final class MentorRequest extends ApprovalRequest {
  const MentorRequest({
    required super.id,
    required this.fullName,
    required this.muid,
    required this.tier,
    super.requestedAt,
    this.email,
    this.organisation,
    this.reason,
    this.isChange = false,
  });

  final String fullName;
  final String muid;

  /// The tier, as people read it ("Campus Mentor").
  final String tier;
  final String? email;

  /// The college or company it is for.
  final String? organisation;

  /// Why they want to mentor, in their words.
  final String? reason;
  final bool isChange;
}

/// A task a mentor or company made, waiting to go live.
final class TaskRequest extends ApprovalRequest {
  const TaskRequest({
    required super.id,
    required this.title,
    required this.karma,
    super.requestedAt,
    this.hashtag,
    this.description,
    this.interestGroup,
    this.type,
    this.requester,
    this.requesterId,
    this.company,
  });

  final String title;
  final int karma;
  final String? hashtag;
  final String? description;
  final String? interestGroup;
  final String? type;

  /// Who asked for it.
  final String? requester;

  /// Their user id: tells an admin's own request apart.
  final String? requesterId;

  /// The requester's company, for a company task.
  final String? company;
}

/// An organisation a member added that isn't in the directory yet. Approving
/// maps it to an existing organisation of [orgType].
final class OrganisationRequest extends ApprovalRequest {
  const OrganisationRequest({
    required super.id,
    required this.title,
    required this.orgType,
    super.requestedAt,
    this.department,
    this.graduationYear,
    this.requester,
    this.requesterMuid,
    this.requesterEmail,
  });

  final String title;

  /// `College`, `Company`, `Community` or `School`.
  final String orgType;
  final String? department;
  final int? graduationYear;

  /// Who added it.
  final String? requester;
  final String? requesterMuid;
  final String? requesterEmail;
}

/// A company asking for a new interest group.
final class IgRequest extends ApprovalRequest {
  const IgRequest({
    required super.id,
    required this.name,
    super.requestedAt,
    this.code,
    this.category,
    this.about,
    this.requester,
    this.requesterMuid,
    this.company,
  });

  final String name;
  final String? code;

  /// `maker`, `coder`, `creative`, `manager` or `others`.
  final String? category;
  final String? about;
  final String? requester;
  final String? requesterMuid;
  final String? company;
}

/// One page of a list, with the total the backend reports.
typedef ApprovalPage = ({List<ApprovalRequest> items, bool hasNext, int count});

/// An organisation in the directory that an added one can be mapped to.
typedef OrganisationOption = ({String id, String title, String? place});

/// What an Admin decides on a request.
sealed class ApprovalDecision {
  const ApprovalDecision();
}

/// Yes. An organisation request needs [organisationId]: the directory
/// entry it is mapped to.
final class Approve extends ApprovalDecision {
  const Approve({this.organisationId});

  final String? organisationId;
}

/// No. Mentor applications and tasks need a [reason]; the requester sees
/// it.
final class Reject extends ApprovalDecision {
  const Reject({this.reason});

  final String? reason;
}

/// Tasks only: back to the requester with what to change.
final class RequestChanges extends ApprovalDecision {
  const RequestChanges(this.reason);

  final String reason;
}
