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
          String defaultImg = 'https://tse3.mm.bing.net/th/id/OIP.-gymMKaj3o4z4DoAnkBqzQHaHa?r=0&pid=ImgDet&w=191&h=191&c=7&o=7&rm=3';
          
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
          String createdAt = userData['createdAt']??2020;
if (userData['createdAt'] != null) {
  if (userData['createdAt'] is Timestamp) {
    DateTime date = (userData['createdAt'] as Timestamp).toDate();
    createdAt = date.year.toString();
  } else {
    createdAt = userData['createdAt'].toString();
  }
}
          String profileImg = (userData['profileImg'] != null && userData['profileImg'].toString().trim().isNotEmpty)? userData['profileImg']: defaultImg;
          String height = userData['height'] != null ? "${userData['height']} cm" : "0";
          String weight = userData['weight'] != null ? "${userData['weight']} kg" : "0 lbs";
          String chairType = userData['chairType'] ?? 'no type';
          String currentstreak = userData['currentstreak'] != null ? "${userData['currentstreak']} Days" :'0 days';
          String sittingHours = userData['sittingHoursPerDay'] != null 
              ? "${userData['sittingHoursPerDay']}h" 
              : "0h";
          
          bool backProblemBool = userData['hasBackProblem'] ?? false;
          String backProblem = backProblemBool ? "Yes" : "No";

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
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
                      backgroundImage: NetworkImage(profileImg)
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
                    Icon(Icons.verified, color: Color(0xFF52B788), size: 20),
                    Text(
                      " Member Since ",
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 20),
                    ),
                    Text(
                      createdAt,
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 20),
                    )
                  ],
                ),
                const SizedBox(height: 10),

                // Edit Profile Button
                MaterialButton(
                  onPressed: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfileScreen(userId: widget.userId),));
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

                // Stats Cards
                 Row(
                  children: [
                    StatCard(
                      icon: Icons.local_fire_department_outlined,
                      title: 'Current\nStreak',
                      value: currentstreak,
                      subtitle: 'Keep it up!',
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
                      Divider(color: Colors.grey.shade300, thickness: 1, height: 20),

                      MetricTile(title: 'Weight', value: weight),
                      Divider(color: Colors.grey.shade300, thickness: 1, height: 20),

                      MetricTile(title: 'Chair Type', value: chairType),
                      Divider(color: Colors.grey.shade300, thickness: 1, height: 20),

                      MetricTile(title: 'Hours of sitting per day', value: sittingHours),
                      Divider(color: Colors.grey.shade300, thickness: 1, height: 20),

                      MetricTile(title: 'suffers from a back problem?', value: backProblem),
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

class StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16.0),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  size: 22,
                  color: const Color(0xFF334155),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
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