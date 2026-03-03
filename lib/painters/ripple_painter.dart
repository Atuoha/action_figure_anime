import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../models/gnome_model.dart';

class RipplePainter extends CustomPainter {
  final RippleStyle style;
  final double animValue;
  final double burstValue;
  final Color color;

  RipplePainter({
    required this.style,
    required this.animValue,
    required this.burstValue,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    switch (style) {
      case RippleStyle.flame:
        _paintFlame(canvas, size);
        break;
      case RippleStyle.ice:
        _paintIce(canvas, size);
        break;
      case RippleStyle.fire:
        _paintFire(canvas, size);
        break;
      case RippleStyle.poison:
        _paintPoison(canvas, size);
        break;
    }
    _paintTransitionBurst(canvas, size);
  }

  void _paintTransitionBurst(Canvas canvas, Size size) {
    if (burstValue <= 0 || burstValue >= 1) return;
    final center = Offset(size.width / 2, size.height * 0.55);
    final maxR = size.width * 1.6;

    final paint = Paint()..style = PaintingStyle.stroke;

    final r1 = _easeOut(burstValue) * maxR;
    final o1 = (1.0 - burstValue) * 0.45;
    paint.strokeWidth = 2.5;
    paint.color = Colors.white.withOpacity(o1);
    canvas.drawCircle(center, r1, paint);

    final t2 = (burstValue * 1.3 - 0.15).clamp(0.0, 1.0);
    final r2 = _easeOut(t2) * maxR * 0.75;
    final o2 = (1.0 - t2) * 0.25;
    paint.strokeWidth = 1.5;
    paint.color = Colors.white.withOpacity(o2);
    canvas.drawCircle(center, r2, paint);

    final t3 = (burstValue * 1.5 - 0.3).clamp(0.0, 1.0);
    if (t3 > 0) {
      final glowR = _easeOut(t3) * maxR * 0.5;
      final glowO = (1.0 - t3) * 0.12;
      final glowPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(glowO),
            Colors.white.withOpacity(0.0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: glowR));
      canvas.drawCircle(center, glowR, glowPaint);
    }
  }

  void _paintFlame(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.62);
    final maxR = size.width * 1.0;

    final ringPaint = Paint()..style = PaintingStyle.stroke;

    const ringCount = 6;
    for (int i = 0; i < ringCount; i++) {
      final phase = (animValue + i / ringCount) % 1.0;
      final eased = _easeInOut(phase);
      final radius = eased * maxR;
      final opacity = (1.0 - phase) * 0.20;
      final strokeW = (1.0 - phase) * 2.0 + 0.5;

      ringPaint.color = Colors.white.withOpacity(opacity);
      ringPaint.strokeWidth = strokeW;

      canvas.drawPath(
        _wobblyCircle(
          center: center,
          radius: radius,
          amplitude: radius * 0.022,
          frequency: 7,
          phaseShift: animValue * math.pi * 3 + i * 0.9,
        ),
        ringPaint,
      );
    }

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.10),
          Colors.white.withOpacity(0.0),
        ],
        stops: const [0.0, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: size.width * 0.35));
    canvas.drawCircle(center, size.width * 0.35, glowPaint);

    final particlePaint = Paint()..style = PaintingStyle.fill;
    const particles = [
      [0.35, 0.4, 0.0], [0.65, 0.35, 0.15], [0.45, 0.55, 0.3],
      [0.55, 0.7, 0.45], [0.3, 0.65, 0.6], [0.7, 0.5, 0.75],
      [0.5, 0.3, 0.85], [0.4, 0.75, 0.95],
    ];
    for (final p in particles) {
      final phase = (animValue * 1.2 + p[2]) % 1.0;
      final brightness = math.sin(phase * math.pi).clamp(0.0, 1.0);
      final drift = math.sin(phase * math.pi * 2) * 12;
      final x = p[0] * size.width + drift;
      final y = p[1] * size.height - phase * 40;
      particlePaint.color = Colors.white.withOpacity(brightness * 0.30);
      canvas.drawCircle(Offset(x, y), 2.0 + brightness * 2.5, particlePaint);
    }
  }

  void _paintIce(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final crystalPaint = Paint()..style = PaintingStyle.stroke;

    const hexCount = 4;
    for (int i = 0; i < hexCount; i++) {
      final phase = (animValue * 0.8 + i / hexCount) % 1.0;
      final scale = _easeOut(phase) * size.width * 0.9;
      final opacity = (1.0 - phase) * 0.22;

      crystalPaint.color = Colors.white.withOpacity(opacity);
      crystalPaint.strokeWidth = 0.7;

      canvas.drawPath(_regularPolygon(center, scale, 6, -math.pi / 6), crystalPaint);

      if (scale > 15) {
        crystalPaint.color = Colors.white.withOpacity(opacity * 0.55);
        canvas.drawPath(_regularPolygon(center, scale * 0.58, 6, math.pi / 6), crystalPaint);
      }

      if (scale > 30) {
        crystalPaint.strokeWidth = 0.4;
        crystalPaint.color = Colors.white.withOpacity(opacity * 0.35);
        for (int j = 0; j < 6; j++) {
          final angle = j / 6 * 2 * math.pi - math.pi / 6;
          canvas.drawLine(
            center,
            Offset(center.dx + scale * math.cos(angle),
                center.dy + scale * math.sin(angle)),
            crystalPaint,
          );
        }
      }
    }

    const sparklePos = [
      [0.12, 0.12], [0.88, 0.10], [0.06, 0.52],
      [0.94, 0.55], [0.25, 0.90], [0.75, 0.88],
      [0.50, 0.05], [0.50, 0.96],
    ];
    final sparkPaint = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < sparklePos.length; i++) {
      final p = sparklePos[i];
      final phase = (animValue * 1.4 + i * 0.14) % 1.0;
      final brightness = math.sin(phase * math.pi).clamp(0.0, 1.0);
      sparkPaint.color = Colors.white.withOpacity(brightness * 0.45);
      final r = 1.5 + brightness * 3.0;
      final cx = p[0] * size.width;
      final cy = p[1] * size.height;
      canvas.drawCircle(Offset(cx, cy), r, sparkPaint);
      if (brightness > 0.5) {
        final crossPaint = Paint()
          ..color = Colors.white.withOpacity((brightness - 0.5) * 0.5)
          ..strokeWidth = 0.8;
        final armLen = r * 2.5;
        canvas.drawLine(Offset(cx - armLen, cy), Offset(cx + armLen, cy), crossPaint);
        canvas.drawLine(Offset(cx, cy - armLen), Offset(cx, cy + armLen), crossPaint);
      }
    }
  }

  void _paintFire(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height * 1.05);

    final spikePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const lineCount = 22;
    for (int i = 0; i < lineCount; i++) {
      final frac = i / (lineCount - 1);
      final angle = math.pi / 8 + frac * (7 * math.pi / 8 - math.pi / 8);
      final heightMult = math.sin(frac * math.pi);

      for (int j = 0; j < 3; j++) {
        final speed = 1.6 + j * 0.3;
        final phase = (animValue * speed + i * 0.045 + j * 0.22) % 1.0;
        final maxLen = size.height * 0.55 * (0.35 + 0.65 * heightMult);
        final len = maxLen * (0.2 + 0.8 * (1 - phase));
        final opacity = (1 - phase) * (0.18 - j * 0.04);

        spikePaint.color = Colors.white.withOpacity(opacity.clamp(0, 1));
        spikePaint.strokeWidth = 0.7 + (1 - phase) * (1.8 - j * 0.4);

        canvas.drawLine(
          origin,
          Offset(
            origin.dx + len * math.cos(angle),
            origin.dy + len * math.sin(angle),
          ),
          spikePaint,
        );
      }
    }

    final basePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.14),
          Colors.white.withOpacity(0.0),
        ],
      ).createShader(
          Rect.fromCircle(center: origin, radius: size.height * 0.45));
    canvas.drawCircle(origin, size.height * 0.45, basePaint);
  }

  void _paintPoison(Canvas canvas, Size size) {
    final wavePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const waveCount = 5;
    for (int w = 0; w < waveCount; w++) {
      final wFrac = w / (waveCount - 1);
      final baseY = size.height * (0.12 + wFrac * 0.68);
      final opacity = 0.10 + 0.08 * math.sin(wFrac * math.pi);
      final speed = 0.7 + wFrac * 0.5;
      final amp = size.height * (0.035 + 0.025 * (1 - wFrac));
      final freq = 1.1 + wFrac * 0.9;

      wavePaint.color = Colors.white.withOpacity(opacity);
      wavePaint.strokeWidth = 0.7 + (1 - wFrac) * 0.5;

      final path = Path();
      const steps = 140;
      for (int i = 0; i <= steps; i++) {
        final t = i / steps;
        final x = t * size.width;
        final y = baseY
            + amp * math.sin(t * freq * 2 * math.pi + animValue * speed * 2 * math.pi)
            + amp * 0.45 * math.sin(t * freq * 1.6 * 2 * math.pi - animValue * speed * 1.4 * 2 * math.pi)
            + amp * 0.2 * math.cos(t * freq * 2.4 * 2 * math.pi + animValue * speed * 0.8 * 2 * math.pi);
        if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
      }
      canvas.drawPath(path, wavePaint);
    }

    const orbData = [
      [0.12, 0.22, 24.0, 0.0, 0.85],
      [0.82, 0.38, 17.0, 0.22, 1.1],
      [0.43, 0.72, 30.0, 0.48, 0.72],
      [0.74, 0.15, 14.0, 0.68, 1.25],
      [0.22, 0.62, 20.0, 0.32, 0.95],
      [0.58, 0.85, 13.0, 0.78, 1.05],
    ];
    final orbPaint = Paint()..style = PaintingStyle.fill;
    for (final orb in orbData) {
      final phase = (animValue * orb[4] + orb[3]) % 1.0;
      final x = orb[0] * size.width + math.sin(phase * 2 * math.pi) * 14;
      final y = orb[1] * size.height + math.cos(phase * 2 * math.pi + 0.9) * 18;
      final r = orb[2] * (0.72 + 0.28 * math.sin(phase * 2 * math.pi));
      final opacity = 0.06 + 0.06 * math.sin(phase * math.pi * 2).abs();
      orbPaint.color = Colors.white.withOpacity(opacity);
      canvas.drawCircle(Offset(x, y), r, orbPaint);
    }
  }

  Path _wobblyCircle({
    required Offset center,
    required double radius,
    required double amplitude,
    required int frequency,
    required double phaseShift,
  }) {
    if (radius <= 0) return Path();
    final path = Path();
    const steps = 90;
    for (int i = 0; i <= steps; i++) {
      final angle = i / steps * 2 * math.pi;
      final wobble = amplitude * math.sin(angle * frequency + phaseShift);
      final r = radius + wobble;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    path.close();
    return path;
  }

  Path _regularPolygon(Offset center, double radius, int sides,
      [double startAngle = 0]) {
    if (radius <= 0) return Path();
    final path = Path();
    for (int i = 0; i < sides; i++) {
      final angle = startAngle + i / sides * 2 * math.pi;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    path.close();
    return path;
  }

  double _easeOut(double t) => 1 - math.pow(1 - t, 2).toDouble();
  double _easeInOut(double t) =>
      t < 0.5 ? 2 * t * t : 1 - math.pow(-2 * t + 2, 2).toDouble() / 2;

  @override
  bool shouldRepaint(RipplePainter old) =>
      old.animValue != animValue ||
          old.burstValue != burstValue ||
          old.style != style;
}
