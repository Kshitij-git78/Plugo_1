import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class SlotManagementScreen extends StatelessWidget {
  const SlotManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Slots"),
        backgroundColor: AppColors.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _slot("10:00 AM - 11:00 AM", true),
          _slot("11:00 AM - 12:00 PM", false),
        ],
      ),
    );
  }

  Widget _slot(String time, bool available) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(time),
          Switch(value: available, onChanged: (v) {}),
        ],
      ),
    );
  }
}