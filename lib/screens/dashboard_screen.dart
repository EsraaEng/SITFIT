import 'package:flutter/material.dart';
import 'package:sitfit/constants/app_colors.dart';
import 'package:sitfit/screens/challanges.dart';
import 'package:sitfit/screens/editprofile.dart';
import 'package:sitfit/screens/stretching.dart';
import 'live_monitoring_screen.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/today_session_card.dart';
import '../widgets/weekly_alignment_card.dart';
import '../widgets/ai_insight_card.dart';
import '../widgets/dashboard_actions_row.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
//edit
import'stretching.dart';
import 'challanges.dart';
import 'profile.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _username = "username";
  double _sittingHours = 0;
  bool _chronicBackProblems = false;

  Future<void> _loadUserData() async {
    try {
      final user = _auth.currentUser;

      if (user == null) return;

      final doc = await _firestore.collection('usersdata').doc(user.uid).get();

      if (doc.exists) {
        setState(() {
          _username = doc['username'] ?? "username";
          _sittingHours = (doc['sittingHours'] ?? 0).toDouble();
          _chronicBackProblems = doc['chronicBackProblems'] ?? false;
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. الشريط العلوي
              const DashboardHeader(),

              const SizedBox(height: 24),

              // 2. رسالة الترحيب
              Text(
                'Good Morning, $_username',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Your posture is looking strong today. Let's keep that alignment steady through your morning focused blocks.",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 20),

              // 3. كارد جلسة اليوم
              TodaySessionCard(
                sittingHours: _sittingHours,
              ),

              const SizedBox(height: 16),

              // 4. كارد التوافق الأسبوعي
              WeeklyAlignmentCard(sittingHours: _sittingHours),

              const SizedBox(height: 16),

              // 5. كارد الذكاء الاصطناعي
              AiInsightCard(
                chronicBackProblems: _chronicBackProblems,
              ),

              const SizedBox(height: 16),

              // 6. الأزرار الثنائية (Calibrate & History)
              const DashboardActionsRow(),

              const SizedBox(height: 20),

              // 7. زر بدء المراقبة
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,MaterialPageRoute(
                        builder: (context) => const LiveMonitoringScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.play_arrow_rounded, color: Colors.white, size: 20),
                      SizedBox(width: 6),
                      Text(
                        'START MONITORING',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      // 8. شريط التنقل السفلي
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 1) {
            // صفحة التمارين (Stretches)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => StretchesScreen(),
              ),
            );
          } else if (index == 2) {
            // صفحة التحديات (Challenges)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChallengesScreen(),
              ),
            );
          } else if (index == 3) {
            // صفحة البروفايل (Profile)
            Navigator.push(
              context,
              MaterialPageRoute(
            
                builder: (context) =>profile(userId: _auth.currentUser!.uid,  ),
              ),
            );
          } else {
            setState(() {
              _currentIndex = index;
            });
          }
        },
      ),
    );
  }
}