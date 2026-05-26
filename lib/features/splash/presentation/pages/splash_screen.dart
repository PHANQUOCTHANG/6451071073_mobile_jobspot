import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:jobspot/core/theme/app_colors.dart';
import 'package:jobspot/core/config/app_assets.dart';
import 'package:jobspot/core/config/app_strings.dart';
import 'package:jobspot/core/theme/app_styles.dart';
import 'package:jobspot/features/auth/presentation/controllers/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        final authController = Provider.of<AuthController>(context, listen: false);
        if (authController.isAuthenticated) {
          // If already logged in, navigate to Home
          Navigator.pushReplacementNamed(context, '/home');
        } else {
          // If not logged in, navigate to Onboarding
          Navigator.pushReplacementNamed(context, '/onboarding');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.string(AppAssets.logoSvg),
            const SizedBox(height: 10),
            Text(
              AppStrings.appName,
              style: AppStyles.heading2.copyWith(color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}
