import 'package:flutter/material.dart';

class FadeSlideIn extends StatelessWidget {
  final AnimationController controller;
  final double delay;
  final double duration;
  final Offset slideFrom;
  final double slideDistance;
  final Curve curve;
  final Widget child;

  const FadeSlideIn({
    super.key,
    required this.controller,
    required this.delay,
    required this.duration,
    this.slideFrom = const Offset(-1, 0),
    this.slideDistance = 40.0,
    this.curve = Curves.easeOutCubic,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final end = (delay + duration).clamp(0.0, 1.0);
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final t = CurvedAnimation(
          parent: controller,
          curve: Interval(delay, end, curve: curve),
        ).value;
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: slideFrom * slideDistance * (1.0 - t),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
