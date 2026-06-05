import 'package:flutter/material.dart';

class DonutTotal extends StatelessWidget {
  final Map<String, double> data;
  final IconData Function(String) iconBuilder;
  final Color Function(String) colorBuilder;

  const DonutTotal({
    super.key,
    required this.data,
    required this.iconBuilder,
    required this.colorBuilder,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Text("No data for this month");
    }

    return Column(
      children: data.entries.map((entry) {
        final category = entry.key;
        final value = entry.value;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Icon(
                iconBuilder(category),
                color: colorBuilder(category),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(category)),
              Text("${value.toStringAsFixed(1)} KG"),
            ],
          ),
        );
      }).toList(),
    );
  }
}