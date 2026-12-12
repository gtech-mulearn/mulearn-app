import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/router/route_paths.dart';
import 'package:mulearn_app/core/utils/count_format.dart';
import 'package:mulearn_app/core/utils/search_debouncer.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_paged_list.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';
import 'package:mulearn_app/features/admin_organisations/presentation/org_type_icon.dart';
import 'package:mulearn_app/features/admin_organisations/presentation/providers/admin_organisations_providers.dart';

/// Admin workspace: Organisations. Colleges, companies or communities, most
/// karma first, searched on the server by name, code, affiliation or place.
/// A row opens the organisation, where an Admin edits its details.
class AdminOrganisationsScreen extends ConsumerStatefulWidget {
  const AdminOrganisationsScreen({super.key});

  @override
  ConsumerState<AdminOrganisationsScreen> createState() =>
      _AdminOrganisationsScreenState();
}

class _AdminOrganisationsScreenState
    extends ConsumerState<AdminOrganisationsScreen> {
  final _search = TextEditingController();
  late final _debouncer = SearchDebouncer((q) {
    if (mounted) setState(() => _query = q);
  });
  String _query = '';
  AdminOrgType _type = AdminOrgType.college;

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final provider = adminOrganisationsControllerProvider(
      type: _type,
      search: _query,
    );
    final state = ref.watch(provider);
    final kind = _type.plural.toLowerCase();
    return MuWorkspacePage(
      title: 'Organisations',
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
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MuSegmented<AdminOrgType>(
                  values: AdminOrgType.listed,
                  selected: _type,
                  label: (t) => t.plural,
                  onChanged: (t) => setState(() => _type = t),
                ),
                const SizedBox(height: MuSpacing.space3),
                MuSearchField(
                  controller: _search,
                  hint: 'Name, code or place',
                  onChanged: _debouncer.onChanged,
                  onSubmitted: _debouncer.submit,
                ),
              ],
            ),
          ),
          Expanded(
            child: state.when(
              skipError: true,
              skipLoadingOnReload: true,
              loading: () =>
                  Center(child: MuDotsLoader(label: 'Loading $kind…')),
              error: (e, _) => ErrorRetryView(
                error: e,
                onRetry: () => ref.invalidate(provider),
              ),
              data: (view) => MuPagedListView<AdminOrgRow>(
                state: view.paged,
                grouped: true,
                onRefresh: () => ref.refresh(provider.future),
                onLoadMore: () => ref.read(provider.notifier).loadMore(),
                padding: const EdgeInsets.fromLTRB(
                  MuSpacing.space5,
                  0,
                  MuSpacing.space5,
                  MuSpacing.space8,
                ),
                header: [
                  if (view.count > 0)
                    Padding(
                      padding: const EdgeInsets.only(bottom: MuSpacing.space2),
                      child: Text(
                        countOf(
                          view.count,
                          _type.value.toLowerCase(),
                          _type.plural.toLowerCase(),
                        ),
                        style: mu.text.caption,
                      ),
                    ),
                ],
                empty: MuStateDisplay(
                  variant: MuStateVariant.noResults,
                  size: MuStateSize.sm,
                  title: 'No $kind found',
                  description: _query.isEmpty
                      ? null
                      : 'Try another name, code or place.',
                ),
                itemBuilder: (context, org, i) => _OrganisationRow(
                  org: org,
                  last: i == view.paged.items.length - 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrganisationRow extends StatelessWidget {
  const _OrganisationRow({required this.org, required this.last});

  final AdminOrgRow org;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final o = org;
    return MuFeedRow(
      leading: MuFeedIcon(orgTypeIcon(o.type)),
      subject: o.title.isEmpty ? o.code : o.title,
      time: [
        if (o.code.isNotEmpty) o.code,
        ?o.place,
        countOf(o.members, 'member'),
      ].join(' · '),
      trailing: MuFeedAmount(muGrouped(o.karma)),
      trailingLabel: '${muGrouped(o.karma)} karma',
      divider: !last,
      onTap: o.code.isEmpty
          ? null
          : () => unawaited(
              context.push(RoutePaths.adminOrganisationPath(o.code), extra: o),
            ),
    );
  }
}
