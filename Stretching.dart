import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'Stretching_video.dart';

class StretchesScreen extends StatefulWidget {
  const StretchesScreen({super.key});

  @override
  State<StretchesScreen> createState() => _StretchesScreenState();
}

class _StretchesScreenState extends State<StretchesScreen> {
  int selectedFilterIndex = 0;
  int selectedcard = 0;

  final List<String> categories = ['Neck', 'HIP MOBILITY'];

  @override
  Widget build(BuildContext context) {
    String currentCategory = categories[selectedFilterIndex];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "SITFIT",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 1.1,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Stretches for You",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "Relieve tension and improve posture based on your recent activity.",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(categories.length, (index) {
                  final isSelected = selectedFilterIndex == index;
                  return FilterChipButton(
                    label: categories[index],
                    isSelected: isSelected,
                    activeColor: AppColors.darkGreen,
                    onTap: () {
                      setState(() {
                        selectedFilterIndex = index;
                        selectedcard = 0;
                      });
                    },
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('Strechingvideos')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No videos found"));
                  }

                  List<dynamic> allCategoryVideos = [];

                  for (var doc in snapshot.data!.docs) {
                    var data = doc.data() as Map<String, dynamic>;

                    List<dynamic>? videos = data[currentCategory] ??
                        data[currentCategory.toUpperCase()] ??
                        data[currentCategory.toLowerCase()];

                    if (videos != null) {
                      allCategoryVideos.addAll(videos);
                    }
                  }

                  if (allCategoryVideos.isEmpty) {
                    return const Center(
                      child: Text("No stretches available for this category."),
                    );
                  }

                  return ListView.builder(
                    itemCount: allCategoryVideos.length,
                    itemBuilder: (context, index) {
                      var videoData =
                          allCategoryVideos[index] as Map<String, dynamic>;

                      String presenter = videoData['presenter'] ?? 'Exercise';
                      String description = videoData['description'] ?? '';
                      String duration = videoData['time'] ?? '1 min';

                      String rawUrl = videoData['Videolink'] ??
                          videoData['videoLink'] ??
                          videoData['videolink'] ??
                          '';

                      //String? videoId = YoutubePlayer.convertUrlToId(rawUrl);

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ExerciseCard(
                          VideoPresenter: presenter,
                          description: description,
                          duration: duration,
                          icon: Icons.fitness_center,
                          isFeatured: selectedcard == index,
                          onTap: () {
                            setState(() {
                              selectedcard = index;
                            });
                          },
                          onStartPressed: () {
  if (rawUrl.isNotEmpty) {
    FocusScope.of(context).unfocus();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoPlayerScreen(
          videoUrl: rawUrl,   
          title: presenter,
        ),
      ),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("The link of video is not provided")),
    );
  }
},
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExerciseCard extends StatelessWidget {
  final String VideoPresenter;
  final String duration;
  final IconData icon;
  final String? description;
  final bool isFeatured;
  final Color activeColor;
  final VoidCallback? onTap;
  final VoidCallback? onStartPressed;

  const ExerciseCard({
    super.key,
    required this.VideoPresenter,
    required this.duration,
    required this.icon,
    this.description,
    this.isFeatured = false,
    this.activeColor = AppColors.darkGreen,
    this.onTap,
    this.onStartPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Container(
                    width: isFeatured ? 75 : 60,
                    height: isFeatured ? 75 : 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF3F6),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(icon,
                        size: isFeatured ? 35 : 28,
                        color: Colors.blueGrey.shade400),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          VideoPresenter,
                          style: TextStyle(
                            fontSize: isFeatured ? 17 : 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        if (isFeatured && description != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            description!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              isFeatured
                                  ? Icons.play_circle_fill
                                  : Icons.timer_outlined,
                              size: 14,
                              color: isFeatured
                                  ? activeColor
                                  : Colors.grey.shade600,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              duration,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isFeatured
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isFeatured
                                    ? activeColor
                                    : Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (!isFeatured)
                    Icon(Icons.arrow_forward_ios,
                        size: 14, color: Colors.grey.shade400),
                ],
              ),
            ),
            if (isFeatured)
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: Color(0xFFF7F9FB),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: onStartPressed ?? () {},
                    icon: const Icon(Icons.arrow_right,
                        color: Colors.white, size: 22),
                    label: const Text(
                      "Start",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: activeColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      elevation: 0,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class FilterChipButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color activeColor;
  final VoidCallback onTap;

  const FilterChipButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? activeColor : Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: isSelected ? activeColor : Colors.grey.shade300,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}