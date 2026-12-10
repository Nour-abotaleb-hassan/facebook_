import 'package:flutter/material.dart';

import 'constants/app_colors.dart';
import 'constants/app_strings.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const FacebookApp());
}

class FacebookApp extends StatelessWidget {
  const FacebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.pageBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.facebookBlue,
          brightness: Brightness.light,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
