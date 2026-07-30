import 'package:flutter/material.dart';
import 'package:sitfit/constants/app_colors.dart';

class ActiveSessionTimerCard extends StatelessWidget {
  const ActiveSessionTimerCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 210,
          height: 210,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(
              color: AppColors.success.withOpacity(0.3),
              width: 5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.success.withOpacity(0.12),
                blurRadius: 20,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.accessibility_new_rounded,
                color: AppColors.success,
                size: 28,
              ),
              SizedBox(height: 6),
              Text(
                'CORRECT POSTURE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 1.0,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '01:24:15',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.0),
          child: Text(
            'Maintain your current position. SITFIT is actively monitoring your spinal alignment.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}