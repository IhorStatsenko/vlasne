import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Vector rounded-square `V²` app logo rendered from a single theme-agnostic
/// SVG glyph tinted dynamically with the active theme's `ColorScheme`.
class VlasneLogo extends StatelessWidget {
  /// Creates a square [VlasneLogo] of logical width and height [size].
  const VlasneLogo({
    super.key,
    this.size = 40,
  });

  /// Logical width and height of the logo icon.
  final double size;

  /// Asset path for the transparent white `V²` glyph SVG.
  static const String assetPath = 'assets/images/vlasne_logo.svg';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      label: 'Vlasne',
      image: true,
      child: SizedBox(
        width: size,
        height: size,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(size * 0.24),
          ),
          child: SvgPicture.asset(
            assetPath,
            width: size,
            height: size,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              colorScheme.onPrimary,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
