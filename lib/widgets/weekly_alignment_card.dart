import 'package:flutter/material.dart';
import 'package:sitfit/constants/app_colors.dart';

class WeeklyAlignmentCard extends StatelessWidget {
  final double sittingHours;

  const WeeklyAlignmentCard({
    Key? key,
    required this.sittingHours,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // استخدام Expanded هنا يمنع حدوث أي Overflow نهائياً
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Weekly Alignment',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E2A38),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Average daily correct posture hours',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                      overflow: TextOverflow.ellipsis, // لضمان عدم خروج النص لو الشاشة ضيقة جداً
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.trending_up, color: Color(0xFF8FA87B), size: 14),
                    SizedBox(width: 4),
                    Text(
                      'Improvement: +12%',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _DayItem(day: 'M', isSelected: false),
              _DayItem(day: 'T', isSelected: true),
              _DayItem(day: 'W', isSelected: false),
              _DayItem(day: 'T', isSelected: false),
              _DayItem(day: 'F', isSelected: false),
              _DayItem(day: 'S', isSelected: false),
              _DayItem(day: 'S', isSelected: false),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayItem extends StatelessWidget {
  final String day;
  final bool isSelected;

  const _DayItem({Key? key, required this.day, required this.isSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xFF1E2A38) : Colors.grey,
          ),
        ),
      ],
    );
  }
}