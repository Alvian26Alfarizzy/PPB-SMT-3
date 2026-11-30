import 'package:flutter/material.dart';

import '../models/learning_menu_item.dart';
import '../models/student.dart';
import '../widgets/interactive_counter_card.dart';
import '../widgets/learning_menu_card.dart';
import '../widgets/student_profile_card.dart';
import 'menu_detail_screen.dart';

/// Main Home tab displaying greeting, student profile, counter, and learning menu.
class HomeTab extends StatelessWidget {
  final Student student;
  final int counter;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;

  const HomeTab({
    super.key,
    required this.student,
    required this.counter,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hello, Dheva Alvian!',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF101828),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Welcome to Dashboard',
            style: TextStyle(
              fontSize: 17,
              color: Colors.blueGrey,
            ),
          ),
          const SizedBox(height: 25),
          StudentProfileCard(
            student: student,
            isFavorite: isFavorite,
            onToggleFavorite: onToggleFavorite,
          ),
          const SizedBox(height: 25),
          InteractiveCounterCard(
            counter: counter,
            onDecrement: onDecrement,
            onIncrement: onIncrement,
            onReset: onReset,
          ),
          const SizedBox(height: 28),
          const Text(
            'Learning Menu',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF101828),
            ),
          ),
          const SizedBox(height: 18),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.35,
            children: learningMenuItems.map((item) {
              return LearningMenuCard(
                item: item,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MenuDetailScreen(item: item),
                    ),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
