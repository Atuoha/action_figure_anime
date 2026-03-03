import 'package:flutter/material.dart';

class ScaleBounceIn extends StatelessWidget {
  final AnimationController controller;
  final double delay;
  final double duration;
  final Curve curve;
  final Widget child;

  const ScaleBounceIn({
    super.key,
    required this.controller,
    required this.delay,
    required this.duration,
    this.curve = Curves.elasticOut,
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
        final scale = t.clamp(0.0, 1.5);
        return Opacity(
          opacity: (t * 3).clamp(0.0, 1.0),
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: child,
    );
  }
}
