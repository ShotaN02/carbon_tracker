import 'package:flutter/material.dart';

class EarthBadge extends StatelessWidget {
  final double size;

  const EarthBadge({
    super.key,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Colors.white,
            Colors.grey.shade500,
            Colors.black,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.18 * 255).round()),
            blurRadius: 8,
          ),
        ],
      ),
    );
  }
}