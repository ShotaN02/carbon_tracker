import 'dart:math' as math;
import 'package:flutter/material.dart';

class DonutPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final rect = Offset.zero & s;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20;

    double start = -math.pi / 2;

    final segments = [0.3, 0.2, 0.25, 0.25];

    for (final v in segments) {
      paint.color = Colors.primaries[segments.indexOf(v) % 5];
      c.drawArc(rect.deflate(20), start, math.pi * 2 * v, false, paint);
      start += math.pi * 2 * v;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}