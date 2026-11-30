import 'package:flutter/material.dart';

/// Card containing an interactive counter with decrement, increment, and reset buttons.
class InteractiveCounterCard extends StatelessWidget {
  final int counter;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onReset;

  const InteractiveCounterCard({
    super.key,
    required this.counter,
    required this.onDecrement,
    required this.onIncrement,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFE0E7F2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withValues(alpha: 0.06),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Interactive Counter',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            '$counter',
            style: const TextStyle(
              fontSize: 55,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0866E8),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _CounterButton(
                icon: Icons.remove,
                onPressed: onDecrement,
              ),
              _CounterButton(
                icon: Icons.add,
                onPressed: onIncrement,
              ),
              _CounterButton(
                icon: Icons.refresh,
                onPressed: onReset,
                backgroundColor: const Color(0xFFDCEEFF),
                iconColor: const Color(0xFF0866E8),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color iconColor;

  const _CounterButton({
    required this.icon,
    required this.onPressed,
    this.backgroundColor = const Color(0xFF0879F9),
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 75,
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: iconColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Icon(icon, size: 27),
      ),
    );
  }
}
