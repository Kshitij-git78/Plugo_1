import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import 'add_station_screen.dart';
import 'edit_station_screen.dart';
import '../../widgets/cards/station_card.dart';

class StationListScreen extends StatefulWidget {
  const StationListScreen({super.key});

  @override
  State<StationListScreen> createState() => _StationListScreenState();
}

class _StationListScreenState extends State<StationListScreen> {
  List<Map<String, dynamic>> stations = [
    {"name": "Plugo Hub - MG Road", "price": "15", "active": true},
    {"name": "ChargePoint Central", "price": "12", "active": true},
  ];
  bool hasVisitedAddStation = false;

  void addStation(String name, String price) {
    setState(() {
      stations.add({"name": name, "price": price, "active": true});
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Station Added"),
        backgroundColor: const Color(0xFF1B5E20),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void deleteStation(int index) {
    setState(() => stations.removeAt(index));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Station Deleted"),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void updateStation(int index, String name, String price) {
    setState(() {
      stations[index]["name"] = name;
      stations[index]["price"] = price;
    });
  }

  void toggleStation(int index, bool value) {
    setState(() {
      stations[index]["active"] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      floatingActionButton: FloatingActionButton(
        backgroundColor: hasVisitedAddStation ? const Color(0xFFE8F5E9) : const Color(0xFF1B5E20),
        elevation: hasVisitedAddStation ? 4 : 6,
        onPressed: () async {
          setState(() {
            hasVisitedAddStation = true;
          });
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddStationScreen(onAdd: addStation),
            ),
          );
        },
        child: Icon(
          Icons.add,
          color: hasVisitedAddStation ? const Color(0xFF1B5E20) : Colors.white,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "My Stations",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Manage your charging stations",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.ev_station_outlined,
                      color: Color(0xFF1B5E20),
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 22,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search stations...",
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 15),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Station List
            Expanded(
              child: stations.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.ev_station_outlined,
                            size: 64,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "No stations added yet",
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Tap + to add your first station",
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: stations.length,
                      itemBuilder: (context, index) {
                        final s = stations[index];
                        return StationCard(
                          name: s["name"],
                          price: s["price"],
                          isActive: s["active"],
                          onDelete: () => deleteStation(index),
                          onEdit: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditStationScreen(
                                  station: s,
                                  onUpdate: (name, price) =>
                                      updateStation(index, name, price),
                                ),
                              ),
                            );
                          },
                          onToggle: (val) => toggleStation(index, val),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}