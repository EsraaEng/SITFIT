import 'package:flutter/material.dart';
import 'package:sitfit/constants/app_colors.dart';

class AiInsightCard extends StatelessWidget {
  final bool chronicBackProblems;

  const AiInsightCard({
    Key? key,
    required this.chronicBackProblems,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.auto_awesome, color: Color(0xFF1E2A38), size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
             children: [
  const Text(
    'AI Insight',
    style: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.bold,
      color:AppColors.primary,
    ),
  ),
  const SizedBox(height: 2),
  Text(
    chronicBackProblems
        ? 'You reported chronic back problems. Focus on maintaining correct posture and take regular stretch breaks.'
        : 'Great! No chronic back problems were reported. Keep maintaining a healthy sitting posture.',
    style: const TextStyle(
      fontSize: 11,
      color: Colors.grey,
      height: 1.3,
    ),
  ),
],
            ),
          ),
        ],
      ),
    );
  }
}