import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/providers/karma_vouchers_providers.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/voucher_labels.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/widgets/karma_voucher_action.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/widgets/karma_voucher_form.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/presentation/widgets/karma_voucher_sheet.dart';

/// Karma given by hand (Admins, Fellows and Associates): every voucher,
/// newest first, searchable; more load as you scroll. The plus issues one;
/// a row opens the voucher, where an unclaimed one can be edited or
/// deleted.
class KarmaVouchersScreen extends ConsumerStatefulWidget {
  const KarmaVouchersScreen({super.key});

  @override
  ConsumerState<KarmaVouchersScreen> createState() =>
      _KarmaVouchersScreenState();
}

class _KarmaVouchersScreenState extends ConsumerState<KarmaVouchersScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) setState(() => _query = q);
  });
  String _query = '';

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _issue() async {
    final issued = await KarmaVoucherForm.show(context);
    // The list reloads newest first; clear a search that would hide it.
    if (issued == null || !mounted || _query.isEmpty) return;
    _search.clear();
    _debouncer.reset();
    setState(() => _query = '');
  }

  Future<void> _open(KarmaVoucher voucher) async {
    final action = await KarmaVoucherSheet.show(context, voucher);
    if (!mounted) return;
    switch (action) {
      case KarmaVoucherAction.edit:
        await KarmaVoucherForm.show(context, voucher: voucher);
      case KarmaVoucherAction.delete:
        await _delete(voucher);
      case null:
        break;
    }
  }

  Future<void> _delete(KarmaVoucher voucher) async {
    final who = voucher.memberName.isEmpty ? voucher.muid : voucher.memberName;
    final task = voucher.hashtag.isEmpty ? voucher.taskTitle : voucher.hashtag;
    final sure = await showMuConfirm(
      context,
      title: 'Delete this voucher?',
      body:
          "$who won't be able to claim ${countOf(voucher.karma, 'karma', 'karma')} "
          "for $task. This can't be undone.",
      confirmLabel: 'Delete voucher',
      destructive: true,
    );
    if (!sure || !mounted) return;
    try {
      await ref.read(karmaVoucherActionsProvider.notifier).delete(voucher.id);
      if (!mounted) return;
      MuToast.show(
        context,
        message: 'Voucher deleted',
        type: MuToastType.success,
      );
    } on Object catch (e) {
      if (!mounted) return;
      MuToast.show(
        context,
        message: ApiException.messageFor(e),
        type: MuToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = karmaVouchersControllerProvider(_query);
    final state = ref.watch(provider);
    return MuWorkspacePage(
      title: 'Karma vouchers',
      action: MuIconButton(
        icon: LucideIcons.plus,
        tooltip: 'Issue a voucher',
        onPressed: _issue,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MuSpacing.space5,
              MuSpacing.space2,
              MuSpacing.space5,
              MuSpacing.space3,
            ),
            child: MuSearchField(
              controller: _search,
              // What the backend searches; not the muid or the hashtag.
              hint: 'Search name, task, code or month',
              onChanged: _debouncer.onChanged,
              onSubmitted: _debouncer.submit,
            ),
          ),
          Expanded(
            child: state.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () =>
                  const Center(child: MuDotsLoader(label: 'Loading vouchers…')),
              error: (e, _) => ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (view) {
                Future<void> refresh() => ref.refresh(provider.future);
                final items = view.paged.items;
                // A reload that failed (one after an issue, edit or delete
                // too) leaves the rows from before on screen; say so.
                final stale = state.hasError && !state.isLoading
                    ? Padding(
                        padding: const EdgeInsets.only(
                          bottom: MuSpacing.space2,
                        ),
                        child: MuRetryLine(
                          "The list couldn't refresh, so it may be out of date.",
                          onRetry: () => ref.invalidate(provider),
                        ),
                      )
                    : null;
                if (items.isEmpty) {
                  return MuRefresh(
                    onRefresh: refresh,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: MuSpacing.space5,
                      ),
                      children: [
                        ?stale,
                        MuStateDisplay(
                          variant: MuStateVariant.noResults,
                          size: MuStateSize.sm,
                          title: _query.isEmpty
                              ? 'No vouchers yet'
                              : 'No matching vouchers',
                          description: _query.isEmpty
                              ? 'Vouchers you issue appear here.'
                              : null,
                        ),
                      ],
                    ),
                  );
                }
                return MuPagedListView(
                  state: view.paged,
                  onRefresh: refresh,
                  grouped: true,
                  padding: const EdgeInsets.fromLTRB(
                    MuSpacing.space5,
                    0,
                    MuSpacing.space5,
                    MuSpacing.space8,
                  ),
                  header: [
                    ?stale,
                    Padding(
                      padding: const EdgeInsets.only(bottom: MuSpacing.space2),
                      child: Text(
                        countOf(view.count, 'voucher'),
                        style: mu.text.caption,
                      ),
                    ),
                  ],
                  onLoadMore: ref.read(provider.notifier).loadMore,
                  itemBuilder: (_, voucher, i) => _VoucherRow(
                    voucher: voucher,
                    divider: i < items.length - 1,
                    onTap: () => unawaited(_open(voucher)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// "Learner 1 for #cl-react-todo · March · Week 2 · Not claimed +200".
class _VoucherRow extends StatelessWidget {
  const _VoucherRow({
    required this.voucher,
    required this.divider,
    required this.onTap,
  });

  final KarmaVoucher voucher;
  final bool divider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final v = voucher;
    final period = voucherPeriod(v);
    return MuFeedRow(
      leading: v.claimed
          ? const MuFeedIcon(LucideIcons.checkCircle2, tone: MuFeedTone.done)
          : const MuFeedIcon(LucideIcons.ticket, tone: MuFeedTone.pending),
      subject: v.memberName.isEmpty ? v.muid : v.memberName,
      body: v.hashtag.isEmpty ? null : 'for ${v.hashtag}',
      time: [
        if (period.isNotEmpty) period,
        if (v.claimed) 'Claimed' else 'Not claimed',
      ].join(' · '),
      trailing: MuFeedAmount(voucherKarma(v.karma)),
      trailingLabel: countOf(v.karma, 'karma', 'karma'),
      divider: divider,
      onTap: onTap,
    );
  }
}
