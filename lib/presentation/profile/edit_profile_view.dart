import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/theme/app_colors.dart';
import '../../app/widgets/custom_text_field.dart';
import '../../app/widgets/primary_button.dart';
import '../authentication/auth_controller.dart';

class EditProfileView extends GetView<AuthController> {
  const EditProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.r),
          child: Column(
            children: [
              CustomTextField(
                controller: controller.nameController,
                labelText: 'Full Name',
                hintText: 'Enter your name',
                prefixIcon: const Icon(Icons.person_outline, color: AppColors.textMuted),
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: controller.phoneController,
                labelText: 'Phone Number',
                hintText: 'Enter phone number',
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone_outlined, color: AppColors.textMuted),
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: controller.addressController,
                labelText: 'Billing Address',
                hintText: 'Enter your address details',
                prefixIcon: const Icon(Icons.home_outlined, color: AppColors.textMuted),
              ),
              SizedBox(height: 36.h),
              Obx(
                () => PrimaryButton(
                  text: 'Save Profile Details',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.updateProfile(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
