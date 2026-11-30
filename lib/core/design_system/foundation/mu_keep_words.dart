import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Never lets [child] (text) break inside a word or a number. When its longest
/// one is wider than the space, the whole text is laid out that wide and
/// drawn smaller to fit; otherwise nothing changes.
///
/// A render object rather than a `LayoutBuilder`, so it also works where rows
/// are sized to their tallest child (`IntrinsicHeight`).
class MuKeepWords extends SingleChildRenderObjectWidget {
  /// Keeps the words of [child] whole.
  const MuKeepWords({required Widget super.child, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderKeepWords();
}

class _RenderKeepWords extends RenderProxyBox {
  /// How much the child is drawn smaller; 1 when it fits as it is.
  double _scale = 1;

  /// The scale for [width] and the width the child then needs.
  (double, double) _fitting(double width) {
    final longest = child!.getMinIntrinsicWidth(double.infinity);
    if (!width.isFinite || width <= 0 || longest <= width) return (1, width);
    // Half a pixel spare, so rounding can't push the last letter down.
    final needed = longest + 0.5;
    return (width / needed, needed);
  }

  BoxConstraints _childConstraints(
    BoxConstraints c,
    double scale,
    double need,
  ) {
    if (scale == 1) return c;
    return BoxConstraints(
      minWidth: math.min(c.minWidth / scale, need),
      maxWidth: need,
      maxHeight: c.maxHeight / scale,
    );
  }

  @override
  void performLayout() {
    final (scale, need) = _fitting(constraints.maxWidth);
    _scale = scale;
    child!.layout(
      _childConstraints(constraints, scale, need),
      parentUsesSize: true,
    );
    size = constraints.constrain(child!.size * scale);
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final (scale, need) = _fitting(constraints.maxWidth);
    final inner = child!.getDryLayout(
      _childConstraints(constraints, scale, need),
    );
    return constraints.constrain(inner * scale);
  }

  @override
  double computeMinIntrinsicHeight(double width) {
    final (scale, need) = _fitting(width);
    return child!.getMinIntrinsicHeight(need) * scale;
  }

  @override
  double computeMaxIntrinsicHeight(double width) {
    final (scale, need) = _fitting(width);
    return child!.getMaxIntrinsicHeight(need) * scale;
  }

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) {
    final inner = child!.getDistanceToActualBaseline(baseline);
    return inner == null ? null : inner * _scale;
  }

  Matrix4 get _transform => Matrix4.diagonal3Values(_scale, _scale, 1);

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_scale == 1) {
      layer = null;
      super.paint(context, offset);
      return;
    }
    layer = context.pushTransform(
      needsCompositing,
      offset,
      _transform,
      (inner, o) => inner.paintChild(child!, o),
      oldLayer: layer as TransformLayer?,
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    transform.multiply(_transform);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      result.addWithPaintTransform(
        transform: _transform,
        position: position,
        hitTest: (inner, p) => child!.hitTest(inner, position: p),
      );
}
