import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../models/gnome_model.dart';

class GnomePlaceholder extends StatelessWidget {
  final GnomeModel gnome;

  const GnomePlaceholder({super.key, required this.gnome});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GnomePainter(gnome: gnome),
    );
  }
}

class GnomePainter extends CustomPainter {
  final GnomeModel gnome;

  const GnomePainter({required this.gnome});

  @override
  void paint(Canvas canvas, Size size) {
    final bodyColor = gnome.textColor.withOpacity(0.85);
    final shadowColor = Colors.black.withOpacity(0.20);
    final cx = size.width / 2;
    final baseY = size.height * 0.82;
    final s = size.height * 0.38;

    final fill = Paint()..style = PaintingStyle.fill;
    final shadow = Paint()
      ..color = shadowColor
      ..style = PaintingStyle.fill;

    void drawRect(Offset center, double w, double h,
        {double radius = 6, Color? color}) {
      final rect = Rect.fromCenter(center: center, width: w, height: h);
      final rr = RRect.fromRectAndRadius(rect, Radius.circular(radius));
      fill.color = color ?? bodyColor;
      canvas.drawRRect(rr, fill);
    }

    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(cx + s * 0.06, baseY + s * 0.06),
          width: s * 0.65,
          height: s * 0.12),
      shadow,
    );

    drawRect(Offset(cx - s * 0.14, baseY),
        s * 0.20, s * 0.14, radius: 4,
        color: gnome.accentColor.withOpacity(0.9));
    drawRect(Offset(cx + s * 0.14, baseY),
        s * 0.20, s * 0.14, radius: 4,
        color: gnome.accentColor.withOpacity(0.9));

    drawRect(Offset(cx - s * 0.14, baseY - s * 0.22),
        s * 0.19, s * 0.30, radius: 4);
    drawRect(Offset(cx + s * 0.14, baseY - s * 0.22),
        s * 0.19, s * 0.30, radius: 4);

    drawRect(Offset(cx, baseY - s * 0.60), s * 0.50, s * 0.46, radius: 7);

    canvas.save();
    canvas.translate(cx - s * 0.42, baseY - s * 0.55);
    canvas.rotate(-0.1);
    drawRect(Offset.zero, s * 0.23, s * 0.35, radius: 5,
        color: gnome.accentColor.withOpacity(0.95));
    fill.color = gnome.textColor.withOpacity(0.4);
    canvas.drawCircle(Offset.zero, s * 0.07, fill);
    canvas.restore();

    canvas.save();
    canvas.translate(cx + s * 0.35, baseY - s * 0.52);
    canvas.rotate(-math.pi / 4.5);
    drawRect(Offset(0, -s * 0.38), s * 0.075, s * 0.72, radius: 2,
        color: Colors.white.withOpacity(0.75));
    drawRect(Offset.zero, s * 0.24, s * 0.065, radius: 3,
        color: gnome.accentColor.withOpacity(0.9));
    canvas.restore();

    drawRect(Offset(cx, baseY - s * 1.04), s * 0.48, s * 0.46, radius: 6);

    fill.color = gnome.accentColor.withOpacity(0.55);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
            center: Offset(cx, baseY - s * 1.02),
            width: s * 0.30, height: s * 0.065),
        const Radius.circular(3),
      ),
      fill,
    );

    final plumePath = Path();
    plumePath.moveTo(cx - s * 0.08, baseY - s * 1.27);
    plumePath.lineTo(cx + s * 0.08, baseY - s * 1.27);
    plumePath.lineTo(cx + s * 0.04, baseY - s * 1.45);
    plumePath.lineTo(cx - s * 0.04, baseY - s * 1.45);
    plumePath.close();
    fill.color = gnome.accentColor.withOpacity(0.85);
    canvas.drawPath(plumePath, fill);

    fill.color = gnome.bgColor.withOpacity(0.8);
    canvas.drawCircle(Offset(cx - s * 0.10, baseY - s * 1.04), s * 0.04, fill);
    canvas.drawCircle(Offset(cx + s * 0.10, baseY - s * 1.04), s * 0.04, fill);
  }

  @override
  bool shouldRepaint(_) => false;
}
