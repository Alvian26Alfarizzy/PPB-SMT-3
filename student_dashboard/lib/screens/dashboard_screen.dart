import 'package:flutter/material.dart';

import '../models/student.dart';
import 'courses_screen.dart';
import 'home_tab.dart';
import 'profile_screen.dart';

/// Root dashboard scaffold managing navigation tabs, counter, and favorite state.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int counter = 0;
  bool isFavorite = false;
  int selectedIndex = 0;

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  void decrementCounter() {
    setState(() {
      if (counter > 0) counter--;
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
    });
  }

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  void _showNotificationsSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return const Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Notifikasi',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF101828),
                ),
              ),
              SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: Color(0xFFDCEEFF),
                  child: Icon(Icons.assignment, color: Color(0xFF0866E8)),
                ),
                title: Text('Tugas Praktikum Student Dashboard'),
                subtitle: Text('Jangan lupa lengkapi NRP/NIM dan kelas Anda.'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCurrentTab() {
    switch (selectedIndex) {
      case 0:
        return HomeTab(
          student: defaultStudent,
          counter: counter,
          isFavorite: isFavorite,
          onToggleFavorite: toggleFavorite,
          onIncrement: incrementCounter,
          onDecrement: decrementCounter,
          onReset: resetCounter,
        );
      case 1:
        return const CoursesScreen();
      case 2:
        return ProfileScreen(
          student: defaultStudent,
          isFavorite: isFavorite,
          onToggleFavorite: toggleFavorite,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0866E8),
        foregroundColor: Colors.white,
        title: const Text(
          'Student Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: _showNotificationsSheet,
            tooltip: 'Notifikasi',
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SafeArea(
        child: _buildCurrentTab(),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
