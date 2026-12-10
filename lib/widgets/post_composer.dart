import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class PostComposer extends StatelessWidget {
  const PostComposer({super.key, required this.profileAsset});

  final String profileAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage(profileAsset),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: AppStrings.composerHint,
                hintStyle: const TextStyle(color: AppColors.hint),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: AppStrings.addPhoto,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppStrings.photoPickerMessage)),
            ),
            icon: const Icon(Icons.image_outlined, color: AppColors.green),
          ),
        ],
      ),
    );
  }
}
