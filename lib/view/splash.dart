import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:smarkpark_pro/controller/splash_controller.dart';
import 'package:smarkpark_pro/utils/app_assets.dart';
import 'package:smarkpark_pro/utils/app_colors.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(seconds: 1),
            curve: Curves.easeIn,
            builder: (context, value, child) {
              return Opacity(opacity: value, child: child);
            },
            child: const SplashContent(), // Stable child
          ),
        ),
      ),
    );
  }
}

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(AppAssets.splashScreenImg, height: 200),
        const SizedBox(height: 32),
        const Text(
          "Smart Parking ",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 36,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Find & manage your parking with ease.\nSmart. Simple. Reliable.",
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.grey, fontSize: 16, height: 1.4),
        ),
      ],
    );
  }
}
