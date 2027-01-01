import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// The filters of a list, above it: "All", then a chip for each of [values],
/// in a row that scrolls sideways.
class FilterChips<T extends Object> extends StatelessWidget {
  const FilterChips({
    required this.values,
    required this.labelOf,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<T> values;
  final String Function(T value) labelOf;

  /// Null is "All".
  final T? selected;
  final ValueChanged<T?> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.fromLTRB(
      MuSpacing.space5,
      MuSpacing.space3,
      MuSpacing.space5,
      MuSpacing.space2,
    ),
    child: Row(
      spacing: MuSpacing.space2,
      children: [
        for (final value in [null, ...values])
          MuFilterChip(
            label: value == null ? 'All' : labelOf(value),
            selected: value == selected,
            onTap: () => onSelected(value),
          ),
      ],
    ),
  );
}
