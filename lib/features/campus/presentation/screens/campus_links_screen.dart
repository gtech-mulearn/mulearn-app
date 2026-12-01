import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/campus/presentation/providers/approvals_providers.dart';
import 'package:mulearn_app/features/campus/presentation/widgets/org_link_widgets.dart';

/// Every unverified college link at the campus (Campus Lead), oldest first:
/// search by name, MUID, email, mobile or college; more load as you scroll;
/// each opens a preview of who is asking.
class CampusLinksScreen extends ConsumerStatefulWidget {
  const CampusLinksScreen({super.key});

  @override
  ConsumerState<CampusLinksScreen> createState() => _CampusLinksScreenState();
}

class _CampusLinksScreenState extends ConsumerState<CampusLinksScreen> {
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

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = orgLinksControllerProvider(_query);
    final state = ref.watch(provider);
    return MuWorkspacePage(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    'College links',
                    style: mu.text.display.copyWith(fontSize: 32),
                  ),
                ),
                const SizedBox(height: MuSpacing.space4),
                MuSearchField(
                  controller: _search,
                  hint: 'Search name, MUID, email or phone',
                  onChanged: _debouncer.onChanged,
                ),
              ],
            ),
          ),
          Expanded(
            child: state.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () => const Center(
                child: MuDotsLoader(label: 'Loading college links…'),
              ),
              error: (e, _) => ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (view) {
                Future<void> refresh() => ref.refresh(provider.future);
                final items = view.paged.items;
                if (items.isEmpty) {
                  return MuRefresh(
                    onRefresh: refresh,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        MuStateDisplay(
                          variant: MuStateVariant.noResults,
                          size: MuStateSize.sm,
                          title: _query.isEmpty
                              ? 'No one is waiting'
                              : 'No matching requests',
                          description: _query.isEmpty
                              ? 'Students asking to join your campus appear '
                                    'here.'
                              : null,
                        ),
                      ],
                    ),
                  );
                }
                final notifier = ref.read(provider.notifier);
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
                    Padding(
                      padding: const EdgeInsets.only(bottom: MuSpacing.space2),
                      child: Text(
                        view.count == 1
                            ? '1 request waiting'
                            : '${view.count} requests waiting',
                        style: mu.text.caption,
                      ),
                    ),
                  ],
                  onLoadMore: notifier.loadMore,
                  itemBuilder: (_, link, i) => OrgLinkRow(
                    link: link,
                    last: i == items.length - 1,
                    verify: (l) => notifier.verify(l.id),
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
