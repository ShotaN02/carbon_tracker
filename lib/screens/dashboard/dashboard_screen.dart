import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../../core/colors.dart';
import '../../widgets/header.dart';
import '../../widgets/small_caps.dart';
import '../../widgets/pill.dart';
import '../../widgets/category_icon.dart';
import '../../widgets/earth_badge.dart';
import '../../widgets/app_shell.dart';
import '../../painters/line_graph_painter.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // =========================
  // SAFE DOUBLE CONVERTER
  // =========================
  double safeDouble(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0;
  }

  DateTime startOfMonth(DateTime d) =>
      DateTime(d.year, d.month, 1);

  DateTime startOfNextMonth(DateTime d) =>
      DateTime(d.year, d.month + 1, 1);

  double sumCarbon(
    List<QueryDocumentSnapshot> docs,
    DateTime start,
    DateTime end,
  ) {
    double total = 0;

    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>;

      final ts = (data['timestamp'] as Timestamp).toDate();
      final carbon = safeDouble(data['carbonKg']);

      if (ts.isAfter(start) && ts.isBefore(end)) {
        total += carbon;
      }
    }

    return total;
  }

  Map<String, double> categoryTotals(
    List<QueryDocumentSnapshot> docs,
  ) {
    Map<String, double> map = {};

    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>;

      final cat = data['category'] ?? 'Unknown';
      final carbon = safeDouble(data['carbonKg']);

      map[cat] = (map[cat] ?? 0) + carbon;
    }

    return map;
  }

  // =========================
  // CATEGORY ICONS
  // =========================
  IconData getCategoryIcon(String category) {
    switch (category) {
      case 'Transport':
        return Icons.directions_car;

      case 'Food & Drink':
        return Icons.restaurant;

      case 'Shopping':
        return Icons.shopping_bag;

      case 'Energy':
        return Icons.bolt;

      case 'Waste':
        return Icons.delete;

      default:
        return Icons.eco;
    }
  }

  Color getCategoryColor(String category) {
    switch (category) {
      case 'Transport':
        return AppColors.grey;

      case 'Food & Drink':
        return AppColors.orange;

      case 'Shopping':
        return AppColors.purple;

      case 'Energy':
        return AppColors.yellow;

      case 'Waste':
        return AppColors.green;

      default:
        return AppColors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('activities')
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final docs = snapshot.data!.docs;
        final now = DateTime.now();

        final thisMonthStart =
            startOfMonth(now);
        final thisMonthEnd =
            startOfNextMonth(now);

        final lastMonthStart =
            startOfMonth(DateTime(now.year, now.month - 1));
        final lastMonthEnd = thisMonthStart;

        final thisMonthCarbon =
            sumCarbon(docs, thisMonthStart, thisMonthEnd);

        final lastMonthCarbon =
            sumCarbon(docs, lastMonthStart, lastMonthEnd);

        final spent = thisMonthCarbon * 0.80;

        // =========================
        // CHANGE TEXT LOGIC
        // =========================
        String changeText;
        Color changeColor;

        if (lastMonthCarbon == 0) {
          changeText = 'NEW ACTIVITY THIS MONTH';
          changeColor = Colors.grey;
        } else {
          final percentChange =
              ((thisMonthCarbon - lastMonthCarbon) /
                      lastMonthCarbon) *
                  100;

          changeText =
              '${percentChange >= 0 ? "↑" : "↓"} '
              '${percentChange.abs().toStringAsFixed(1)}% FROM LAST MONTH';

          changeColor =
              percentChange <= 0
                  ? AppColors.green
                  : Colors.red;
        }

        // =========================
        // TOP CATEGORY
        // =========================
        final categories = categoryTotals(docs);

        String topCategory = "None";
        double max = 0;

        categories.forEach((key, value) {
          if (value > max) {
            max = value;
            topCategory = key;
          }
        });

        return AppShell(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Header(title: 'COMMONS'),

                const SizedBox(height: 22),

                Center(
                  child: Text(
                    'Welcome back!\nToday is ${DateFormat('EEEE, MMM d').format(now)}',
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 14),

                const Center(child: EarthBadge(size: 76)),

                const SizedBox(height: 24),

                const SmallCaps('EMISSIONS THIS MONTH'),

                Row(
                  children: [
                    Text(
                      thisMonthCarbon.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: AppColors.blue,
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      'KG',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: AppColors.blue,
                      ),
                    ),
                    const Spacer(),
                    Pill(
                      text: changeText,
                      color: changeColor,
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Text(
                  'RM ${spent.toStringAsFixed(2)} SPENT',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 185,
                  child: CustomPaint(
                    painter: LineGraphPainter(),
                  ),
                ),

                const SizedBox(height: 20),

                // =========================
                // TOP CARBON DRIVER (FIXED)
                // =========================
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const SmallCaps(
                                'TOP CARBON DRIVER'),
                            const SizedBox(height: 8),
                            Text(
                              topCategory == "None"
                                  ? "No activity recorded this month."
                                  : "Your highest emission category this month is $topCategory.",
                            ),
                          ],
                        ),
                      ),

                      CategoryIcon(
                        icon: getCategoryIcon(topCategory),
                        color: getCategoryColor(topCategory),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}