import 'package:flutter/material.dart';
import 'package:jobspot/features/splash/presentation/pages/splash_screen.dart';
import 'package:jobspot/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:jobspot/features/auth/presentation/pages/login_page.dart';
import 'package:jobspot/features/auth/presentation/pages/register_page.dart';
import 'package:jobspot/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:jobspot/features/auth/presentation/pages/check_email_page.dart';
import 'package:jobspot/features/auth/presentation/pages/success_page.dart';
import 'package:jobspot/features/home/presentation/pages/home_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot_password';
  static const String checkEmail = '/check_email';
  static const String success = '/success';
  static const String home = '/home';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        onboarding: (context) => OnboardingScreen(),
        login: (context) => const LoginPage(),
        register: (context) => const RegisterPage(),
        forgotPassword: (context) => const ForgotPasswordPage(),
        checkEmail: (context) => const CheckEmailPage(),
        success: (context) => const SuccessPage(),
        home: (context) => const HomePage(),
      };
}
