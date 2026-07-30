import 'package:flutter/material.dart';
import 'package:sitfit/constants/app_colors.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({Key? key}) : super(key: key);

  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.menu, color: Color(0xFF1E2A38), size: 24),
        Row(
          children: [
            const Text(
              'SITFIT',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.shade50, // قيمة غير ثابتة (تُحسب وقت التشغيل)
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade200, width: 0.5), // قيمة غير ثابتة أيضاً
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [ // تم إزالة const من هنا لتجنب خطأ الـ const context
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'CONNECTED',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // صورة البروفايل الافتراضية
        const CircleAvatar(
          radius: 16,
          backgroundColor: Color(0xFFE2E8F0),
          child: Icon(
            Icons.person,
            size: 18,
            color: Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}