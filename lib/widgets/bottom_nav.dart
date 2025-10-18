import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final String activeTab;
  final Function(String) onTabChange;
  const BottomNav({super.key, required this.activeTab, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: activeTab == 'home' ? 0 : 1,
      selectedItemColor: const Color(0xFF4CA9FF),
      onTap: (index) => onTabChange(index == 0 ? 'home' : 'history'),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
      ],
    );
  }
}
