import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// For a page that closes itself once its work is done: a saved form, a
/// deleted item. By then another page may lie on top, opened from a
/// notification say. Going back would close that one and leave this page
/// behind it, so it waits and closes when it is on top again.
mixin ClosesWhenDone<T extends StatefulWidget> on State<T> {
  /// Set while waiting: where to go when there is nothing to go back to.
  String? _orGoTo;

  /// Goes back, or to [orGoTo] when this page was opened by a link.
  void closePage({required String orGoTo}) {
    final onTop = ModalRoute.isCurrentOf(context) ?? true;
    if (!onTop) {
      _orGoTo = orGoTo;
      return;
    }
    context.canPop() ? context.pop() : context.go(orGoTo);
  }

  /// Also runs when a page on top closes.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final orGoTo = _orGoTo;
    if (orGoTo == null) return;
    _orGoTo = null;
    // Routes can't change while widgets build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) closePage(orGoTo: orGoTo);
    });
  }
}
