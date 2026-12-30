import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// For a page that closes itself once its work is done: a saved form, a
/// deleted item. By then another page may lie on top, opened from a
/// notification say. Going back would close that one and leave this page
/// behind it, so it waits and closes when it is on top again.
mixin ClosesWhenDone<T extends StatefulWidget> on State<T> {
  /// Set while waiting: what to close with.
  ({String orGoTo, Object? result})? _waiting;

  /// Goes back with [result] for whoever pushed this page, or to [orGoTo]
  /// when it was opened by a link.
  void closePage({required String orGoTo, Object? result}) {
    final onTop = ModalRoute.isCurrentOf(context) ?? true;
    if (!onTop) {
      _waiting = (orGoTo: orGoTo, result: result);
      return;
    }
    context.canPop() ? context.pop(result) : context.go(orGoTo);
  }

  /// Also runs when a page on top closes.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final waiting = _waiting;
    if (waiting == null) return;
    _waiting = null;
    // Routes can't change while widgets build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) closePage(orGoTo: waiting.orGoTo, result: waiting.result);
    });
  }
}
