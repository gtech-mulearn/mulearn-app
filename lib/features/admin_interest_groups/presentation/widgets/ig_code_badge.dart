import 'package:flutter/widgets.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// An Interest Group's code on its category colour, leading its rows and
/// its page. Decoration only: the row or heading says the name.
class IgCodeBadge extends StatelessWidget {
  const IgCodeBadge({
    required this.code,
    required this.category,
    this.size = MuSizes.avatarMd,
    super.key,
  });

  final String code;

  /// The backend's category (`coder`, `maker`, …).
  final String category;
  final double size;

  @override
  Widget build(BuildContext context) {
    final mu = context.mu;
    final c = mu.colors;
    final short = code.length > 4 ? code.substring(0, 4) : code;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: MuSpacing.space1),
        decoration: BoxDecoration(
          color: MuTones.forIgCategory(c, IgCategory.parse(category)),
          // The IG sticker's silhouette, one sharp "peel" corner, so it
          // reads as an Interest Group as it does on the learner screens.
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(MuRadii.control),
            topRight: Radius.circular(MuRadii.control),
            bottomRight: Radius.circular(MuRadii.control),
            bottomLeft: Radius.circular(MuRadii.tag),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            short.isEmpty ? 'IG' : short.toUpperCase(),
            maxLines: 1,
            style: mu.text.code.copyWith(
              color: c.inkPrint,
              fontSize: size * 0.3,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
