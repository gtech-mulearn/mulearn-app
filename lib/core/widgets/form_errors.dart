import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';
import 'package:mulearn_app/core/network/api_exception.dart';

/// For a form that shows what is wrong with a field under that field.
///
/// Each field gets `key: fieldKey(name)` and `error: errorOf(name)`, and
/// calls [clearError] when it changes. The names are the backend's, so its
/// refusals land under the right field too. The form builds all its fields at
/// once (a column that scrolls, not a lazy list): one that isn't built can't
/// be brought into view.
mixin FormErrors<W extends StatefulWidget> on State<W> {
  final _keys = <String, GlobalKey>{};
  Map<String, String> _errors = const {};

  /// The form's fields, from top to bottom.
  List<String> get fields;

  GlobalKey fieldKey(String field) => _keys.putIfAbsent(field, GlobalKey.new);

  String? errorOf(String field) => _errors[field];

  /// Puts [errors] under their fields, instead of those shown so far, and
  /// brings the first into view: the button stays on screen, the field may
  /// not.
  void showErrors(Map<String, String> errors) {
    setState(() => _errors = errors);
    for (final field in fields) {
      if (errors.containsKey(field)) return revealField(field);
    }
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
    final shown = {
      for (final field in fields)
        if (byField[field] case final message?) field: message,
    };
    showErrors(shown);
    if (shown.isNotEmpty && shown.length == byField.length) return;
    final other = byField.entries
        .where((entry) => !shown.containsKey(entry.key))
        .firstOrNull;
    MuToast.show(
      context,
      message: other?.value ?? ApiException.messageFor(error),
      type: MuToastType.error,
    );
  }

  /// Scrolls to [field].
  void revealField(String field) {
    final target = _keys[field]?.currentContext;
    if (target == null) return;
    unawaited(
      Scrollable.ensureVisible(
        target,
        alignment: 0.1,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 250),
      ),
    );
  }
}
