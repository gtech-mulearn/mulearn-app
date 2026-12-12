import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/short_links/domain/entities/short_link.dart';
import 'package:mulearn_app/features/short_links/presentation/providers/short_links_providers.dart';
import 'package:mulearn_app/features/short_links/presentation/widgets/copy_short_link.dart';
import 'package:mulearn_app/features/short_links/presentation/widgets/short_link_form_sheet.dart';
import 'package:mulearn_app/features/short_links/presentation/widgets/short_link_row.dart';

/// Admin workspace: Short links. Every `mulearn.org/r/…` link, newest
/// first: search by title, code or long link; copy one from its row; open
/// one for its clicks; make a new one.
class ShortLinksScreen extends ConsumerStatefulWidget {
  const ShortLinksScreen({super.key});

  @override
  ConsumerState<ShortLinksScreen> createState() => _ShortLinksScreenState();
}

class _ShortLinksScreenState extends ConsumerState<ShortLinksScreen> {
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

  /// Opens the form; a new link shows at the top of the full list, with
  /// Copy on the toast.
  Future<void> _create() async {
    final result = await ShortLinkFormSheet.show(context);
    if (result == null || !mounted) return;
    _search.clear();
    _debouncer.reset();
    setState(() => _query = '');
    MuToast.show(
      context,
      message: 'Short link created',
      type: MuToastType.success,
      action: MuToastAction('Copy link', () {
        if (mounted) unawaited(copyShortLink(context, result.code));
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = shortLinksControllerProvider(_query);
    final state = ref.watch(provider);
    return MuWorkspacePage(
      title: 'Short links',
      action: MuIconButton(
        icon: LucideIcons.plus,
        tooltip: 'New short link',
        onPressed: () => unawaited(_create()),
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
              hint: 'Search title, code or link',
              onChanged: _debouncer.onChanged,
              onSubmitted: _debouncer.submit,
            ),
          ),
          Expanded(
            child: state.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () => const Center(
                child: MuDotsLoader(label: 'Loading short links…'),
              ),
              error: (e, _) => ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (view) {
                final items = view.paged.items;
                return MuPagedListView<ShortLink>(
                  state: view.paged,
                  onRefresh: () => ref.refresh(provider.future),
                  onLoadMore: ref.read(provider.notifier).loadMore,
                  grouped: true,
                  padding: const EdgeInsets.fromLTRB(
                    MuSpacing.space5,
                    0,
                    MuSpacing.space5,
                    MuSpacing.space8,
                  ),
                  header: [
                    if (items.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: MuSpacing.space2,
                        ),
                        child: Text(
                          countOf(view.count, 'link'),
                          style: mu.text.caption,
                        ),
                      ),
                  ],
                  empty: MuStateDisplay(
                    variant: MuStateVariant.noResults,
                    size: MuStateSize.sm,
                    title: _query.isEmpty
                        ? 'No short links yet'
                        : 'No matching links',
                    description: _query.isEmpty
                        ? 'Share a long link as mulearn.org/r/… and see '
                              'who opens it.'
                        : 'Try another title, code or link.',
                    action: _query.isEmpty
                        ? MuButton(
                            label: 'New short link',
                            icon: LucideIcons.plus,
                            onPressed: () => unawaited(_create()),
                          )
                        : null,
                  ),
                  itemBuilder: (context, link, i) => ShortLinkRow(
                    link: link,
                    divider: i < items.length - 1,
                    onOpen: () => unawaited(
                      context.push(RoutePaths.adminShortLinkPath(link.id)),
                    ),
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
