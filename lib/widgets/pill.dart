import 'package:flutter/material.dart';

import '../core/colors.dart';

class Pill extends StatelessWidget {
  final String text;
  final Color color;
  final bool tall;

  const Pill({
    super.key,
    required this.text,
    required this.color,
    this.tall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 14,
        vertical: tall ? 13 : 8,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: color == Colors.white
            ? Border.all(color: AppColors.soft)
            : null,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}