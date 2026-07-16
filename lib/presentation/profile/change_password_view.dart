import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/widgets/custom_text_field.dart';
import '../../app/widgets/primary_button.dart';
import '../authentication/auth_controller.dart';

class ChangePasswordView extends GetView<AuthController> {
  const ChangePasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Change Password'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.r),
          child: Column(
            children: [
              PasswordField(
                controller: controller.currentPasswordController,
                labelText: 'Current Password',
                hintText: 'Enter current password (demo: 123456)',
              ),
              SizedBox(height: 20.h),
              PasswordField(
                controller: controller.changeNewPasswordController,
                labelText: 'New Password',
                hintText: 'Enter at least 6 characters',
              ),
              SizedBox(height: 20.h),
              PasswordField(
                controller: controller.changeConfirmPasswordController,
                labelText: 'Confirm New Password',
                hintText: 'Confirm your new password',
              ),
              SizedBox(height: 36.h),
              Obx(
                () => PrimaryButton(
                  text: 'Update Password',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.changePassword(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
