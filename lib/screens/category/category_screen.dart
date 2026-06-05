import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/colors.dart';
import '../../widgets/header.dart';
import '../../widgets/small_caps.dart';
import '../../widgets/app_shell.dart';
import '../../widgets/square_button.dart';
import '../../widgets/chips.dart';
import '../../widgets/earth_badge.dart';

import '../../painters/bar_graph_painter.dart';
import '../../widgets/donut_total.dart';

import '../../services/firestore_service.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final firestoreService = FirestoreService();

  int selectedMonth = DateTime.now().month;
  int selectedYear = DateTime.now().year;

  void nextMonth() {
    setState(() {
      if (selectedMonth == 12) {
        selectedMonth = 1;
        selectedYear++;
      } else {
        selectedMonth++;
      }
    });
  }

  void prevMonth() {
    setState(() {
      if (selectedMonth == 1) {
        selectedMonth = 12;
        selectedYear--;
      } else {
        selectedMonth--;
      }
    });
  }

  String monthName(int m) {
    const months = [
      "JAN","FEB","MAR","APR","MAY","JUN",
      "JUL","AUG","SEP","OCT","NOV","DEC"
    ];
    return months[m - 1];
  }

  // =========================
  // NORMALIZE CATEGORY
  // =========================
  String normalizeCategory(String c) {
    return c.trim().toLowerCase();
  }

  String displayCategory(String c) {
    switch (c.toLowerCase()) {
      case 'transport':
        return 'Transport';
      case 'food & drink':
        return 'Food & Drink';
      case 'shopping':
        return 'Shopping';
      case 'energy':
        return 'Energy';
      case 'waste':
        return 'Waste';
      default:
        return 'Unknown';
    }
  }

  IconData getIcon(String c) {
    switch (c.toLowerCase()) {
      case 'transport':
        return Icons.directions_car;
      case 'food & drink':
        return Icons.restaurant;
      case 'shopping':
        return Icons.shopping_bag;
      case 'energy':
        return Icons.bolt;
      case 'waste':
        return Icons.delete;
      default:
        return Icons.eco;
    }
  }

  Color getColor(String c) {
    switch (c.toLowerCase()) {
      case 'transport':
        return AppColors.grey;
      case 'food & drink':
        return AppColors.orange;
      case 'shopping':
        return AppColors.purple;
      case 'energy':
        return AppColors.yellow;
      case 'waste':
        return AppColors.green;
      default:
        return AppColors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getActivities(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          // =========================
          // TOTALS
          // =========================
          double totalEmission = 0;

          Map<String, double> categoryTotals = {};

          Map<int, double> monthlyTotals = {
            for (int i = 1; i <= 12; i++) i: 0.0
          };

          // =========================
          // FIRESTORE LOOP (FIXED)
          // =========================
          for (var doc in docs) {
            final data = doc.data() as Map<String, dynamic>;

            final rawCategory =
                data['category']?.toString() ?? 'unknown';

            final category = normalizeCategory(rawCategory);

            final carbon = double.tryParse(
                  (data['carbonKg'] ??
                          data['carbon'] ??
                          data['emission'] ??
                          0)
                      .toString(),
                ) ??
                0.0;

            final ts = data['date'];

            DateTime date;

            if (ts is Timestamp) {
              date = ts.toDate();
            } else if (ts is String) {
              date = DateTime.tryParse(ts) ?? DateTime.now();
            } else if (ts is int) {
              date = DateTime.fromMillisecondsSinceEpoch(ts);
            } else {
              date = DateTime.now();
            }

            // =========================
            // TOTAL EMISSION (ALL TIME)
            // =========================
            totalEmission += carbon;

            // =========================
            // CATEGORY TOTAL
            // =========================
            categoryTotals[category] =
                (categoryTotals[category] ?? 0) + carbon;

            // =========================
            // MONTHLY TOTAL
            // =========================
            monthlyTotals[date.month] =
                (monthlyTotals[date.month] ?? 0) + carbon;
          }

          // =========================
          // TOP CATEGORY
          // =========================
          String topCategory = 'unknown';
          double max = 0;

          categoryTotals.forEach((k, v) {
            if (v > max) {
              max = v;
              topCategory = k;
            }
          });

          final barData =
              List.generate(12, (i) => monthlyTotals[i + 1] ?? 0);

          // =========================
          // UI
          // =========================
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Header(title: 'EMISSIONS BY CATEGORY'),

                const SizedBox(height: 22),

                // MONTH UI (UNCHANGED)
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${monthName(selectedMonth)} $selectedYear',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: prevMonth,
                      child: const SquareButton(icon: Icons.chevron_left),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: nextMonth,
                      child: const SquareButton(icon: Icons.chevron_right),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                const SmallCaps('TOTAL EMISSIONS'),

                Row(
                  children: [
                    Text(
                      totalEmission.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text('KG'),
                    const Spacer(),
                    const EarthBadge(size: 64),
                  ],
                ),

                const SizedBox(height: 16),

                SizedBox(
                  height: 170,
                  child: CustomPaint(
                    painter: BarGraphPainter(barData),
                  ),
                ),

                const SizedBox(height: 20),

                const Divider(thickness: 2),

                const SmallCaps('CATEGORY BREAKDOWN'),

                const SizedBox(height: 20),

                // =========================
                // BREAKDOWN (NO DUPLICATION)
                // =========================
                Column(
                  children: categoryTotals.entries.map((e) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(getIcon(e.key),
                              color: getColor(e.key)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(displayCategory(e.key)),
                          ),
                          Text(
                            '${e.value.toStringAsFixed(1)} KG',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}