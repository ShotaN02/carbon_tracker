import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../widgets/app_shell.dart';
import '../../services/firestore_service.dart';

class CreateEditActivityScreen extends StatefulWidget {
  final String? documentId;
  final String? existingCategory;
  final String? existingActivity;
  final String? existingAmount;
  final String? existingCarbon;

  const CreateEditActivityScreen({
    super.key,
    this.documentId,
    this.existingCategory,
    this.existingActivity,
    this.existingAmount,
    this.existingCarbon,
  });

  @override
  State<CreateEditActivityScreen> createState() =>
      _CreateEditActivityScreenState();
}

class _CreateEditActivityScreenState
    extends State<CreateEditActivityScreen> {
  final firestore = FirestoreService();

  late String category;
  late TextEditingController activityController;
  late TextEditingController amountController;
  late TextEditingController carbonController;

  @override
  void initState() {
    super.initState();

    category = widget.existingCategory ?? 'Transport';

    activityController =
        TextEditingController(text: widget.existingActivity ?? '');

    amountController =
        TextEditingController(text: widget.existingAmount ?? '');

    carbonController =
        TextEditingController(text: widget.existingCarbon ?? '');
  }

  InputDecoration input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create / Edit Activity'),
      ),
      body: AppShell(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ADD / EDIT CARBON ACTIVITY',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField(
                initialValue: category,
                items: const [
                  'Transport',
                  'Food & Drink',
                  'Shopping',
                  'Energy',
                  'Waste',
                ].map((e) {
                  return DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    category = val!;
                  });
                },
                decoration: input(
                  'Category',
                  Icons.category_outlined,
                ),
              ),

              const SizedBox(height: 14),

              TextField(
                controller: activityController,
                decoration: input(
                  'Activity name',
                  Icons.edit_outlined,
                ),
              ),

              const SizedBox(height: 14),

              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: input(
                  'Amount / distance / usage',
                  Icons.straighten,
                ),
              ),

              const SizedBox(height: 14),

              TextField(
                controller: carbonController,
                keyboardType: TextInputType.number,
                decoration: input(
                  'Estimated CO₂e (kg)',
                  Icons.cloud_outlined,
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton(
                  onPressed: () async {
                    final data = {
                      'category': category,
                      'activityName': activityController.text,
                      'amount': amountController.text,
                      'carbonKg': carbonController.text,
                      'timestamp':
                          FieldValue.serverTimestamp(),
                    };

                    if (widget.documentId == null) {
                      await firestore.addActivity(data);
                    } else {
                      await firestore.updateActivity(
                        widget.documentId!,
                        data,
                      );
                    }

                    Navigator.pop(context);
                  },
                  child: const Text('Save Activity'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}