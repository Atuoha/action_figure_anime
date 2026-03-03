import 'package:flutter/material.dart';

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
