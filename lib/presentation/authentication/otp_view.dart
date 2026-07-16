import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/custom_text_field.dart';
import '../../app/widgets/primary_button.dart';
import 'auth_controller.dart';

class OtpView extends GetView<AuthController> {
  const OtpView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Verify OTP'),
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
                'Enter Verification Code',
                style: AppTextStyles.displaySmall,
              ),
              SizedBox(height: 12.h),
              Text(
                'A 4-digit OTP has been sent to your email. Enter it below to verify. (Use code: 1234)',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
              ),
              SizedBox(height: 36.h),
              CustomTextField(
                controller: controller.otpController,
                labelText: 'Verification OTP Code',
                hintText: 'Enter 4-digit OTP',
                keyboardType: TextInputType.number,
                prefixIcon: const Icon(Icons.security, color: AppColors.textMuted),
              ),
              SizedBox(height: 32.h),
              Obx(
                () => PrimaryButton(
                  text: 'Verify & Continue',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.verifyOtp(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
