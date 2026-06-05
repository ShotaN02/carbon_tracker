import 'package:flutter/material.dart';
import 'category_icon.dart';

class TransactionTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String sub;
  final String kg;
  final String money;
  final String? tip;

  const TransactionTile({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.sub,
    required this.kg,
    required this.money,
    this.tip,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xFFE2DFDA))),
          ),
          child: Row(
            children: [
              CategoryIcon(icon: icon, color: color),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(sub),
                    if (tip != null)
                      Text(tip!, style: const TextStyle(fontSize: 11)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(kg),
                  Text(money),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}