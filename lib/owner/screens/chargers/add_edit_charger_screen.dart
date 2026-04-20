import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../widgets/common/custom_button.dart';

class AddEditChargerScreen extends StatelessWidget {
  const AddEditChargerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Charger"),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Charger Type (CCS / Type 2)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              decoration: InputDecoration(
                labelText: "Price per kWh",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            CustomButton(
              text: "Save Charger",
              onPressed: () {},
            )
          ],
        ),
      ),
    );
  }
}