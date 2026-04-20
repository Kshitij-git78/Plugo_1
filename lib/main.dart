import 'package:flutter/material.dart';
import 'owner/screens/auth/login_screen.dart';
import 'owner/screens/dashboard/dashboard_screen.dart';
import 'owner/screens/stations/station_list_screen.dart';
import 'owner/screens/bookings/booking_requests_screen.dart';
import 'owner/screens/profile/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // ❌ removed const here
      debugShowCheckedModeBanner: false,
      home: LoginScreen(), // OK now
    );
  }
}

class OwnerHome extends StatefulWidget {
  const OwnerHome({super.key});

  @override
  State<OwnerHome> createState() => _OwnerHomeState();
}

class _OwnerHomeState extends State<OwnerHome> {
  int index = 0;
  String userName = "Alex";

  void updateUserName(String newName) {
    print('DEBUG: Updating username from "$userName" to "$newName"');
    setState(() {
      userName = newName;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(key: ValueKey('dashboard_$userName'), userName: userName),
      const StationListScreen(),
      const BookingRequestsScreen(),
      ProfileScreen(
        key: ValueKey('profile_$userName'),
        userName: userName,
        onNameUpdated: updateUserName,
      ),
    ];

    return Scaffold(
      body: screens[index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, "Home", 0),
                _buildNavItem(Icons.ev_station_outlined, "Stations", 1),
                _buildNavItem(Icons.calendar_today_outlined, "Bookings", 2),
                _buildNavItem(Icons.person_outline, "Profile", 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int itemIndex) {
    final bool isSelected = index == itemIndex;
    return GestureDetector(
      onTap: () => setState(() => index = itemIndex),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFE8F5E9) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: isSelected ? const Color(0xFF1B5E20) : Colors.grey,
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? const Color(0xFF1B5E20) : Colors.grey,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}