import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Fades + slides a widget in from a directional offset.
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

/// Scales from 0 → 1 with an optional spring overshoot bounce.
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

/// Animates an integer count from 0 → [target] over the controller interval.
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

/// A floating up-down animation wrapper.
class FloatingWidget extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration period;

  const FloatingWidget({
    super.key,
    required this.child,
    this.amplitude = 8.0,
    this.period = const Duration(milliseconds: 2600),
  });

  @override
  State<FloatingWidget> createState() => _FloatingWidgetState();
}

class _FloatingWidgetState extends State<FloatingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _floatCtrl;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(vsync: this, duration: widget.period)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _floatCtrl,
      builder: (_, child) {
        final t = CurvedAnimation(
          parent: _floatCtrl,
          curve: Curves.easeInOut,
        ).value;
        final dy = -widget.amplitude + t * widget.amplitude * 2;
        // Subtle tilt as it bobs
        final tilt = (t - 0.5) * 0.015;
        return Transform(
          transform: Matrix4.identity()
            ..translate(0.0, dy)
            ..rotateZ(tilt),
          alignment: Alignment.center,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Page indicator dots.
class PageDots extends StatelessWidget {
  final int count;
  final int current;
  final Color activeColor;
  final Color inactiveColor;

  const PageDots({
    super.key,
    required this.count,
    required this.current,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final isActive = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 20 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive ? activeColor : inactiveColor,
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}