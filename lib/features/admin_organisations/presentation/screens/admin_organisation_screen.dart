import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/widgets/error_retry_view.dart';
import 'package:mulearn_app/core/widgets/mu_refresh.dart';
import 'package:mulearn_app/core/widgets/mu_state_display.dart';
import 'package:mulearn_app/features/admin_organisations/domain/entities/admin_organisation.dart';
import 'package:mulearn_app/features/admin_organisations/presentation/org_type_icon.dart';
import 'package:mulearn_app/features/admin_organisations/presentation/providers/admin_organisations_providers.dart';
import 'package:mulearn_app/features/admin_organisations/presentation/widgets/organisation_edit_sheet.dart';

/// One organisation for an Admin: its members and karma, affiliation and
/// location, and an edit of its name, location and (for a college)
/// affiliation. No delete, merge or member transfer here.
///
/// The row tapped in the list arrives as [row] (route `extra`) and says its
/// kind, which an edit must send back unchanged. A page opened from a link
/// finds its kind by searching each list for the code; until it does, Edit
/// details waits, and if the search fails the page says so, with Retry.
class AdminOrganisationScreen extends ConsumerWidget {
  const AdminOrganisationScreen({required this.code, this.row, super.key});

  final String code;
  final AdminOrgRow? row;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final organisation = ref.watch(adminOrganisationProvider(code));
    return MuWorkspacePage(
      bottom: switch (organisation.value) {
        final AdminOrganisation shown => _editAction(context, ref, shown),
        null => null,
      },
      body: organisation.when(
        skipError: true,
        skipLoadingOnReload: true,
        loading: () => ListView(
          padding: muListPadding,
          children: [
            if (row case final r?) ...[
              _Header(title: r.title, code: r.code, type: r.type),
              const SizedBox(height: MuSpacing.space6),
            ],
            const Center(child: MuDotsLoader(label: 'Loading organisation…')),
          ],
        ),
        error: (e, _) => ErrorRetryView(
          error: e,
          onRetry: () => ref.invalidate(adminOrganisationProvider(code)),
        ),
        data: (o) => o == null
            ? SingleChildScrollView(
                padding: muListPadding,
                child: MuStateDisplay(
                  variant: MuStateVariant.notFound,
                  title: 'Organisation not found',
                  description: 'No organisation has the code $code.',
                ),
              )
            : _OrganisationBody(
                organisation: o,
                type:
                    row?.type ??
                    ref.watch(adminOrganisationRowProvider(code)).value?.type,
              ),
      ),
    );
  }

  /// Edit details, once the organisation's kind is known.
  Widget _editAction(
    BuildContext context,
    WidgetRef ref,
    AdminOrganisation shown,
  ) {
    Widget edit(AdminOrgType? type) => MuButton(
      label: 'Edit details',
      icon: LucideIcons.pencil,
      block: true,
      variant: MuButtonVariant.ink,
      loading: type == null,
      onPressed: type == null
          ? null
          : () => unawaited(
              OrganisationEditSheet.show(
                context,
                organisation: shown,
                type: type,
              ),
            ),
    );
    if (row case final r?) return edit(r.type);
    final lookup = adminOrganisationRowProvider(code);
    return switch (ref.watch(lookup)) {
      AsyncValue(value: final AdminOrgRow found) => edit(found.type),
      AsyncValue(isLoading: true) => edit(null),
      AsyncValue(hasError: true) => _RetryLine(
        message: "Couldn't find its type, so it can't be edited yet.",
        onRetry: () => ref.invalidate(lookup),
      ),
      _ => const MuEmptyLine(
        "Its type wasn't found in any list, so it can't be edited here.",
      ),
    };
  }
}

/// A line saying what couldn't load, with Retry.
class _RetryLine extends StatelessWidget {
  const _RetryLine({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    return Row(
      children: [
        Expanded(
          child: Text(
            message,
            style: mu.text.body.copyWith(color: mu.colors.ink3),
          ),
        ),
        MuButton(
          label: 'Retry',
          variant: MuButtonVariant.ghost,
          size: MuButtonSize.small,
          onPressed: onRetry,
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.code, this.type});

  final String title;
  final String code;
  final AdminOrgType? type;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final type = this.type;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MuFeedIcon(orgTypeIcon(type)),
        const SizedBox(width: MuSpacing.space3),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title.isEmpty ? code : title,
                  style: mu.text.title1,
                ),
              ),
              const SizedBox(height: MuSpacing.space2),
              Wrap(
                spacing: MuSpacing.space2,
                runSpacing: MuSpacing.space2,
                children: [
                  if (code.isNotEmpty) MuPill(code, mono: true),
                  if (type != null) MuPill(type.value, tone: MuPillTone.cobalt),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OrganisationBody extends ConsumerWidget {
  const _OrganisationBody({required this.organisation, required this.type});

  final AdminOrganisation organisation;
  final AdminOrgType? type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = organisation;
    final rows = <({IconData icon, String label, String value})>[
      if (type == AdminOrgType.college || o.affiliationName != null)
        (
          icon: LucideIcons.landmark,
          label: 'Affiliation',
          value: o.affiliationName ?? 'Not set',
        ),
      (
        icon: LucideIcons.mapPin,
        label: 'Location',
        value: o.location ?? 'Not set',
      ),
      if (o.zoneName case final zone?)
        (icon: LucideIcons.map, label: 'Zone', value: zone),
    ];
    return MuRefresh(
      onRefresh: () => ref.refresh(adminOrganisationProvider(o.code).future),
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: muListPadding,
        children: [
          _Header(title: o.title, code: o.code, type: type),
          const SizedBox(height: MuSpacing.space5),
          MuStatGrid(
            tiles: [
              MuStatTile(label: 'Members', value: muGrouped(o.members)),
              MuStatTile(label: 'Karma', value: muGrouped(o.karma)),
            ],
          ),
          const MuSectionEyebrow('Details'),
          MuFeedGroup(
            children: [
              for (final (i, r) in rows.indexed)
                MuFeedRow(
                  leading: MuFeedIcon(r.icon),
                  subject: r.label,
                  time: r.value,
                  divider: i < rows.length - 1,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
