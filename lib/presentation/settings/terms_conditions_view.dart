import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class TermsConditionsView extends StatelessWidget {
  const TermsConditionsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Terms & Conditions of Service', style: AppTextStyles.titleMedium),
              SizedBox(height: 12.h),
              Text(
                'Effective Date: July 01, 2026\n\n'
                'Please read these terms carefully before using StarHotels application.\n\n'
                '1. Room Reservations & Advance Payments\n'
                'We collect 10% of the total booking invoice online as a non-refundable advance deposit. The remaining 90% must be paid at the hotel reception during check-in.\n\n'
                '2. Cancellations & Refunds\n'
                'Bookings can be cancelled up to 24 hours before check-in. The 10% advance paid online is subject to a 10% cancellation charge (effectively 90% of the advance amount will be refunded to your wallet/payment source).\n\n'
                '3. Add-on Services\n'
                'Add-on room service orders like Food & Laundry will be billed directly to your room card and must be settled at checkout.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
