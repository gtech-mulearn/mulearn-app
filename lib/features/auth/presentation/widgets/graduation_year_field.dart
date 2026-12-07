import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/utils/clock.dart';

/// "Year of passing" for a college, on the learner and mentor sign-up forms.
///
/// Any year from [first] to [last] is accepted, a past one too (#204).
/// Someone who has already passed out joins as alumni: the backend works
/// that out from the year, and on the learner form a help line says so.
class GraduationYearField extends ConsumerWidget {
  const GraduationYearField({
    required this.controller,
    this.enabled = true,
    this.alumniNote = true,
    super.key,
  });

  final TextEditingController controller;
  final bool enabled;

  /// Whether a past year shows the alumni help line. Off for mentors, who
  /// aren't joining as students.
  final bool alumniNote;

  /// The earliest year accepted.
  static const first = 2000;

  /// The latest year accepted.
  static const last = 2040;

  /// Null for a year from [first] to [last], else how to fix it.
  static String? validate(String? value) {
    final year = int.tryParse(value?.trim() ?? '');
    return year == null || year < first || year > last
        ? 'Enter a year from $first to $last.'
        : null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!alumniNote) return _field(null);
    final thisYear = ref.watch(clockProvider)().year;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final year = int.tryParse(value.text.trim());
        final passed =
            year != null && validate(value.text) == null && year < thisYear;
        return _field(
          passed
              ? "This year has passed, so you'll be listed as alumni."
              : null,
        );
      },
    );
  }

  MuTextField _field(String? help) => MuTextField(
    label: 'Year of passing',
    hint: 'e.g. 2027',
    help: help,
    controller: controller,
    enabled: enabled,
    keyboardType: TextInputType.number,
    maxLength: 4,
    validator: validate,
  );
}
