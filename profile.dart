import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:sitfit/editprofile.dart';
import 'app_colors.dart';
import 'Firestore_services.dart';

class profile extends StatefulWidget {
  final String userId;
  const profile({super.key, required this.userId});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  final FirestoreServices firestoreService_p = FirestoreServices();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "SITFIT",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: firestoreService_p.getuserdata(userID: widget.userId),
        builder: (context, snapshot) {
          String defaultImg =
              'https://tse3.mm.bing.net/th/id/OIP.-gymMKaj3o4z4DoAnkBqzQHaHa?r=0&pid=ImgDet&w=191&h=191&c=7&o=7&rm=3';

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text("Profile data not found on Firebase"),
            );
          }
          var userData = snapshot.data!.data() as Map<String, dynamic>;

          String name = userData['name'] ?? 'User';
          String createdAt = userData['createdAt'] ?? '2020';
          if (userData['createdAt'] != null) {
            if (userData['createdAt'] is Timestamp) {
              DateTime date = (userData['createdAt'] as Timestamp).toDate();
              createdAt = date.year.toString();
            } else {
              createdAt = userData['createdAt'].toString();
            }
          }
          String profileImg = (userData['profileImg'] != null &&
                  userData['profileImg'].toString().trim().isNotEmpty)
              ? userData['profileImg']
              : defaultImg;
          String height =
              userData['height'] != null ? "${userData['height']} cm" : "0";
          String weight =
              userData['weight'] != null ? "${userData['weight']} kg" : "0 lbs";
          String chairType = userData['chairType'] ?? 'no type';
          
          String currentstreak = userData['currentstreak'] != null
              ? "${userData['currentstreak']} Days"
              : '0 Days';
              
          String sittingHours = userData['sittingHoursPerDay'] != null
              ? "${userData['sittingHoursPerDay']}h"
              : "0h";

          bool backProblemBool = userData['hasBackProblem'] ?? false;
          String backProblem = backProblemBool ? "Yes" : "No";

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 5.0,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 70,
                      backgroundImage: NetworkImage(profileImg),
                    ),
                  ),
                ),

                // Name
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    letterSpacing: 1.2,
                  ),
                ),

                // Member Since
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.verified,
                        color: Color(0xFF52B788), size: 20),
                    const Text(
                      " Member Since ",
                      style: TextStyle(
                          color: AppColors.textSecondary, fontSize: 20),
                    ),
                    Text(
                      createdAt,
                      style: const TextStyle(
                          color: AppColors.textSecondary, fontSize: 20),
                    )
                  ],
                ),
                const SizedBox(height: 10),

                // Edit Profile Button
                MaterialButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EditProfileScreen(userId: widget.userId),
                        ));
                  },
                  color: const Color(0xFF0A0F1D),
                  textColor: Colors.white,
                  minWidth: 150,
                  height: 40,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                  child: const Text(
                    'Edit Profile',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Stats Cards - تمرير القيمة القادمة من الفايربيس هنا
                Row(
                  children: [
                    Expanded(
                      child: StreakCard(
                        value: currentstreak,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Physical Matrix
                Container(
                  padding: const EdgeInsets.all(16.0),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Physical Matrix",
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      MetricTile(title: 'Height', value: height),
                      Divider(
                          color: Colors.grey.shade300,
                          thickness: 1,
                          height: 20),
                      MetricTile(title: 'Weight', value: weight),
                      Divider(
                          color: Colors.grey.shade300,
                          thickness: 1,
                          height: 20),
                      MetricTile(title: 'Chair Type', value: chairType),
                      Divider(
                          color: Colors.grey.shade300,
                          thickness: 1,
                          height: 20),
                      MetricTile(
                          title: 'Hours of sitting per day',
                          value: sittingHours),
                      Divider(
                          color: Colors.grey.shade300,
                          thickness: 1,
                          height: 20),
                      MetricTile(
                          title: 'suffers from a back problem?',
                          value: backProblem),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

class StreakCard extends StatefulWidget {
  final String value;

  const StreakCard({
    super.key,
    required this.value,
  });

  @override
  State<StreakCard> createState() => _StreakCardState();
}

class _StreakCardState extends State<StreakCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.5, end: 1.2), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 40),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const Color streakGold = Color(0xFFC9A20F);
  static const Color mainNavy = Color(0xFF0F172A);
  static const Color secondaryGrey = Color(0xFF64748B);
  static const Color subtleBorder = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(color: subtleBorder, width: 0.5),
            boxShadow: [
              BoxShadow(
                color: mainNavy.withOpacity(0.03),
                spreadRadius: 0,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: const Icon(
                      Icons.local_fire_department_outlined,
                      size: 35,
                      color: streakGold,
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  const Text(
                    'Current Streak',
                    style: TextStyle(
                      color: streakGold,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              
              // تعرض القيمة القادمة من Firestore
              Text(
                widget.value,
                style: const TextStyle(
                  color: mainNavy,
                  fontSize: 48.0,
                  fontWeight: FontWeight.w800,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                'Keep it up!',
                style: TextStyle(
                  color: secondaryGrey,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MetricTile extends StatelessWidget {
  final String title;
  final String value;

  const MetricTile({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF475569),
              fontWeight: FontWeight.w500,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF0F172A),
              ),
            ),
          )
        ],
      ),
    );
  }
}