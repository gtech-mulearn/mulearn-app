import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// A field that opens a picker (a date, a time): the kit's field frame with
/// the value (or [placeholder]) in the box and [icon] at the end. Reads as
/// one button: label, value, then the error when there is one.
class PickField extends StatelessWidget {
  const PickField({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
    this.placeholder = 'Pick',
    this.error,
    super.key,
  });

  final String label;

  /// What is picked; null shows [placeholder].
  final String? value;
  final String placeholder;
  final IconData icon;
  final VoidCallback onTap;

  /// How to fix the value; turns the box red.
  final String? error;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final shown = value ?? placeholder;
    return Semantics(
      button: true,
      label: [label, shown, ?error].join(', '),
      excludeSemantics: true,
      onTap: onTap,
      child: MuFieldChrome(
        label: label,
        error: error,
        onTap: onTap,
        trailing: SizedBox.square(
          dimension: MuSizes.touchMin,
          child: Icon(icon, size: 20, color: c.ink3),
        ),
        child: Text(
          shown,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: mu.text.body.copyWith(
            fontSize: 16,
            color: value == null ? c.ink3 : c.ink,
          ),
        ),
      ),
    );
  }
}
