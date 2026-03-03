import 'package:flutter/material.dart';
import 'dart:math' as math;

class AvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.6);
    final cx = size.width / 2;
    final cy = size.height / 2;
    canvas.drawCircle(Offset(cx, cy - size.height * 0.1), size.width * 0.18, paint);
    final bodyPath = Path();
    bodyPath.addArc(
      Rect.fromCenter(center: Offset(cx, cy + size.height * 0.2),
          width: size.width * 0.55, height: size.height * 0.35),
      0, math.pi,
    );
    canvas.drawPath(bodyPath, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
