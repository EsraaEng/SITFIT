import 'package:flutter/material.dart';
import 'app_colors.dart';
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  
  bool isPushNotifications = true;
  bool isPostureAlerts = true;

  String selectedFrequency = 'Every 1 hour';
  String selectedLanguage = 'English (US)';

  @override
  Widget build(BuildContext context) {
    const Color activeGreen = AppColors.activeGreen; 
    const Color dropdownBgColor = Color(0xFFF1F5F9);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "SITFIT",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            const Text(
              "Settings",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "Manage your preferences and app experience.",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 20),

            
            _buildSectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(Icons.notifications_none, "Notifications"),
                  const SizedBox(height: 16),
                  
                 
                  _buildSwitchTile(
                    title: "Push Notifications",
                    subtitle: "Receive general app updates and tips.",
                    value: isPushNotifications,
                    activeColor: activeGreen,
                    onChanged: (val) => setState(() => isPushNotifications = val),
                  ),
                  const Divider(height: 24),
                 
                  _buildSwitchTile(
                    title: "Posture Alerts",
                    subtitle: "Get notified when you slouch.",
                    value: isPostureAlerts,
                    activeColor: activeGreen,
                    onChanged: (val) => setState(() => isPostureAlerts = val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            
            _buildSectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(Icons.tune, "Preferences"),
                  const SizedBox(height: 16),
                  
                  
                  const Text(
                    "Reminder Frequency",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "How often should we check in?",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    value: selectedFrequency,
                    items: ['Every 30 min', 'Every 1 hour', 'Every 2 hours'],
                    bgColor: dropdownBgColor,
                    onChanged: (val) => setState(() => selectedFrequency = val!),
                  ),
                  const SizedBox(height: 16),

                 
                  const Text(
                    "App Language",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    value: selectedLanguage,
                    items: ['English (US)', 'Arabic', 'Spanish'],
                    bgColor: dropdownBgColor,
                    onChanged: (val) => setState(() => selectedLanguage = val!),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            
            _buildSectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(Icons.help_outline, "Help & Onboarding"),
                  const SizedBox(height: 8),
                  Text(
                    "Need a refresher? Replay the setup guides.",
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 16),
                  
                  // أزرار الكروت الأفقية (App Purpose & Sensor Setup)
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildGuideCard(
                          icon: Icons.remove_red_eye_outlined,
                          title: "App Purpose",
                        ),
                        const SizedBox(width: 12),
                        _buildGuideCard(
                          icon: Icons.sensors,
                          title: "Sensor Setup",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // 4️⃣ Button: Log Out
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  // كود التسجيل خروج
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFE2E2), // لون أحمر فاتح جداً
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: const Icon(Icons.logout, color: Color(0xFFE53935), size: 20),
                label: const Text(
                  "Log Out",
                  style: TextStyle(
                    color: Color(0xFFE53935),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  
  Widget _buildSectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

 
  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.black87),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }


  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Color activeColor,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          activeColor: Colors.white,
          activeTrackColor: activeColor,
          onChanged: onChanged,
        ),
      ],
    );
  }


  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required Color bgColor,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          onChanged: onChanged,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
        ),
      ),
    );
  }

  
  Widget _buildGuideCard({required IconData icon, required String title}) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFC8E6C9),
            radius: 18,
            child: Icon(icon, color: const Color(0xFF2E7D32), size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}