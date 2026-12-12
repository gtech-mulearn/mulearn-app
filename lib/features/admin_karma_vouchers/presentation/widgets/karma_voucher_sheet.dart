import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/date_format.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/voucher_labels.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/widgets/karma_voucher_action.dart';

/// One voucher: who it's for, the karma, the task, the month and week, the
/// code and who issued it. An unclaimed voucher can be edited or deleted
/// (the sheet closes with the choice); a claimed one is read-only.
class KarmaVoucherSheet extends StatelessWidget {
  const KarmaVoucherSheet({required this.voucher, super.key});

  final KarmaVoucher voucher;

  /// Opens the sheet; resolves to what the person chose, if anything.
  static Future<KarmaVoucherAction?> show(
    BuildContext context,
    KarmaVoucher voucher,
  ) => showMuSheet<KarmaVoucherAction>(
    context,
    builder: (_) => KarmaVoucherSheet(voucher: voucher),
  );

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final v = voucher;
    final issuedAt = v.issuedAt?.toLocal();
    final issued = [
      ?v.issuedBy,
      if (issuedAt != null) '${formatDay(issuedAt)} ${issuedAt.year}',
    ];
    final facts = <(String, String)>[
      ('Task', [v.taskTitle, v.hashtag].where((s) => s.isNotEmpty).join('\n')),
      ('For', voucherPeriod(v)),
      ('Code', v.code),
      if (v.event case final event?) ('Event', event),
      if (v.description case final note?) ('Note', note),
      if (issued.isNotEmpty) ('Issued', issued.join(' · ')),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        MuSpacing.space5,
        0,
        MuSpacing.space5,
        MuSpacing.space6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              v.memberName.isEmpty ? v.muid : v.memberName,
              style: mu.text.title2,
            ),
          ),
          if (v.memberName.isNotEmpty && v.muid.isNotEmpty) ...[
            const SizedBox(height: MuSpacing.space1),
            Text(v.muid, style: mu.text.code.copyWith(color: c.ink2)),
          ],
          const SizedBox(height: MuSpacing.space3),
          Wrap(
            spacing: MuSpacing.space2,
            runSpacing: MuSpacing.space2,
            children: [
              MuPill(
                '${voucherKarma(v.karma)} karma',
                tone: MuPillTone.volt,
                mono: true,
              ),
              if (v.claimed)
                const MuPill(
                  'Claimed',
                  tone: MuPillTone.success,
                  icon: LucideIcons.checkCircle2,
                )
              else
                const MuPill(
                  'Not claimed',
                  tone: MuPillTone.warning,
                  icon: LucideIcons.hourglass,
                ),
            ],
          ),
          const SizedBox(height: MuSpacing.space4),
          MuSurfaceCard(
            padding: const EdgeInsets.symmetric(horizontal: MuSpacing.space4),
            child: Column(
              children: [
                for (final (i, (label, value)) in facts.indexed)
                  _Fact(label, value, last: i == facts.length - 1),
              ],
            ),
          ),
          const SizedBox(height: MuSpacing.space5),
          if (v.claimed)
            Text(
              "Claimed vouchers can't be edited or deleted.",
              style: mu.text.body.copyWith(color: c.ink2),
            )
          else ...[
            MuButton(
              label: 'Edit voucher',
              icon: LucideIcons.pencil,
              block: true,
              onPressed: () =>
                  Navigator.of(context).pop(KarmaVoucherAction.edit),
            ),
            const SizedBox(height: MuSpacing.space2),
            MuButton(
              label: 'Delete voucher',
              icon: LucideIcons.trash2,
              variant: MuButtonVariant.danger,
              block: true,
              onPressed: () =>
                  Navigator.of(context).pop(KarmaVoucherAction.delete),
            ),
          ],
        ],
      ),
    );
  }
}

/// One "label  value" line of the details card.
class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value, {required this.last});

  final String label;
  final String value;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    // Read as one line: "Task, Build a to-do app".
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: MuSpacing.space3),
        decoration: BoxDecoration(
          border: last ? null : Border(bottom: BorderSide(color: c.line)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 72,
              child: Text(label, style: mu.text.label.copyWith(color: c.ink3)),
            ),
            Expanded(
              child: Text(
                value.isEmpty ? '—' : value,
                style: mu.text.body.copyWith(color: c.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
