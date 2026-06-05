import 'package:flutter/material.dart';
import '../core/colors.dart';

class SquareButton extends StatelessWidget {
  final IconData icon;

  const SquareButton({
    super.key,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.soft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon),
    );
  }
}