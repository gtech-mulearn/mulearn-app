import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/input/mu_field_chrome.dart';
import 'package:mulearn_app/core/design_system/input/mu_filter_chip.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// One of a few short choices in a form, as chips under a label: they can
/// all be seen at once, where a picker would hide them. Help or an error
/// goes below, as for the other fields.
class MuChipField<T extends Object> extends StatelessWidget {
  /// A choice between [values].
  const MuChipField({
    required this.label,
    required this.values,
    required this.labelOf,
    required this.selected,
    required this.onChanged,
    this.help,
    this.error,
    super.key,
  });

  /// Label above the chips.
  final String label;

  /// The choices, in order.
  final List<T> values;

  /// A choice's text.
  final String Function(T value) labelOf;

  /// The choice that is made; null while there is none.
  final T? selected;

  /// Called with the tapped choice. Null switches the chips off.
  final ValueChanged<T>? onChanged;

  /// Help under the chips, hidden while [error] shows.
  final String? help;

  /// What is wrong with the choice, or with having none.
  final String? error;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final onChanged = this.onChanged;
    return Opacity(
      opacity: onChanged == null ? MuOpacity.disabled : 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: mu.text.label.copyWith(color: mu.colors.ink2)),
          // The chips' touch area is taller than they are: that is the gap.
          Wrap(
            spacing: MuSpacing.space2,
            children: [
              for (final value in values)
                MuFilterChip(
                  label: labelOf(value),
                  selected: value == selected,
                  onTap: onChanged == null ? null : () => onChanged(value),
                ),
            ],
          ),
          MuFieldNote(help: help, error: error),
        ],
      ),
    );
  }
}
