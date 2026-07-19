import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../routes/app_routes.dart';

/// First screen shown when the app opens. Shows the logo for 2 seconds
/// then automatically moves on to Onboarding — the user doesn't tap
/// anything here.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer.
    Timer(const Duration(seconds: 2), () {
      // pushReplacementNamed removes the splash screen from the
      // navigation stack so the user can't "go back" to it.
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Replace this Icon with an Image.asset('assets/logo.png')
            // once you add your real logo to the project.
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.primaryNavy,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 52),
            ),
            const SizedBox(height: 16),
            const Text(
              'EuropeanPay',
              style: TextStyle(
                color: AppColors.primaryNavy,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
