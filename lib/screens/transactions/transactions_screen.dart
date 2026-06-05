import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/colors.dart';
import '../../widgets/header.dart';
import '../../widgets/small_caps.dart';
import '../../widgets/app_shell.dart';
import '../../widgets/transaction_tile.dart';

import '../../services/firestore_service.dart';
import 'create_edit_activity_screen.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final firestoreService = FirestoreService();

  String mode = 'none'; // none | edit | delete

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.blue,
        child: const Icon(Icons.menu),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) {
              return SafeArea(
                child: Wrap(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.add),
                      title: const Text("Add Activity"),
                      onTap: () {
                        Navigator.pop(context);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const CreateEditActivityScreen(),
                          ),
                        );
                      },
                    ),

                    ListTile(
                      leading: const Icon(Icons.edit),
                      title: const Text("Edit Mode"),
                      onTap: () {
                        setState(() => mode = 'edit');
                        Navigator.pop(context);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Tap an item to edit"),
                          ),
                        );
                      },
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      title: const Text("Delete Mode"),
                      onTap: () {
                        setState(() => mode = 'delete');
                        Navigator.pop(context);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Tap an item to delete"),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),

      body: AppShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 18),

            const Header(title: 'TRANSACTIONS'),

            const SizedBox(height: 20),

            const Divider(
              thickness: 2,
              color: Colors.black,
            ),

            const SizedBox(height: 8),

            const SmallCaps('RECENT ACTIVITIES'),

            const SizedBox(height: 12),

            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: firestoreService.getActivities(),
                builder: (context, snapshot) {

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No activities found"));
                  }

                  final docs = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final doc = docs[index];
                      final data = doc.data() as Map<String, dynamic>;

                      final category = data['category'] ?? '';
                      final activity = data['activityName'] ?? '';
                      final amount = (data['amount'] ?? 0).toString();
                      final carbon = (data['carbonKg'] ?? 0).toString();

                      final amountLabel =
                          category == 'Transport'
                              ? '$amount KM'
                              : '$amount KG';

                      return GestureDetector(
                        onTap: () {
                          if (mode == 'none') {
                            showModalBottomSheet(
                              context: context,
                              builder: (_) {
                                return SafeArea(
                                  child: Wrap(
                                    children: [
                                      ListTile(
                                        leading: const Icon(Icons.edit),
                                        title: const Text('Edit Activity'),
                                        onTap: () {
                                          Navigator.pop(context);

                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  CreateEditActivityScreen(
                                                documentId: doc.id,
                                                existingCategory: category,
                                                existingActivity: activity,
                                                existingAmount: amount,
                                                existingCarbon: carbon,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      ListTile(
                                        leading: const Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                        title: const Text('Delete Activity'),
                                        onTap: () async {
                                          Navigator.pop(context);
                                          await firestoreService
                                              .deleteActivity(doc.id);
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          }

                          if (mode == 'edit') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CreateEditActivityScreen(
                                  documentId: doc.id,
                                  existingCategory: category,
                                  existingActivity: activity,
                                  existingAmount: amount,
                                  existingCarbon: carbon,
                                ),
                              ),
                            );
                          }

                          if (mode == 'delete') {
                            firestoreService.deleteActivity(doc.id);
                          }
                        },

                        child: TransactionTile(
                          icon: getCategoryIcon(category),
                          color: getCategoryColor(category),
                          title: activity.toUpperCase(),
                          sub: category,
                          kg: '$carbon KG CO₂',
                          money: amountLabel,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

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
      default:
        return AppColors.green;
    }
  }
}