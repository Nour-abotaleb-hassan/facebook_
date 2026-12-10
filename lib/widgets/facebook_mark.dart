import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class FacebookMark extends StatelessWidget {
  const FacebookMark({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.facebookBlue,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        AppStrings.facebookInitial,
        style: TextStyle(
          color: AppColors.white,
          fontSize: size * 0.82,
          height: 1,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
