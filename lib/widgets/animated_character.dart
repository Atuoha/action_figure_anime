import 'package:flutter/material.dart';
import '../models/gnome_model.dart';
import 'animation_helpers.dart';
import 'gnome_placeholder.dart';

class AnimatedCharacter extends StatelessWidget {
  final GnomeModel gnome;
  final AnimationController entranceController;
  final double pageOffset;
  final int pageIndex;

  const AnimatedCharacter({
    super.key,
    required this.gnome,
    required this.entranceController,
    required this.pageOffset,
    required this.pageIndex,
  });

  @override
  Widget build(BuildContext context) {
    final charParallaxX = (pageOffset - pageIndex) * 55.0;

    return AnimatedBuilder(
      animation: entranceController,
      builder: (context, child) {
        final t = CurvedAnimation(
          parent: entranceController,
          curve: const Interval(0.08, 0.68, curve: Curves.easeOutBack),
        ).value;
        return Transform.translate(
          offset: Offset(charParallaxX, (1 - t) * 70),
          child: Transform.scale(
            scale: 0.72 + 0.28 * t,
            child: Opacity(
              opacity: (t * 1.5).clamp(0.0, 1.0),
              child: child,
            ),
          ),
        );
      },
      child: FloatingWidget(
        amplitude: 9,
        period: const Duration(milliseconds: 2800),
        child: Image.asset(
          gnome.imagePath,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => GnomePlaceholder(gnome: gnome),
        ),
      ),
    );
  }
}
