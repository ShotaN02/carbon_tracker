import 'package:flutter/material.dart';

class SmallCaps extends StatelessWidget {
  final String text;

  const SmallCaps(
    this.text, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        letterSpacing: .2,
      ),
    );
  }
}