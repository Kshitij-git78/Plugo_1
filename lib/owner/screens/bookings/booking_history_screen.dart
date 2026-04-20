import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class BookingHistoryScreen extends StatelessWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking History"),
        backgroundColor: AppColors.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            title: Text("User A"),
            subtitle: Text("Completed"),
          ),
          ListTile(
            title: Text("User B"),
            subtitle: Text("Cancelled"),
          ),
        ],
      ),
    );
  }
}