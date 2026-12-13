import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/admin/approval_paths.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/session/my_profile_payload.dart';
import 'package:mulearn_app/core/session/session_providers.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/admin_approvals/domain/entities/approval_request.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/providers/approval_list_controller.dart';
import 'package:mulearn_app/features/admin_approvals/presentation/widgets/approval_sheets.dart';

/// What a row shows of a request, and what its details sheet adds.
typedef _RowView = ({
  Widget leading,
  String subject,
  String? body,
  String? time,
  Widget? trailing,
  String? trailingLabel,
  List<(String, String)> facts,
});

/// A request in the inbox: what is asked, by whom and when, with its
/// decisions. Tapping it shows the whole request. A rejection asks first:
/// for a reason where the requester is told one, otherwise a confirmation.
class ApprovalRow extends ConsumerStatefulWidget {
  const ApprovalRow({
    required this.list,
    required this.request,
    this.divider = true,
    super.key,
  });

  /// The list it is in, whose controller sends the decision.
  final ApprovalList list;
  final ApprovalRequest request;
  final bool divider;

  @override
  ConsumerState<ApprovalRow> createState() => _ApprovalRowState();
}

class _ApprovalRowState extends ConsumerState<ApprovalRow> {
  /// The decision being sent: its button spins, the others wait.
  String? _busy;

  Future<void> _send(
    String label,
    ApprovalDecision decision,
    String done,
  ) async {
    setState(() => _busy = label);
    try {
      await ref
          .read(
            approvalListControllerProvider(
              widget.list,
              search: ref.read(approvalSearchProvider),
            ).notifier,
          )
          .decide(widget.request, decision);
      if (mounted) {
        MuToast.show(context, message: done, type: MuToastType.success);
      }
    } on Object catch (e) {
      if (mounted) {
        MuToast.show(
          context,
          message: ApiException.messageFor(e),
          type: MuToastType.error,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _approve([ApprovalDecision decision = const Approve()]) =>
      _send('Approve', decision, 'Request approved');

  /// A rejection the requester gets no reason for: confirmed first.
  Future<void> _confirmReject({
    required String title,
    required String body,
  }) async {
    final ok = await showMuConfirm(
      context,
      title: title,
      body: body,
      confirmLabel: 'Reject request',
      destructive: true,
    );
    if (ok && mounted) {
      await _send('Reject', const Reject(), 'Request rejected');
    }
  }

  Future<String?> _askReason({
    required String title,
    required String lead,
    required String field,
    required String action,
    required String missing,
    bool danger = true,
  }) => showMuSheet<String>(
    context,
    builder: (_) => ReasonSheet(
      title: title,
      lead: lead,
      field: field,
      action: action,
      missing: missing,
      danger: danger,
    ),
  );

  Future<void> _rejectMentor(MentorRequest r) async {
    final note = await _askReason(
      title: 'Reject ${_nameOf(r.fullName, r.muid)}’s application?',
      lead: 'They see this note.',
      field: 'Note',
      action: 'Reject application',
      missing: 'A note is required to reject.',
    );
    if (note != null && mounted) {
      await _send('Reject', Reject(reason: note), 'Request rejected');
    }
  }

  Future<void> _rejectTask(TaskRequest r) async {
    final reason = await _askReason(
      title: 'Reject “${r.title}”?',
      lead: 'Whoever asked for it sees this reason.',
      field: 'Reason',
      action: 'Reject task',
      missing: 'A reason is required to reject.',
    );
    if (reason != null && mounted) {
      await _send('Reject', Reject(reason: reason), 'Request rejected');
    }
  }

  Future<void> _requestChanges(TaskRequest r) async {
    final reason = await _askReason(
      title: 'Request changes to “${r.title}”?',
      lead: 'Whoever asked for it sees this and can update the task.',
      field: 'What to change',
      action: 'Request changes',
      missing: 'Say what needs to change.',
      danger: false,
    );
    if (reason != null && mounted) {
      await _send(
        'Request changes',
        RequestChanges(reason),
        'Changes requested',
      );
    }
  }

  Future<void> _approveOrganisation(OrganisationRequest r) async {
    final organisationId = await showMuSheet<String>(
      context,
      builder: (_) => MapOrganisationSheet(request: r),
    );
    if (organisationId != null && mounted) {
      await _approve(Approve(organisationId: organisationId));
    }
  }

  List<ApprovalChoice> _choices(ApprovalRequest request) {
    ApprovalChoice approve() =>
        (label: 'Approve', variant: MuButtonVariant.cobalt, run: _approve);
    ApprovalChoice reject(Future<void> Function() run) =>
        (label: 'Reject', variant: MuButtonVariant.outline, run: run);
    return switch (request) {
      RoleRequest(:final fullName, :final muid, :final role) => [
        approve(),
        reject(
          () => _confirmReject(
            title: 'Reject this request?',
            body:
                '${_nameOf(fullName, muid)} won’t get the $role role, and '
                'the request is deleted.',
          ),
        ),
      ],
      final MentorRequest r => [approve(), reject(() => _rejectMentor(r))],
      final TaskRequest r => [
        approve(),
        (
          label: 'Request changes',
          variant: MuButtonVariant.outline,
          run: () => _requestChanges(r),
        ),
        reject(() => _rejectTask(r)),
      ],
      final OrganisationRequest r => [
        (
          label: 'Approve',
          variant: MuButtonVariant.cobalt,
          run: () => _approveOrganisation(r),
        ),
        reject(
          () => _confirmReject(
            title: 'Reject “${r.title}”?',
            body: 'It won’t be added to the directory.',
          ),
        ),
      ],
      IgRequest(:final name, :final requester) => [
        approve(),
        reject(
          () => _confirmReject(
            title: 'Reject “$name”?',
            body:
                'The interest group won’t be created, and '
                '${requester ?? 'whoever asked for it'} is told.',
          ),
        ),
      ],
    };
  }

  Future<void> _showDetails(
    _RowView view,
    List<ApprovalChoice> choices, {
    String? note,
  }) => showMuSheet<void>(
    context,
    builder: (_) => RequestDetailsSheet(
      title: view.subject,
      lead: _sentence(view.body),
      facts: view.facts,
      choices: choices,
      note: note,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final view = _viewOf(widget.request, widget.request.requestedAt?.toLocal());
    final myId = ref.watch(myProfilePayloadProvider).value?['id'];
    // Decisions only on a request known to be someone else's; otherwise no
    // buttons, and a line saying why.
    final note = switch (ownerOf(
      widget.request,
      myMuid: ref.watch(currentUserProvider).value?.muid,
      myId: myId is String ? myId : null,
    )) {
      RequestOwner.mine => ownRequestNote,
      RequestOwner.unknown => unknownOwnerNote,
      RequestOwner.someoneElse => null,
    };
    final choices = note == null
        ? _choices(widget.request)
        : const <ApprovalChoice>[];
    final busy = _busy;
    return MuFeedRow(
      // The row's label names the person already.
      leading: ExcludeSemantics(child: view.leading),
      subject: view.subject,
      body: view.body,
      time: view.time,
      trailing: view.trailing,
      trailingLabel: view.trailingLabel,
      divider: widget.divider,
      onTap: busy == null
          ? () => unawaited(_showDetails(view, choices, note: note))
          : null,
      actions: [
        if (note != null) Text(note, style: context.mu.text.caption),
        for (final c in choices)
          MuButton(
            label: c.label,
            variant: c.variant,
            size: MuButtonSize.small,
            loading: busy == c.label,
            onPressed: busy == null || busy == c.label
                ? () => unawaited(c.run())
                : null,
          ),
      ],
    );
  }
}

/// Said where an admin's own request would have its decisions.
const ownRequestNote = 'You can’t decide your own request. Another admin will.';

/// Said where a request that may be the admin's own would have its
/// decisions: it doesn't say who asked, or the admin's own profile hasn't
/// loaded.
const unknownOwnerNote =
    'Can’t tell if this is your own request, so it can’t be decided here.';

/// Whose a request is, as far as the app can tell.
enum RequestOwner { mine, someoneElse, unknown }

/// Whose [request] is: matched by muID, or by user id for a task, whose
/// requester has no muID here. [RequestOwner.unknown] when either side's
/// is missing.
RequestOwner ownerOf(ApprovalRequest request, {String? myMuid, String? myId}) {
  String? key(String? s) =>
      s == null || s.trim().isEmpty ? null : s.trim().toLowerCase();
  final (mine, theirs) = switch (request) {
    RoleRequest(:final muid) || MentorRequest(:final muid) => (myMuid, muid),
    OrganisationRequest(:final requesterMuid) ||
    IgRequest(:final requesterMuid) => (myMuid, requesterMuid),
    TaskRequest(:final requesterId) => (myId, requesterId),
  };
  final (me, them) = (key(mine), key(theirs));
  if (me == null || them == null) return RequestOwner.unknown;
  return me == them ? RequestOwner.mine : RequestOwner.someoneElse;
}

String _nameOf(String fullName, String muid) =>
    fullName.isNotEmpty ? fullName : (muid.isNotEmpty ? muid : 'This member');

/// "applied as…" → "Applied as…", for a sheet's lead.
String? _sentence(String? s) =>
    s == null || s.isEmpty ? null : '${s[0].toUpperCase()}${s.substring(1)}.';

/// "IG Mentor" → "an IG Mentor".
String _withArticle(String noun) =>
    '${'AEIOU'.contains(noun.isEmpty ? 'x' : noun[0].toUpperCase()) ? 'an' : 'a'} $noun';

String? _line(List<String?> parts) {
  final shown = [
    for (final p in parts)
      if (p != null && p.isNotEmpty) p,
  ];
  return shown.isEmpty ? null : shown.join(' · ');
}

/// "Asha (Acme)", or whichever of the two is known.
String? _byWhom(String? person, String? company) => switch ((person, company)) {
  (final p?, final c?) => '$p ($c)',
  (final p?, null) => p,
  (null, final c?) => c,
  _ => null,
};

List<(String, String)> _facts(List<(String, String?)> facts) => [
  for (final (label, value) in facts)
    if (value != null && value.isNotEmpty) (label, value),
];

/// [at] is when it was asked for, local. The row gives the date with its
/// year (requests can wait into a new year); the details add the time.
_RowView _viewOf(ApprovalRequest request, DateTime? at) {
  final asked = at == null ? null : formatDate(at);
  final askedAt = at == null ? null : formatDateTime(at);
  final askedFact = ('Asked', askedAt);
  switch (request) {
    case RoleRequest():
      final r = request;
      final name = _nameOf(r.fullName, r.muid);
      return (
        leading: MuAvatar(name: name, size: MuSizes.avatarMd),
        subject: name,
        body: 'asked for the ${r.role} role',
        time: _line([
          r.organisations.firstOrNull,
          if (asked != null) 'Asked $asked',
        ]),
        trailing: null,
        trailingLabel: null,
        facts: _facts([
          ('Role', r.role),
          ('μID', r.muid),
          ('Email', r.email),
          ('Mobile', r.mobile),
          ('Organisations', r.organisations.join(', ')),
          ('District', r.district),
          askedFact,
        ]),
      );
    case MentorRequest():
      final r = request;
      final name = _nameOf(r.fullName, r.muid);
      final org = r.organisation;
      return (
        leading: MuAvatar(name: name, size: MuSizes.avatarMd),
        subject: name,
        body: r.isChange
            ? 'asked to change their ${r.tier} affiliation'
                  '${org == null ? '' : ' to $org'}'
            : 'applied as ${_withArticle(r.tier)}'
                  '${org == null ? '' : ' for $org'}',
        time: _line([if (asked != null) 'Applied $asked']),
        trailing: null,
        trailingLabel: null,
        facts: _facts([
          ('Tier', r.tier),
          ('Organisation', org),
          ('Why they want to mentor', r.reason),
          ('μID', r.muid),
          ('Email', r.email),
          ('Applied', askedAt),
        ]),
      );
    case TaskRequest():
      final r = request;
      final by = _byWhom(r.requester, r.company);
      return (
        leading: const MuFeedIcon(
          LucideIcons.clipboardCheck,
          tone: MuFeedTone.pending,
        ),
        subject: r.title,
        body: by == null ? null : 'from $by',
        time: _line([
          r.hashtag,
          r.interestGroup,
          if (asked != null) 'Asked $asked',
        ]),
        trailing: MuFeedAmount('+${r.karma}'),
        trailingLabel: '${r.karma} karma',
        facts: _facts([
          ('Description', r.description),
          ('Karma', '${r.karma}'),
          ('Hashtag', r.hashtag),
          ('Type', r.type),
          ('Interest group', r.interestGroup),
          ('Requested by', r.requester),
          ('Company', r.company),
          askedFact,
        ]),
      );
    case OrganisationRequest():
      final r = request;
      return (
        leading: const MuFeedIcon(LucideIcons.building2),
        subject: r.title,
        body: r.requester == null ? null : 'added by ${r.requester}',
        time: _line([
          r.orgType,
          r.department,
          if (asked != null) 'Asked $asked',
        ]),
        trailing: null,
        trailingLabel: null,
        facts: _facts([
          ('Type', r.orgType),
          ('Department', r.department),
          ('Graduation year', r.graduationYear?.toString()),
          ('Added by', r.requester),
          ('μID', r.requesterMuid),
          ('Email', r.requesterEmail),
          askedFact,
        ]),
      );
    case IgRequest():
      final r = request;
      final by = _byWhom(r.requester, r.company);
      final category = r.category == null || r.category!.isEmpty
          ? null
          : '${r.category![0].toUpperCase()}${r.category!.substring(1)}';
      return (
        leading: const MuFeedIcon(LucideIcons.users, tone: MuFeedTone.event),
        subject: r.name,
        body: by == null ? null : 'requested by $by',
        time: _line([r.code, category, if (asked != null) 'Asked $asked']),
        trailing: null,
        trailingLabel: null,
        facts: _facts([
          ('About', r.about),
          ('Code', r.code),
          ('Category', category),
          ('Requested by', r.requester),
          ('μID', r.requesterMuid),
          ('Company', r.company),
          askedFact,
        ]),
      );
  }
}
