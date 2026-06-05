import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String title;

  const Header({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.notifications_none,
          size: 24,
        ),

        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              letterSpacing: -.2,
            ),
          ),
        ),

        const Icon(
          Icons.person_pin,
          size: 24,
        ),
      ],
    );
  }
}