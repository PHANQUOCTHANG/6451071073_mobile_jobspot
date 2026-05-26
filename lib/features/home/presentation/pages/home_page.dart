import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jobspot/core/theme/app_colors.dart';
import 'package:jobspot/core/theme/app_styles.dart';
import 'package:jobspot/features/auth/presentation/controllers/auth_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);
    final user = authController.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('JobSpot Home'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authController.logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome Back,',
                style: AppStyles.heading2,
              ),
              const SizedBox(height: 10),
              Text(
                user?.displayName ?? 'User Name',
                style: AppStyles.heading1.copyWith(color: AppColors.primary),
              ),
              const SizedBox(height: 5),
              Text(
                user?.email ?? 'user@email.com',
                style: AppStyles.body1,
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppColors.primary,
                      size: 60,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Đã kết nối Firebase thành công!',
                      style: AppStyles.body1.copyWith(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Bạn có thể đăng xuất hoặc phát triển thêm các tính năng mới tại đây.',
                      style: AppStyles.body2,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
