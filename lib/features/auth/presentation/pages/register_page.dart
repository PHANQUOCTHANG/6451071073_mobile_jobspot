import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jobspot/core/theme/app_colors.dart';
import 'package:jobspot/core/config/app_strings.dart';
import 'package:jobspot/core/theme/app_styles.dart';
import 'package:jobspot/core/widgets/custom_button.dart';
import 'package:jobspot/core/widgets/custom_textfield.dart';
import 'package:jobspot/core/widgets/social_button.dart';
import 'package:jobspot/core/widgets/custom_checkbox.dart';
import 'package:jobspot/features/auth/presentation/controllers/auth_controller.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleRegister(BuildContext context) async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng điền đầy đủ tất cả các trường.')),
      );
      return;
    }

    final authController = Provider.of<AuthController>(context, listen: false);
    final success = await authController.register(
      email: email,
      password: password,
      name: name,
    );

    if (success) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đăng ký tài khoản thành công!')),
        );
        Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authController.errorMessage ?? 'Đăng ký thất bại.'),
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
              const SizedBox(height: 20),
              Text(AppStrings.createAccount, style: AppStyles.heading1),
              const SizedBox(height: 10),
              Text(
                AppStrings.loginDesc,
                style: AppStyles.body1,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              CustomTextField(
                label: AppStrings.fullName,
                controller: _nameController,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: AppStrings.email,
                controller: _emailController,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: AppStrings.password,
                isPassword: true,
                controller: _passwordController,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomCheckbox(
                    value: _rememberMe,
                    label: AppStrings.rememberMe,
                    onChanged: (value) {
                      setState(() {
                        _rememberMe = value ?? false;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 30),
              authController.isLoading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                  : CustomButton(
                      text: AppStrings.btnSignUp,
                      onPressed: () => _handleRegister(context),
                    ),
              const SizedBox(height: 20),
              SocialButton(
                text: AppStrings.signUpGoogle,
                onPressed: () {},
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppStrings.alreadyHaveAccount, style: AppStyles.body2),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      AppStrings.signIn,
                      style: AppStyles.body2.copyWith(
                        color: AppColors.accent,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
