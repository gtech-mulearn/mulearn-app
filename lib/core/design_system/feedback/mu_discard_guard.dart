import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mulearn_app/core/design_system/feedback/mu_sheet.dart';

/// Asks "Discard your changes?" before leaving a form with unsaved changes,
/// however the person leaves: the back button, Android's back gesture, the
/// swipe from the left edge on iOS, or dragging a sheet down or tapping
/// behind it. Without changes, leaving works as usual.
///
/// Put it around a screen's or a sheet's content. It counts as changed when
/// any of [controllers] reads differently from when the guard was built, or
/// when [dirty] is true (for what isn't text: dates, chips, pickers). Build
/// it once the form has its starting values, so loaded data isn't taken for
/// an edit.
///
/// Saving and then closing with `Navigator.pop` or `context.pop()` doesn't
/// ask: only leaving through a back action does. While [saving], back
/// actions do nothing at all: a confirmation opened then would be what the
/// save's own `pop` closes, leaving the saved form open.
class MuDiscardGuard extends StatefulWidget {
  const MuDiscardGuard({
    required this.child,
    this.controllers = const [],
    this.dirty = false,
    this.saving = false,
    this.busy = false,
    super.key,
  });

  final List<TextEditingController> controllers;
  final bool dirty;

  /// A save is on its way: back actions wait for it.
  final bool saving;

  /// Something else that closes the form itself is on its way (a delete
  /// that carries on if the form goes): back actions never ask, so they
  /// can't open what its `pop` would close. With changes they wait for it;
  /// without, they leave as usual.
  final bool busy;
  final Widget child;

  @override
  State<MuDiscardGuard> createState() => _MuDiscardGuardState();
}

class _MuDiscardGuardState extends State<MuDiscardGuard> {
  /// Each field's text when the guard first saw it. A field added later
  /// (a new row) starts from its own text then; earlier fields keep theirs.
  final Map<TextEditingController, String> _baseline = {};
  bool _changed = false;
  bool _asking = false;

  /// The sheet frame around this guard, when there is one: it catches a
  /// drag anywhere on the sheet, grabber included.
  ValueNotifier<VoidCallback?>? _sheetAsk;
  void _askFromSheet() {
    if (mounted) _askToLeave();
  }

  @override
  void initState() {
    super.initState();
    _watch(widget.controllers);
    _changed = _hasChanges;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sheetAsk = context
        .dependOnInheritedWidgetOfExactType<_SheetDragScope>()
        ?.ask;
  }

  /// Tells the sheet frame whether to ask, after this frame: the frame is
  /// above this guard, so it can't rebuild while this guard builds.
  void _syncSheet() {
    if (_sheetAsk == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ask = _sheetAsk;
      if (!mounted || ask == null) return;
      final want = _blocking ? _askFromSheet : null;
      if (ask.value != want) ask.value = want;
    });
  }

  @override
  void didUpdateWidget(MuDiscardGuard old) {
    super.didUpdateWidget(old);
    if (!_sameControllers(old.controllers, widget.controllers)) {
      for (final c in old.controllers) {
        c.removeListener(_onText);
      }
      _watch(widget.controllers);
    }
    _changed = _hasChanges;
  }

  @override
  void dispose() {
    for (final c in widget.controllers) {
      c.removeListener(_onText);
    }
    super.dispose();
  }

  void _watch(List<TextEditingController> controllers) {
    for (final c in controllers) {
      _baseline.putIfAbsent(c, () => c.text);
      c.addListener(_onText);
    }
  }

  static bool _sameControllers(
    List<TextEditingController> a,
    List<TextEditingController> b,
  ) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!identical(a[i], b[i])) return false;
    }
    return true;
  }

  bool get _hasChanges {
    if (widget.dirty) return true;
    for (final c in widget.controllers) {
      if (c.text != _baseline[c]) return true;
    }
    return false;
  }

  void _onText() {
    final changed = _hasChanges;
    if (changed != _changed) setState(() => _changed = changed);
  }

  /// Leaving is held: there are changes, or a save is on its way (even
  /// one whose fields were typed back to how they started).
  bool get _blocking => _changed || widget.saving;

  Future<void> _askToLeave() async {
    if (_asking || widget.saving || widget.busy) return;
    _asking = true;
    final discard = await confirmDiscardChanges(context);
    _asking = false;
    if (!discard || !mounted) return;
    final navigator = Navigator.of(context);
    // The first page (Android's back there leaves the app): leave the app.
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      await SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    // The wrapping depends only on the kind of route, never on [_changed],
    // so the form below keeps its state as changes come and go.
    _syncSheet();
    var child = widget.child;
    final route = ModalRoute.of(context);
    if (_sheetAsk != null) {
      // The sheet frame catches the drag down (see MuSheetDragGuard).
    } else if (route is PopupRoute) {
      // A sheet closes on a drag down without asking its route first, so
      // the drag is caught here (scrolling inside the sheet still wins).
      child = _DragToAsk(
        axis: Axis.vertical,
        enabled: _blocking,
        onAsk: _askToLeave,
        child: child,
      );
    } else if (route is PageRoute && _swipesBack(context)) {
      // While leaving would lose changes, iOS turns its edge swipe off;
      // this edge asks instead, when there's a page to go back to.
      child = Stack(
        fit: StackFit.passthrough,
        children: [
          child,
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: 20,
            child: _DragToAsk(
              axis: Axis.horizontal,
              enabled: _blocking && !route.isFirst,
              onAsk: _askToLeave,
              child: const SizedBox.expand(),
            ),
          ),
        ],
      );
    }
    return PopScope(
      canPop: !_changed && !widget.saving,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askToLeave();
      },
      child: child,
    );
  }

  static bool _swipesBack(BuildContext context) =>
      switch (Theme.of(context).platform) {
        TargetPlatform.iOS || TargetPlatform.macOS => true,
        _ => false,
      };
}

/// Put by `showMuSheet` around the whole sheet, grabber included. While a
/// [MuDiscardGuard] inside has unsaved changes, a drag down anywhere on the
/// sheet asks before closing it, instead of closing it straight away.
class MuSheetDragGuard extends StatefulWidget {
  const MuSheetDragGuard({
    required this.child,
    this.dismissible = true,
    super.key,
  });

  final Widget child;

  /// False for a sheet that doesn't close on a drag at all: a drag never
  /// asks to discard it either.
  final bool dismissible;

  @override
  State<MuSheetDragGuard> createState() => _MuSheetDragGuardState();
}

class _MuSheetDragGuardState extends State<MuSheetDragGuard> {
  final _ask = ValueNotifier<VoidCallback?>(null);

  @override
  void dispose() {
    _ask.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _SheetDragScope(
    ask: _ask,
    child: ValueListenableBuilder<VoidCallback?>(
      valueListenable: _ask,
      builder: (context, ask, child) => _DragToAsk(
        axis: Axis.vertical,
        enabled: ask != null && widget.dismissible,
        onAsk: () => ask?.call(),
        child: child!,
      ),
      child: widget.child,
    ),
  );
}

class _SheetDragScope extends InheritedWidget {
  const _SheetDragScope({required this.ask, required super.child});

  final ValueNotifier<VoidCallback?> ask;

  @override
  bool updateShouldNotify(_SheetDragScope old) => ask != old.ask;
}

/// Asks once a drag goes far or fast enough toward closing: rightward for
/// [Axis.horizontal] (the iOS back swipe), downward for [Axis.vertical] (a
/// sheet). Catches nothing while not [enabled].
class _DragToAsk extends StatefulWidget {
  const _DragToAsk({
    required this.axis,
    required this.enabled,
    required this.onAsk,
    required this.child,
  });

  final Axis axis;
  final bool enabled;
  final VoidCallback onAsk;
  final Widget child;

  @override
  State<_DragToAsk> createState() => _DragToAskState();
}

class _DragToAskState extends State<_DragToAsk> {
  double _distance = 0;

  void _start(DragStartDetails _) => _distance = 0;

  void _update(DragUpdateDetails d) => _distance += d.primaryDelta ?? 0;

  void _end(DragEndDetails d) {
    if (_distance > 60 || (d.primaryVelocity ?? 0) > 300) widget.onAsk();
  }

  @override
  Widget build(BuildContext context) {
    final on = widget.enabled;
    return widget.axis == Axis.horizontal
        ? GestureDetector(
            behavior: HitTestBehavior.translucent,
            onHorizontalDragStart: on ? _start : null,
            onHorizontalDragUpdate: on ? _update : null,
            onHorizontalDragEnd: on ? _end : null,
            child: widget.child,
          )
        : GestureDetector(
            behavior: HitTestBehavior.translucent,
            onVerticalDragStart: on ? _start : null,
            onVerticalDragUpdate: on ? _update : null,
            onVerticalDragEnd: on ? _end : null,
            child: widget.child,
          );
  }
}

/// "Discard your changes?": `true` when the person chooses Discard.
Future<bool> confirmDiscardChanges(BuildContext context) => showMuConfirm(
  context,
  title: 'Discard your changes?',
  body: "What you've changed here won't be saved.",
  confirmLabel: 'Discard',
  cancelLabel: 'Keep editing',
  destructive: true,
);
