import 'package:flutter/material.dart';
import '../core/colors.dart';

class LineGraphPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final paint = Paint()
      ..strokeWidth = 2
      ..color = AppColors.blue;

    final data = [0.7, 0.5, 0.6, 0.3, 0.4];

    final path = Path();

    for (int i = 0; i < data.length; i++) {
      final x = s.width * i / (data.length - 1);
      final y = s.height * data[i];

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    c.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}