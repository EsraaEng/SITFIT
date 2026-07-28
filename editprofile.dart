import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'Firestore_services.dart';

class EditProfileScreen extends StatefulWidget {
  final String userId;
  final String? initialProfileImg;

  const EditProfileScreen({
    super.key,
    required this.userId,
    this.initialProfileImg,
  });

  @override
  State<EditProfileScreen> createState() => EditProfileScreenState();
}

class EditProfileScreenState extends State<EditProfileScreen> {
  final FirestoreServices _firestoreService = FirestoreServices();

  final List<String> chairTypes = [
    'Office Chair',
    'Gaming Chair',
    'Wheelchair',
    'Ergonomic Chair',
    'Standard Chair',
  ];

  final List<String> problemcheck = [
    'Yes',
    'No',
  ];

  String? selectedChairType;
  String? selectedbackProblem;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController sittingHoursController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    heightController.dispose();
    weightController.dispose();
    sittingHoursController.dispose();
    super.dispose();
  }

  Future<void> _saveData() async {
    setState(() {
      isLoading = true;

    });

    try {
      await _firestoreService.updateUserData(
        userId: widget.userId,
        name: nameController.text.trim().isNotEmpty ? nameController.text.trim() : null,
        height: heightController.text.isNotEmpty ? double.tryParse(heightController.text) : null,
        weight: weightController.text.isNotEmpty ? double.tryParse(weightController.text) : null,
        sittingHoursPerDay: sittingHoursController.text.isNotEmpty ? int.tryParse(sittingHoursController.text) : null,
        chairType: selectedChairType,
        hasBackProblem: selectedbackProblem == null ? null : (selectedbackProblem == 'Yes'),
      );

      if (mounted) {
        
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating profile: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    String profileImg = (widget.initialProfileImg != null && widget.initialProfileImg!.trim().isNotEmpty)
        ? widget.initialProfileImg!
        : 'https://tse3.mm.bing.net/th/id/OIP.-gymMKaj3o4z4DoAnkBqzQHaHa?r=0&pid=ImgDet&w=191&h=191&c=7&o=7&rm=3';

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section (Profile Image)
            Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 5.0,
                  ),
                ),
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(profileImg),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // Name Field
            const Text(
              "Name:",
              style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: nameController,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: "Enter your name",
                hintStyle: const TextStyle(color: AppColors.textSecondary),
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Height Field
            const Text(
              "Height (cm):",
              style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: "e.g. 175",
                hintStyle: const TextStyle(color: AppColors.textSecondary),
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Weight Field
            const Text(
              "Weight (kg):",
              style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: "e.g. 70",
                hintStyle: const TextStyle(color: AppColors.textSecondary),
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Chair Type Dropdown
            const Text(
              "Chair Type:",
              style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedChairType,
              dropdownColor: AppColors.inputBackground,
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
              icon: const Icon(Icons.arrow_drop_down, color: AppColors.textPrimary),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              hint: const Text(
                "Select Chair Type",
                style: TextStyle(color: AppColors.textSecondary),
              ),
              items: chairTypes.map((String type) {
                return DropdownMenuItem<String>(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedChairType = newValue;
                });
              },
            ),
            const SizedBox(height: 15),

            // Back Problems Dropdown
            const Text(
              "Do you have Back Problems?",
              style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedbackProblem,
              dropdownColor: AppColors.inputBackground,
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
              icon: const Icon(Icons.arrow_drop_down, color: AppColors.textPrimary),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              hint: const Text(
                "Select option",
                style: TextStyle(color: AppColors.textSecondary),
              ),
              items: problemcheck.map((String type) {
                return DropdownMenuItem<String>(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedbackProblem = newValue;
                });
              },
            ),
            const SizedBox(height: 30),

            // Save / Submit Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isLoading ? null : _saveData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.activeGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Save Changes",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}