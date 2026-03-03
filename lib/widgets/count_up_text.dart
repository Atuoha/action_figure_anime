import 'package:flutter/material.dart';

class CountUpText extends StatelessWidget {
  final AnimationController controller;
  final double delay;
  final double duration;
  final int target;
  final String suffix;
  final TextStyle style;

  const CountUpText({
    super.key,
    required this.controller,
    required this.delay,
    required this.duration,
    required this.target,
    this.suffix = '%',
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final end = (delay + duration).clamp(0.0, 1.0);
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = CurvedAnimation(
          parent: controller,
          curve: Interval(delay, end, curve: Curves.easeOutCubic),
        ).value;
        final displayValue = (target * t).round();
        return Opacity(
          opacity: (t * 2.5).clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, (1 - (t * 1.5).clamp(0.0, 1.0)) * 30),
            child: Text('$displayValue$suffix', style: style),
          ),
        );
      },
    );
  }
}
