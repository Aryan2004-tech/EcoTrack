import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'analytics_screen.dart';
import 'environment_screen.dart';
import 'journey_screen.dart';
import 'profile_screen.dart';

class BottomNavScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggle;

  const BottomNavScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggle,
  });

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        isDarkMode: widget.isDarkMode,
      ),

      const AnalyticsScreen(),

      const EnvironmentScreen(),

      const JourneyScreen(),

      ProfileScreen(
        isDarkMode: widget.isDarkMode,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        backgroundColor: const Color(0xFF0F2027),

        selectedItemColor: Colors.greenAccent,

        unselectedItemColor: Colors.white70,

        selectedFontSize: 11,

        unselectedFontSize: 10,

        iconSize: 22,

        elevation: 8,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.analytics_outlined),
            activeIcon: Icon(Icons.analytics),
            label: "Analytics",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.public_outlined),
            activeIcon: Icon(Icons.public),
            label: "Environment",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.local_fire_department_outlined),
            activeIcon: Icon(Icons.local_fire_department),
            label: "Journey",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}