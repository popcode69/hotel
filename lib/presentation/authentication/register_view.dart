import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/widgets/custom_text_field.dart';
import '../../app/widgets/primary_button.dart';
import 'auth_controller.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<AuthController>()) {
      Get.put(AuthController());
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
                onPressed: () => Get.back(),
              ),
              SizedBox(height: 10.h),
              
              // Branding & Title
              Center(
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.asset(
                        'assets/images/logo.jpg',
                        width: 80.w,
                        height: 80.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Create Account',
                      style: AppTextStyles.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Sign up to start booking premium hotels',
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),

              // Form Fields
              CustomTextField(
                controller: controller.registerNameController,
                labelText: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: const Icon(Icons.person_outline, color: AppColors.textMuted),
              ),
              SizedBox(height: 16.h),

              CustomTextField(
                controller: controller.registerEmailController,
                labelText: 'Email Address',
                hintText: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined, color: AppColors.textMuted),
              ),
              SizedBox(height: 16.h),

              CustomTextField(
                controller: controller.registerPhoneController,
                labelText: 'Phone Number',
                hintText: 'Enter your phone number',
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone_outlined, color: AppColors.textMuted),
              ),
              SizedBox(height: 16.h),

              PasswordField(
                controller: controller.registerPasswordController,
                labelText: 'Password',
                hintText: 'Enter your password',
              ),
              SizedBox(height: 16.h),

              PasswordField(
                controller: controller.registerConfirmPasswordController,
                labelText: 'Confirm Password',
                hintText: 'Re-enter your password',
              ),
              SizedBox(height: 28.h),

              // Register Button
              Obx(
                () => PrimaryButton(
                  text: 'Register',
                  isLoading: controller.registerIsLoading.value,
                  onPressed: () => controller.register(),
                ),
              ),
              SizedBox(height: 24.h),

              // Already have an account footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: AppTextStyles.bodyMedium,
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Text(
                      'Log In',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
