import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:jobspot/core/theme/app_colors.dart';
import 'package:jobspot/core/config/app_assets.dart';
import 'package:jobspot/core/config/app_strings.dart';
import 'package:jobspot/core/theme/app_styles.dart';
import 'package:jobspot/core/widgets/custom_button.dart';
import 'package:jobspot/features/auth/presentation/controllers/auth_controller.dart';

class CheckEmailPage extends StatefulWidget {
  const CheckEmailPage({super.key});

  @override
  State<CheckEmailPage> createState() => _CheckEmailPageState();
}

class _CheckEmailPageState extends State<CheckEmailPage> {
  // Countdown timer — bắt đầu từ 30 giây
  static const int _countdownSeconds = 30;
  int _secondsLeft = _countdownSeconds;
  bool _canResend = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Khởi động countdown 30 giây
  void _startCountdown() {
    setState(() {
      _secondsLeft = _countdownSeconds;
      _canResend = false;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() {
          _secondsLeft = 0;
          _canResend = true;
        });
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  /// Gửi lại email — gọi controller, sau đó restart countdown
  Future<void> _handleResend(BuildContext context, String email) async {
    if (!_canResend) return;

    final authController = Provider.of<AuthController>(context, listen: false);
    final success = await authController.forgotPassword(email: email);

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Email đã được gửi lại thành công!'),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
        ),
      );
      _startCountdown(); // Reset countdown sau khi gửi lại
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authController.errorMessage ?? 'Gửi lại email thất bại.',
          ),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Nhận email được truyền qua Navigator.pushNamed arguments
    final email =
        ModalRoute.of(context)?.settings.arguments as String? ?? '';

    final authController = Provider.of<AuthController>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      // AppBar với nút back về Login
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (route) => false,
            );
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // ── Icon minh hoạ ──────────────────────────────────────
              SvgPicture.string(AppAssets.mailSvg, height: 140),
              const SizedBox(height: 32),

              // ── Tiêu đề ───────────────────────────────────────────
              Text(
                AppStrings.checkEmailTitle,
                style: AppStyles.heading1,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // ── Mô tả + email đích ─────────────────────────────────
              Text(
                AppStrings.checkEmailDesc,
                style: AppStyles.body1,
                textAlign: TextAlign.center,
              ),
              if (email.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  email,
                  style: AppStyles.body1.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 32),

              // ── Hướng dẫn kiểm tra hộp thư ────────────────────────
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.secondary,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HintRow(
                      icon: Icons.inbox_outlined,
                      text: 'Kiểm tra hộp thư đến (Inbox)',
                    ),
                    const SizedBox(height: 8),
                    _HintRow(
                      icon: Icons.warning_amber_outlined,
                      text: 'Nếu không thấy, kiểm tra thư mục Spam',
                    ),
                    const SizedBox(height: 8),
                    _HintRow(
                      icon: Icons.access_time_outlined,
                      text: 'Email có thể mất đến 2 phút để tới',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // ── Nút Back to Login ──────────────────────────────────
              CustomButton(
                text: AppStrings.backToLogin,
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                },
              ),
              const SizedBox(height: 32),

              // ── Resend section ─────────────────────────────────────
              Text(
                AppStrings.notReceiveEmail,
                style: AppStyles.body2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // Loading khi đang gửi lại
              if (authController.isLoading)
                const SizedBox(
                  height: 36,
                  child: Center(
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                )
              // Nút Resend khi đếm ngược xong
              else if (_canResend)
                GestureDetector(
                  onTap: () => _handleResend(context, email),
                  child: Text(
                    AppStrings.resend,
                    style: AppStyles.body2.copyWith(
                      color: AppColors.accent,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                )
              // Hiển thị đếm ngược
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Gửi lại sau ',
                      style: AppStyles.body2,
                    ),
                    Text(
                      '$_secondsLeft giây',
                      style: AppStyles.body2.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget nhỏ hiển thị từng dòng hướng dẫn với icon
class _HintRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HintRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: AppStyles.body2),
        ),
      ],
    );
  }
}
