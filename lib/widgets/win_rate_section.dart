import 'package:flutter/material.dart';
import '../models/gnome_model.dart';
import 'animation_helpers.dart';

class WinRateSection extends StatelessWidget {
  final GnomeModel gnome;
  final AnimationController controller;

  const WinRateSection({super.key, required this.gnome, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FadeSlideIn(
          controller: controller,
          delay: 0.52,
          duration: 0.22,
          slideFrom: const Offset(0, 1),
          slideDistance: 20,
          child: Text(
            'Win rate',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: gnome.textColor.withOpacity(0.70),
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 2),
        CountUpText(
          controller: controller,
          delay: 0.58,
          duration: 0.32,
          target: gnome.winRate,
          suffix: '%',
          style: TextStyle(
            fontSize: 58,
            fontWeight: FontWeight.w900,
            color: gnome.textColor,
            height: 1.0,
            letterSpacing: -2.0,
          ),
        ),
        const SizedBox(height: 6),
        FadeSlideIn(
          controller: controller,
          delay: 0.70,
          duration: 0.22,
          slideFrom: const Offset(0, 1),
          slideDistance: 15,
          child: Icon(
            gnome.characterIcon,
            color: gnome.textColor.withOpacity(0.55),
            size: 20,
          ),
        ),
      ],
    );
  }
}
