import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:jobspot/core/theme/app_colors.dart';
import 'package:jobspot/core/config/app_assets.dart';
import 'package:jobspot/core/config/app_strings.dart';
import 'package:jobspot/core/theme/app_styles.dart';
import 'package:jobspot/core/widgets/custom_button.dart';
import 'package:jobspot/core/widgets/custom_textfield.dart';
import 'package:jobspot/features/auth/presentation/controllers/auth_controller.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleResetPassword(BuildContext context) async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập địa chỉ email của bạn.')),
      );
      return;
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Địa chỉ email không đúng định dạng.')),
      );
      return;
    }

    final authController = Provider.of<AuthController>(context, listen: false);
    final success = await authController.forgotPassword(email: email);

    if (success) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email khôi phục đã được gửi!')),
        );
        Navigator.pushNamed(context, '/check_email', arguments: email);
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authController.errorMessage ?? 'Gửi email khôi phục thất bại.'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              Text(AppStrings.forgotPassTitle, style: AppStyles.heading1),
              const SizedBox(height: 10),
              Text(
                AppStrings.forgotPassDesc,
                style: AppStyles.body1,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              SvgPicture.string(AppAssets.forgotPasswordSvg, height: 150),
              const SizedBox(height: 40),
              CustomTextField(
                label: AppStrings.email,
                controller: _emailController,
              ),
              const SizedBox(height: 30),
              authController.isLoading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                  : CustomButton(
                      text: AppStrings.resetPassword,
                      onPressed: () => _handleResetPassword(context),
                    ),
              const SizedBox(height: 20),
              CustomButton(
                text: AppStrings.backToLogin,
                onPressed: () {
                  Navigator.pop(context);
                },
                color: AppColors.secondary,
                textColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
