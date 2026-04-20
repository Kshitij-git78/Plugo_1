import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import 'add_edit_charger_screen.dart';

class ChargerListScreen extends StatelessWidget {
  const ChargerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chargers"),
        backgroundColor: AppColors.primary,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditChargerScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _chargerCard("CCS Fast", "₹18/kWh", true),
          _chargerCard("Type 2", "₹12/kWh", false),
        ],
      ),
    );
  }

  Widget _chargerCard(String name, String price, bool enabled) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(price),
          ]),
          Switch(value: enabled, onChanged: (v) {}),
        ],
      ),
    );
  }
}