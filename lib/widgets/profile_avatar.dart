import 'package:flutter/material.dart';
import 'dart:math' as math;

class ProfileAvatar extends StatelessWidget {
  final Color bgColor;

  const ProfileAvatar({super.key, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withOpacity(0.18),
        border: Border.all(color: Colors.white.withOpacity(0.35), width: 1.5),
      ),
      child: CustomPaint(painter: AvatarPainter()),
    );
  }
}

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
