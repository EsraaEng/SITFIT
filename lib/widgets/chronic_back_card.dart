import 'package:flutter/material.dart';

class ChronicBackCard extends StatelessWidget {
  final bool chronicBackProblems;
  final ValueChanged<bool> onChanged;

  const ChronicBackCard({
    Key? key,
    required this.chronicBackProblems,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Chronic back problems?', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E2A38))),
                SizedBox(height: 2),
                Text('Adjusts sensitivity of posture alerts', style: TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          Switch(
            value: chronicBackProblems,
            activeColor: const Color(0xFF8FA87B),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}