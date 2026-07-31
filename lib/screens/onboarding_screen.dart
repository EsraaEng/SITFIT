import 'package:flutter/material.dart';
import 'package:sitfit/constants/app_colors.dart';
import 'dashboard_screen.dart';
import '../widgets/profile_header.dart';
import '../widgets/username_card.dart';
import '../widgets/chair_dropdown_card.dart';
import '../widgets/sitting_house_card.dart';
import '../widgets/chronic_back_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<String> _chairTypes = [
    'Ergonomic Office Chair',
    'Standard Home Chair',
    'Gaming Chair',
    'Dining / Kitchen Chair',
    'Standing Stool',
  ];

  String _selectedChair = 'Ergonomic Office Chair';
  double _sittingHours = 5.0;
  bool _chronicBackProblems = false;

  final TextEditingController _usernameController = TextEditingController(text: 'User123');
  final TextEditingController _heightController = TextEditingController(text: '175');
  final TextEditingController _weightController = TextEditingController(text: '70');
  final FirebaseAuth _auth = FirebaseAuth.instance;
final FirebaseFirestore _firestore = FirebaseFirestore.instance;

Future<void> _saveUserData() async {
  try {
    final user = _auth.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No user is currently logged in."),
        ),
      );
      return;
    }

    await _firestore.collection('usersdata').doc(user.uid).set({
      'username': _usernameController.text.trim(),
      'height': int.tryParse(_heightController.text) ?? 0,
      'weight': int.tryParse(_weightController.text) ?? 0,
      'chairType': _selectedChair,
      'sittingHours': _sittingHours,
      'chronicBackProblems': _chronicBackProblems,
      'email': user.email,
      'createdAt': FieldValue.serverTimestamp(),
    });

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardScreen(),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.toString()),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E2A38)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Personalize Your Profile',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. صورة البروفايل
              const ProfileHeader(),
              const SizedBox(height: 20),

              // 2. كارد اسم المستخدم
              UsernameCard(controller: _usernameController),
              const SizedBox(height: 16),

              // 3. صف الطول والوزن
              Row(
                children: [
                  Expanded(child: _buildInputField('Height', _heightController, 'cm')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildInputField('Weight', _weightController, 'kg')),
                ],
              ),
              const SizedBox(height: 16),

              // 4. قائمة اختيار الكرسي
              ChairDropdownCard(
                chairTypes: _chairTypes,
                selectedChair: _selectedChair,
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedChair = newValue!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // 5. كارد ساعات الجلوس
              SittingHoursCard(
                sittingHours: _sittingHours,
                onChanged: (value) {
                  setState(() {
                    _sittingHours = value;
                  });
                },
              ),
              const SizedBox(height: 16),

              // 6. كارد مشاكل الظهر المزمنة
              ChronicBackCard(
                chronicBackProblems: _chronicBackProblems,
                onChanged: (value) {
                  setState(() {
                    _chronicBackProblems = value;
                  });
                },
              ),
              const SizedBox(height: 24),

              // 7. زر الانتقال للـ Dashboard
              SizedBox(
                width: double.infinity,
                height: 50,child: ElevatedButton(
                onPressed: _saveUserData, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF001F3F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'Calculate My Risk',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ودجت حقل الإدخال المشترك
  Widget _buildInputField(String label, TextEditingController controller, String unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2A38),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2A38),
                  ),
                  decoration: const InputDecoration(border: InputBorder.none),
                ),
              ),
              Text(
                unit,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}