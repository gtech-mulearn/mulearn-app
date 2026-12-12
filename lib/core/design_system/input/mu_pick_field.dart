import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mulearn_app/core/design_system/input/mu_field_chrome.dart';
import 'package:mulearn_app/core/design_system/input/mu_icon_button.dart';
import 'package:mulearn_app/core/design_system/theme/mu_theme.dart';
import 'package:mulearn_app/core/design_system/tokens/mu_tokens.g.dart';

/// A field that opens a picker (a date, a time): the kit's field frame with
/// the value, or [placeholder], in the box and [icon] at its end. It reads
/// as one button: the label, the value, then the error when there is one.
/// Tab reaches it, Enter or Space opens it, and a keyboard on it frames it
/// as a focused field.
///
/// With [onClear], a value can be taken away: a clear button stands in for
/// [icon] while there is one, the next stop after the field, and screen
/// readers get a [clearLabel] action on the field.
class MuPickField extends StatefulWidget {
  /// A field for [label] showing [value]; [onTap] opens the picker.
  const MuPickField({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
    this.placeholder = 'Pick',
    this.error,
    this.onClear,
    this.clearLabel = 'Clear',
    super.key,
  });

  /// Above the box.
  final String label;

  /// What is picked, as people read it; null shows [placeholder].
  final String? value;

  /// In quiet ink while nothing is picked.
  final String placeholder;

  /// At the end of the box: a calendar, a clock.
  final IconData icon;

  /// Opens the picker.
  final VoidCallback onTap;

  /// How to fix the value; turns the box red.
  final String? error;

  /// Takes the value away; null offers no way to.
  final VoidCallback? onClear;

  /// What clearing does ("Clear follow-up date").
  final String clearLabel;

  @override
  State<MuPickField> createState() => _MuPickFieldState();
}

class _MuPickFieldState extends State<MuPickField> {
  final FocusNode _node = FocusNode(debugLabel: 'MuPickField');

  // A keyboard is on the field or on its clear button.
  bool _highlight = false;

  @override
  void initState() {
    super.initState();
    // Focus moving between the field and its clear button changes which
    // one is framed.
    _node.addListener(_onFocusMoved);
  }

  void _onFocusMoved() => setState(() {});

  @override
  void dispose() {
    _node
      ..removeListener(_onFocusMoved)
      ..dispose();
    super.dispose();
  }

  void _clear() {
    widget.onClear?.call();
    // The button goes with the value, so the keyboard comes back to the
    // field.
    _node.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final value = widget.value;
    final shown = value ?? widget.placeholder;
    final error = widget.error;
    final canClear = value != null && widget.onClear != null;
    return Semantics(
      button: true,
      // The frame's own error live region is excluded below, so the field
      // itself is announced when an error appears.
      liveRegion: error != null && error.isNotEmpty,
      label: [
        widget.label,
        shown,
        // A placeholder that already says what to do isn't read twice.
        if (error != null && error.isNotEmpty && error != shown) error,
      ].join(', '),
      excludeSemantics: true,
      onTap: widget.onTap,
      customSemanticsActions: canClear
          ? {CustomSemanticsAction(label: widget.clearLabel): _clear}
          : null,
      child: FocusableActionDetector(
        focusNode: _node,
        onShowFocusHighlight: (v) => setState(() => _highlight = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => widget.onTap(),
          ),
        },
        child: MuFieldChrome(
          label: widget.label,
          error: error,
          // Only while the keyboard is on the field itself: on its clear
          // button, the button's ring shows instead.
          focused: _highlight && _node.hasPrimaryFocus,
          onTap: widget.onTap,
          trailing: canClear
              ? MuIconButton(
                  icon: LucideIcons.x,
                  tooltip: widget.clearLabel,
                  variant: MuIconButtonVariant.sunk,
                  onPressed: _clear,
                )
              : SizedBox.square(
                  dimension: MuSizes.touchMin,
                  child: Icon(widget.icon, size: 20, color: c.ink3),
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
      ),
    );
  }
}
