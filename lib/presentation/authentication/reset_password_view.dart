import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/custom_text_field.dart';
import '../../app/widgets/primary_button.dart';
import 'auth_controller.dart';

class ResetPasswordView extends GetView<AuthController> {
  const ResetPasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Reset Password'),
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
                'Create New Password',
                style: AppTextStyles.displaySmall,
              ),
              SizedBox(height: 12.h),
              Text(
                'Your new password must be different from previously used passwords.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
              ),
              SizedBox(height: 36.h),
              PasswordField(
                controller: controller.newPasswordController,
                labelText: 'New Password',
                hintText: 'Enter at least 6 characters',
              ),
              SizedBox(height: 24.h),
              PasswordField(
                controller: controller.confirmPasswordController,
                labelText: 'Confirm Password',
                hintText: 'Confirm your new password',
              ),
              SizedBox(height: 36.h),
              Obx(
                () => PrimaryButton(
                  text: 'Reset Password',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.resetPassword(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
