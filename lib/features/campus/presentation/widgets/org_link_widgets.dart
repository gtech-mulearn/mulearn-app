import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/clock.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/core/utils/external_links.dart';
import 'package:mulearn_app/features/campus/domain/entities/approvals.dart';

/// Verifies a college link; returns the backend's message.
typedef VerifyLink = Future<String> Function(OrgLinkRequest link);

String _nameOf(OrgLinkRequest l) => l.fullName.isEmpty ? l.muid : l.fullName;

/// Runs [verify] and reports the outcome in a toast.
Future<void> _verifyAndReport(
  BuildContext context,
  OrgLinkRequest link,
  VerifyLink verify,
) async {
  try {
    final message = await verify(link);
    if (context.mounted) {
      MuToast.show(
        context,
        message: message.isEmpty ? 'Verified' : message,
        type: MuToastType.success,
      );
    }
  } on Object catch (e) {
    if (context.mounted) {
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    }
  }
}

/// One unverified college link. Tapping it opens the request's preview;
/// "Verify" asks first.
class OrgLinkRow extends ConsumerWidget {
  const OrgLinkRow({
    required this.link,
    required this.last,
    required this.verify,
    super.key,
  });

  final OrgLinkRequest link;
  final bool last;
  final VerifyLink verify;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = link;
    final now = ref.watch(clockProvider)().toLocal();
    final name = _nameOf(l);
    Future<void> confirmAndVerify() async {
      final ok = await showMuConfirm(
        context,
        title: 'Verify member?',
        body: 'Verify $name as a member of ${l.orgTitle}?',
        confirmLabel: 'Verify',
      );
      if (ok && context.mounted) await _verifyAndReport(context, l, verify);
    }

    return MuFeedRow(
      leading: MuAvatar(name: name, size: MuSizes.avatarMd),
      subject: name,
      time: [
        l.muid,
        if (l.graduationYear != null) 'Class of ${l.graduationYear}',
        if (l.isAlumni) 'Alumni',
        if (l.requestedAt != null)
          'Asked ${formatAgo(l.requestedAt!.toLocal(), now)}',
      ].join(' · '),
      divider: !last,
      onTap: () => unawaited(showOrgLinkPreview(context, l, verify)),
      actions: [
        MuButton(
          label: 'Verify',
          size: MuButtonSize.small,
          onPressed: () => unawaited(confirmAndVerify()),
        ),
      ],
    );
  }
}

/// Who is asking, before the lead verifies them: the same details the
/// dashboard's verification table shows. Email and mobile open the mail app
/// and the dialer. "Verify this member" is the confirmation itself.
Future<void> showOrgLinkPreview(
  BuildContext context,
  OrgLinkRequest link,
  VerifyLink verify,
) => showMuSheet<void>(
  context,
  builder: (sheetContext) => _OrgLinkPreview(
    link: link,
    onVerify: () async {
      Navigator.pop(sheetContext);
      if (context.mounted) await _verifyAndReport(context, link, verify);
    },
  ),
);

class _OrgLinkPreview extends ConsumerWidget {
  const _OrgLinkPreview({required this.link, required this.onVerify});

  final OrgLinkRequest link;
  final Future<void> Function() onVerify;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = link;
    final now = ref.watch(clockProvider)().toLocal();
    final open = ref.read(openExternalProvider);
    return MuFormSheet(
      title: _nameOf(l),
      lead: l.muid,
      action: MuButton(
        label: 'Verify this member',
        block: true,
        onPressed: () => unawaited(onVerify()),
      ),
      children: [
        _Fact(label: 'College', value: l.orgTitle),
        _Fact(
          label: 'Graduation year',
          value: [
            l.graduationYear ?? 'Not given',
            if (l.isAlumni) 'Alumni',
          ].join(' · '),
        ),
        if (l.email != null)
          _Fact(
            label: 'Email',
            value: l.email!,
            onTap: () => unawaited(open(Uri(scheme: 'mailto', path: l.email))),
          ),
        if (l.mobile != null)
          _Fact(
            label: 'Mobile',
            value: l.mobile!,
            onTap: () => unawaited(open(Uri(scheme: 'tel', path: l.mobile))),
          ),
        if (l.requestedAt != null)
          _Fact(
            label: 'Asked',
            value: formatAgo(l.requestedAt!.toLocal(), now),
          ),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value, this.onTap});

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: mu.text.caption),
        const SizedBox(height: 2),
        Text(
          value,
          style: onTap == null
              ? mu.text.body
              : mu.text.body.copyWith(decoration: TextDecoration.underline),
        ),
      ],
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: MuSpacing.space3),
      child: onTap == null
          ? Semantics(
              label: '$label: $value',
              excludeSemantics: true,
              child: text,
            )
          : Semantics(
              button: true,
              label: '$label: $value',
              excludeSemantics: true,
              child: InkWell(onTap: onTap, child: text),
            ),
    );
  }
}
