import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/models/reference_option.dart';
import 'package:mulearn_app/features/team/domain/entities/push_campaign.dart';
import 'package:mulearn_app/features/team/presentation/providers/team_repository_provider.dart';

/// Most μIDs one campaign can list.
const int kMaxAudienceMuids = 5000;

/// Picks who a campaign goes to for one [type], as the dashboard does: one
/// searchable, paged list per type from the push audience options. Roles
/// are listed once per title, colleges read "Title (CODE)", people
/// "Full name (μID)". [selected] holds what is picked; each `id` is what the
/// audience sends. Everyone needs nothing.
class AudiencePicker extends ConsumerWidget {
  const AudiencePicker({
    required this.type,
    required this.selected,
    required this.onChanged,
    this.error,
    this.enabled = true,
    super.key,
  });

  final AudienceType type;
  final List<ReferenceOption> selected;
  final ValueChanged<List<ReferenceOption>> onChanged;

  /// Shown under the field, e.g. when nothing is picked.
  final String? error;

  /// False while the form saves: the list doesn't open.
  final bool enabled;

  /// Whether [type] has a field (Everyone needs none).
  static bool picks(AudienceType type) =>
      type != AudienceType.all && type != AudienceType.custom;

  static const _fields =
      <AudienceType, ({String label, String hint, String search})>{
        AudienceType.roles: (
          label: 'Roles',
          hint: 'Pick roles',
          search: 'Search roles',
        ),
        AudienceType.igs: (
          label: 'Interest groups',
          hint: 'Pick interest groups',
          search: 'Search interest groups',
        ),
        AudienceType.colleges: (
          label: 'Colleges',
          hint: 'Pick colleges',
          search: 'College name or code',
        ),
        AudienceType.muids: (
          label: 'People',
          hint: 'Search by name or μID',
          search: 'Name or μID',
        ),
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final field = _fields[type];
    if (field == null) return const SizedBox.shrink();
    return MuMultiSelectField(
      // A new list for each type: what one type found never shows under
      // another.
      key: ValueKey(type),
      label: field.label,
      hint: field.hint,
      searchHint: field.search,
      help: type == AudienceType.muids
          ? 'Up to $kMaxAudienceMuids people.'
          : null,
      error: error,
      enabled: enabled,
      selected: [for (final o in selected) MuOption(o.id, o.title)],
      onChanged: (picked) => onChanged([
        for (final o in picked) ReferenceOption(id: o.id, title: o.label),
      ]),
      searchPaged: (query, pageIndex, after) async {
        final page = await ref
            .read(teamRepositoryProvider)
            .audienceOptions(type, query, pageIndex: pageIndex, after: after);
        return MuOptionPage(
          [for (final o in page.items) MuOption(o.id, o.title)],
          hasNext: page.hasNext,
          nextCursor: page.nextCursor,
        );
      },
    );
  }
}
