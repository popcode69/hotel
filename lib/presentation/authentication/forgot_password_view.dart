import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/custom_text_field.dart';
import '../../app/widgets/primary_button.dart';
import 'auth_controller.dart';

class ForgotPasswordView extends GetView<AuthController> {
  const ForgotPasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Forgot Password'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              Text(
                'Reset Password',
                style: AppTextStyles.displaySmall,
              ),
              SizedBox(height: 12.h),
              Text(
                'Enter the email associated with your account and we\'ll send an OTP to reset your password.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
              ),
              SizedBox(height: 36.h),
              CustomTextField(
                controller: controller.forgotEmailController,
                labelText: 'Email Address',
                hintText: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined, color: AppColors.textMuted),
              ),
              SizedBox(height: 32.h),
              Obx(
                () => PrimaryButton(
                  text: 'Send Verification OTP',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.sendForgotPasswordOtp(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
