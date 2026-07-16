import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Privacy Policy for StarHotels', style: AppTextStyles.titleMedium),
              SizedBox(height: 12.h),
              Text(
                'Effective Date: July 01, 2026\n\n'
                'At StarHotels, we prioritize the privacy of our visitors and users. This Privacy Policy details how we collect, handle, and store user details.\n\n'
                '1. Information Collection\n'
                'We collect minimal personal credentials like Name, Email, Phone number, and Billing address to manage bookings and secure payments. We store these details locally on your device unless APIs are connected.\n\n'
                '2. Use of Information\n'
                'Your details are used only to process hotel reservations, coordinate add-on room services, and authenticate accounts.\n\n'
                '3. Security Controls\n'
                'All transaction summaries are encrypted. We do not share user details with third parties.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
