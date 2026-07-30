import 'package:flutter/material.dart';

class AppColors {
  // 1. اللون الأساسي (Primary Color):
  // يستخدم للأزرار الرئيسية (مثل زر Calculate)، أيقونات الحقول، وشريط التمرير النشط . , العناوين الرئيسيه
  // هو لون أزرق داكن جداً / كحلي.
  static const Color primary = Color(0xFF001F3F); 

  // 2. لون الخلفية العامة (Background Color):
  // اللون الرمادي الفاتح جداً المستخدم خلف كل العناصر.
  static const Color background = Color(0xFFF8F9FA);

  // 3. لون البطاقات والحاويات (Card/Container Color):
  // اللون الأبيض الصريح المستخدم في الكتل البيضاء التي تحتوي البيانات.
  static const Color cardBackground = Colors.white;


  // 5. لون النصوص الفرعية والوصفية (Secondary/Subtle Text Color):
  // يستخدم للنصوص الرمادية الصغيرة مثل "cm"، "kg"، "Daily Sitting Hours"، ووصف "Adjusts sensitivity...".
  static const Color secondaryText = Color(0xFF8D96A8); 

  // 6. لون التأكيد أو الحالة (Success/Alert Color):
  // اللون الأخضر المستخدم في النص "5 hrs" وأيقونة التعديل.
  static const Color success = Color(0xFF8FA87B); 
  
}