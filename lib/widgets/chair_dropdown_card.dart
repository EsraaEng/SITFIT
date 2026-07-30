import 'package:flutter/material.dart';
import 'package:sitfit/constants/app_colors.dart';

class ChairDropdownCard extends StatelessWidget {
  final List<String> chairTypes;
  final String selectedChair;
  final ValueChanged<String?> onChanged;

  const ChairDropdownCard({
    Key? key,
    required this.chairTypes,
    required this.selectedChair,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Primary Chair Type',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary),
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
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedChair,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color:AppColors.primary),
              items: chairTypes.map((String chair) {
                return DropdownMenuItem<String>(value: chair, child: Text(chair));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}