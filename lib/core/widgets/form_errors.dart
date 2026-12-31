import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';

/// For a form that shows what is wrong with a field under that field.
///
/// Each field gets `key: fieldKey(name)` and `error: errorOf(name)`, and
/// calls [clearError] when it changes. The names are the backend's, so its
/// refusals land under the right field too. The form builds all its fields at
/// once (a column that scrolls, not a lazy list): an error whose field isn't
/// on screen is a toast.
mixin FormErrors<W extends StatefulWidget> on State<W> {
  final _keys = <String, GlobalKey>{};
  Map<String, String> _errors = const {};

  /// The form's fields, from top to bottom.
  List<String> get fields;

  GlobalKey fieldKey(String field) => _keys.putIfAbsent(field, GlobalKey.new);

  /// The errors shown now, by their field.
  Map<String, String> get errors => _errors;

  String? errorOf(String field) => _errors[field];

  /// Puts [errors] under their fields, instead of those shown so far, and
  /// brings the first into view: the button stays on screen, the field may
  /// not. One without a field to stand under is a toast.
  ///
  /// With [inView], that part of the form comes into view instead: it has
  /// `key: fieldKey(inView)`, too.
  void showErrors(Map<String, String> errors, {String? inView}) {
    setState(() => _errors = errors);
    if (errors.isEmpty && inView == null) return;
    // A field can appear together with its error.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final first =
          inView ??
          fields
              .where((field) => errors.containsKey(field) && _isShown(field))
              .firstOrNull;
      if (first != null && _isShown(first)) _reveal(first);
      final homeless = errors.entries
          .where((entry) => !_isShown(entry.key))
          .firstOrNull;
      if (homeless != null) _toast(homeless.value);
    });
  }

  /// A field that changes is no longer wrong in the way it was.
  void clearError(String field) {
    if (!_errors.containsKey(field)) return;
    setState(() => _errors = {..._errors}..remove(field));
  }

  /// Shows why saving failed: under the fields it is about, and as a toast
  /// if there is more to it than that.
  void showFailure(Object error) {
    final byField = {
      if (error is ApiException)
        for (final MapEntry(:key, value: messages) in error.fieldErrors.entries)
          if (messages.isNotEmpty) key: messages.first,
    };
    showErrors(byField);
    final sentence = ApiException.messageFor(error);
    // Without a sentence of its own it repeats the first of the fields'.
    if (!byField.values.any(sentence.endsWith)) _toast(sentence);
  }

  void _toast(String message) =>
      MuToast.show(context, message: message, type: MuToastType.error);

  bool _isShown(String field) => _keys[field]?.currentContext != null;

  void _reveal(String field) {
    unawaited(
      Scrollable.ensureVisible(
        _keys[field]!.currentContext!,
        alignment: 0.1,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 250),
      ),
    );
  }
}
