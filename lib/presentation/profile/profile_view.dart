import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app/routes/app_routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../app/utils/url_launcher_helper.dart';
import '../authentication/auth_controller.dart';

class ProfileView extends GetView<AuthController> {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<AuthController>()) {
      Get.put(AuthController());
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Profile'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Avatar & Info Card
              Obx(() {
                final user = controller.currentUser.value;
                if (user == null) {
                  return const Center(child: Text('Not logged in'));
                }
                return Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: AppColors.border, width: 0.5.r),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40.r,
                        backgroundImage: NetworkImage(user.avatarUrl),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        user.name,
                        style: AppTextStyles.titleMedium,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        user.email,
                        style: AppTextStyles.bodySmall,
                      ),
                      SizedBox(height: 4.h),
                      GestureDetector(
                        onTap: () => UrlLauncherHelper.makePhoneCall(user.phone),
                        child: Text(
                          user.phone,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              SizedBox(height: 24.h),

              // Menu items list
              Text('Account Settings', style: AppTextStyles.titleSmall),
              SizedBox(height: 10.h),
              _buildProfileTile(
                icon: Icons.person_outline_rounded,
                title: 'Edit Profile',
                onTap: () => Get.toNamed(Routes.EDIT_PROFILE),
              ),
              _buildProfileTile(
                icon: Icons.lock_outline_rounded,
                title: 'Change Password',
                onTap: () => Get.toNamed(Routes.CHANGE_PASSWORD),
              ),
              _buildProfileTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                onTap: () => Get.toNamed(Routes.PRIVACY_POLICY),
              ),
              _buildProfileTile(
                icon: Icons.description_outlined,
                title: 'Terms & Conditions',
                onTap: () => Get.toNamed(Routes.TERMS_CONDITIONS),
              ),
              _buildProfileTile(
                icon: Icons.help_outline_rounded,
                title: 'Support & FAQs',
                onTap: () {
                  Get.snackbar(
                    'Support',
                    'Contact us at support@starhotels.com',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: AppColors.primary,
                    colorText: Colors.white,
                  );
                },
              ),
              SizedBox(height: 24.h),

              // Logout Button
              _buildProfileTile(
                icon: Icons.logout_rounded,
                title: 'Log Out',
                titleColor: AppColors.error,
                showTrailing: false,
                onTap: () => controller.logout(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? titleColor,
    bool showTrailing = true,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border, width: 0.5.r),
      ),
      child: ListTile(
        leading: Icon(icon, color: titleColor ?? AppColors.primary),
        title: Text(
          title,
          style: AppTextStyles.bodyLarge.copyWith(color: titleColor ?? AppColors.textDark, fontWeight: FontWeight.w500),
        ),
        trailing: showTrailing ? const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textLight) : null,
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      ),
    );
  }
}
