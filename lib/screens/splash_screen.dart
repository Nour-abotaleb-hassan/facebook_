import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/facebook_mark.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(
              child: Center(child: FacebookMark(size: 92)),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: Text(
                AppStrings.meta,
                style: TextStyle(color: AppColors.facebookBlue, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
