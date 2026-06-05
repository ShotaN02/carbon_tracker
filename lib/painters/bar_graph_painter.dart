import 'package:flutter/material.dart';

class BarGraphPainter extends CustomPainter {
  final List<double> data;

  BarGraphPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    // your existing drawing logic stays the same
  }

  @override
  bool shouldRepaint(covariant BarGraphPainter oldDelegate) {
    return oldDelegate.data != data;
  }
}